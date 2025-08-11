# pip install fastapi uvicorn sqlalchemy pymysql bcrypt pyjwt pydantic

import jwt, bcrypt
from datetime import datetime, timedelta
from pydantic import BaseModel
from sqlalchemy import create_engine, text
from fastapi import FastAPI, Request, Response, status
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

SECRET_KEY = "your_secret_key_here"

db_id = "root"
db_password = "test"
host = "localhost"
port = 3307
db_info = f"mysql+pymysql://{db_id}:{db_password}@{host}:{port}/auth"
engine = create_engine(
    db_info, connect_args={}
)

app = FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],
    allow_credentials=True,        # 쿠키, 인증 정보 허용
    allow_methods=["*"],            # 모든 HTTP 메서드 허용
    allow_headers=["*"],            # 모든 헤더 허용
)

class User(BaseModel):
    userid: str
    username: str
    password: str

# 회원가입
@app.post("/users")
async def create_user(data: User):
    try:
        print(data)
        hashed_pw = bcrypt.hashpw(
            data.password.encode("utf-8"), 
            bcrypt.gensalt()
            ).decode("utf-8")
        # 아이디 존재 여부 확인
        query = """
        select * from users where userid = :userid;
        """
        with engine.connect() as con:
            res = con.execute(text(query), {"userid": data.userid})
            if res.fetchone() is not None:
                return JSONResponse(
                    content={"message":"이미 존재하는 아이디입니다."},
                    status_code=status.HTTP_400_BAD_REQUEST
                )
        # 아이디가 존재하지 않으면 회원가입 진행
        query = f"""
        INSERT INTO users (userid, username, password)
        VALUES (:userid, :username, :password);
        """
        with engine.begin() as con:
            con.execute(
                text(query), 
                {
                    "userid": data.userid,
                    "username": data.username,
                    "password": hashed_pw}
            )
            return JSONResponse(
                content={"message": "회원가입 성공"},
                status_code=status.HTTP_201_CREATED
            )
    except Exception as e:
        return JSONResponse(
            content={"message": f"회원가입 실패: {str(e)}"},
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR
        )
        
# 모든 유저 조회
@app.get("/users")
async def get_users():
    with engine.connect() as con:
        query = "SELECT * FROM users;"
        res = con.execute(text(query))
        users = [{"userid": row[1], "username": row[2]} for row in res.fetchall()]
        return JSONResponse(content=users, status_code=status.HTTP_200_OK)
    

class UserLogin(BaseModel):
    userid: str
    password: str

@app.post("/login")
async def get_user(data:UserLogin):
    with engine.connect() as con:
        res = con.execute(
            text("SELECT * FROM users WHERE userid = :userid"), 
            {"userid": data.userid}
        )
        user = res.fetchone()
        if not user:
            return JSONResponse(
                content={"message": "유저를 찾을 수 없습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )
        id_num, user_id, user_name, user_password = user

        if not bcrypt.checkpw(
            data.password.encode("utf-8"), 
            user_password.encode("utf-8")):
            return JSONResponse(
                content={"message": "비밀번호가 일치하지 않습니다."},
                status_code=status.HTTP_401_UNAUTHORIZED
            )
        else:
            payload = {
                "userid": user_id,
                "username": user_name,
                "exp": datetime.utcnow() + timedelta(hours=1) 
            }
            token = jwt.encode(payload, SECRET_KEY, algorithm="HS256")
            response = JSONResponse(
                content={
                    "message": "로그인 성공"
                },
                status_code=status.HTTP_200_OK
            )

            response.set_cookie(
                key="access_token", 
                value=token,  
                max_age=3600,  # 1 hour
                httponly=True,
                samesite="lax", # none 
                secure=False  # HTTPS 사용시 True로 변경
            )
            return response
        
# 유저 삭제
@app.delete("/users/{userid}")
async def delete_user(userid: str):
    try:
        with engine.begin() as con:
            query = "DELETE FROM users WHERE userid = :userid"
            res = con.execute(text(query), {"userid": userid})
            if res.rowcount == 0:
                return JSONResponse(
                    content={"message": "유저를 찾을 수 없습니다."},
                    status_code=status.HTTP_404_NOT_FOUND
                )
            return JSONResponse(
                content={"message": "유저 삭제 성공"},
                status_code=status.HTTP_200_OK
            )
    except Exception as e:
        return JSONResponse(
            content={"message": f"유저 삭제 실패: {str(e)}"},
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR
        )
    
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
    
    # 실행 명령어 uvicorn server:app --reload --port 8000