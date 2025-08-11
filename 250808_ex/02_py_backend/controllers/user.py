import bcrypt, jwt
from datetime import datetime, timedelta
from models.user import User, UserLogin
from fastapi.responses import JSONResponse
from fastapi import Response, status
from sqlalchemy import text

from database import engine

SECRET_KEY = "your_secret_key_here"

async def create_user_controller(data: User):
    hashed_pw = bcrypt.hashpw(
        data.password.encode("utf-8"),
        bcrypt.gensalt()
        ).decode("utf-8")
    
    with engine.connect() as con:
        res = con.execute(text("SELECT * FROM users WHERE userid = :userid"), {"userid": data.userid})
        if res.fetchone() is not None:
            return JSONResponse({"message": "이미 존재하는 아이디입니다."}, status_code=status.HTTP_400_BAD_REQUEST)
    with engine.begin() as con:
        con.execute(text("""
            INSERT INTO users (userid, username, password)
            VALUES (:userid, :username, :password)
        """), {"userid": data.userid, "username": data.username, "password": hashed_pw})
    return JSONResponse({"message": "회원가입 성공"}, status_code=status.HTTP_201_CREATED)

async def get_users_controller():
    with engine.connect() as con:
        res = con.execute(text("SELECT * FROM users"))
        users = [{"userid": row[1], "username": row[2]} for row in res.fetchall()]
    return users


async def login_controller(data: UserLogin, response: Response):
    with engine.connect() as con:
        res = con.execute(text("SELECT * FROM users WHERE userid = :userid"), {"userid": data.userid})
        user = res.fetchone()
        if not user:
            return JSONResponse({"message": "유저를 찾을 수 없습니다."}, status_code=status.HTTP_404_NOT_FOUND)
        id_num, user_id, user_name, user_password = user
        if not bcrypt.checkpw(data.password.encode("utf-8"), user_password.encode("utf-8")):
            return JSONResponse({"message": "비밀번호가 일치하지 않습니다."}, status_code=status.HTTP_401_UNAUTHORIZED)
        payload = {"userid": user_id, "username": user_name, "exp": datetime.utcnow() + timedelta(hours=1)}
        token = jwt.encode(payload, SECRET_KEY, algorithm="HS256")
        response.set_cookie("access_token", token, max_age=3600, httponly=True, samesite="lax", secure=False)
        return JSONResponse({"message": "로그인 성공"}, status_code=status.HTTP_200_OK)


async def delete_user_controller(userid: str):
    with engine.begin() as con:
        res = con.execute(text("DELETE FROM users WHERE userid = :userid"), {"userid": userid})
        if res.rowcount == 0:
            return JSONResponse({"message": "유저를 찾을 수 없습니다."}, status_code=status.HTTP_404_NOT_FOUND)
    return JSONResponse({"message": "유저 삭제 성공"}, status_code=status.HTTP_200_OK)