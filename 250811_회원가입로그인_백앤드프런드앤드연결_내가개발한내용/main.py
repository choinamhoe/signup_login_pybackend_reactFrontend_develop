import bcrypt,jwt
from fastapi import FastAPI, status, Request
from fastapi.responses import JSONResponse
from sqlalchemy import create_engine, text
from pydantic import BaseModel
from datetime import datetime,timedelta

db_id = "root"
db_password = "test"
host = "127.0.0.1"
port = 3307
dbname = "auth"
db_info = f"mysql+pymysql://{db_id}:{db_password}@{host}:{port}/{dbname}"
engine = create_engine(
    db_info,connect_args = {}
)

app = FastAPI()
from fastapi.middleware.cors import CORSMiddleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],
    allow_credentials=True, # 쿠키 인증 정보 허용
    allow_methods=["*"], #모든 HTTP 메서드 허용
    allow_headers=["*"], #모든 헤더 허용
)
class User(BaseModel):
    userid: str
    username: str
    password: str

class UserLogin(BaseModel):
    userid: str
    password: str

class UserDelete(BaseModel):
    userid: str

@app.delete("/delete")
async def user_delete(data:UserDelete):
    try:
        print(data)
        print(data.userid)  
        query = "SELECT * FROM users WHERE userid = :userid"
        with engine.connect() as conn:
            res = conn.execute(
                text(query),
                {"userid":data.userid}
            )
            user = res.fetchone()
            print(user)
        if not user:
            return JSONResponse(
                content={"message":"유저를 찾을 수 없습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )  
        else:
           query = "DELETE FROM users WHERE userid = :userid"
           with engine.begin() as conn:
               res = conn.execute(text(query),
                            {
                                "userid":data.userid
                            }
                            )
        return JSONResponse(
                content={"message":f"유저가 삭제되었습니다."},
                status_code=status.HTTP_200_OK
        )
    except Exception as e:
        return JSONResponse(
            content={"message":f"유저 삭제 실패 : {str(e)}"},
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR
        )     
    
@app.post("/login")
async def user_login(data:UserLogin):
    try:
        print(data)
        print(data.userid,data.password)
        query = "SELECT * FROM users WHERE userid = :userid"
        with engine.connect() as conn:
            res = conn.execute(
                text(query),
                {"userid":data.userid}
            )
            user = res.fetchone()
            print(user)
        if not user :
            return JSONResponse(
                content={"message":"유저를 찾을 수 없습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )
        user_id_num, user_id, user_name, user_password = user

        checksum = bcrypt.checkpw(
            data.password.encode("utf-8"),
            user_password.encode("utf-8")
        )
        print(data.password, user_password , checksum)
        payload = {
            "userid" : user_id,
            "username" : user_name,
            "exp":datetime.utcnow() + timedelta(hours=1)
        }
        token = jwt.encode(payload,"My Secret key", algorithm="HS256")

        response =  JSONResponse(
                content={"message":"로그인 성공","token":token},
                status_code=status.HTTP_200_OK
            ) 
        response.set_cookie(
            key = "access_token",
            value = token,
            max_age = 3600, # 3600 = 1h
            httponly=True, #브라우저에서 수정 불가 보안 좀 더 안전
            samesite="lax", #
            secure=False #HTTPS 사용시 TRUE로 변경
        )
        
        if checksum:
            return response 
        else:
            return JSONResponse(
                content={"message":"비밀번호가 잘못되었습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            ) 
    except Exception as e:
        return JSONResponse(
            content={"message":f"로그인 실패 : {str(e)}"},
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR
        )     

@app.post("/users")
async def create_user(data:User) :
    try:
        print(data)
        print(data.userid,data.username,data.password)
        try:
            hashed_pw = bcrypt.hashpw(data.password.encode(),
                                    bcrypt.gensalt()
                                    ).decode("utf-8")
            print(hashed_pw)
            #비밀번호 검증 부분
            #  print(
            #      bcrypt.checkpw(
            #          'mook176!'.encode('utf-8'),
            #          hashed_pw.encode('utf-8'),
            #      )
            #  )
            #  print(
            #      bcrypt.checkpw(
            #          data.password.encode('utf-8'),
            #          hashed_pw.encode('utf-8'),
            #      )
            #  )
        except:
            return JSONResponse(
                content={"message":"비밀번호 암호화에 실패하였습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )
        try:
            # 유저 아이디가 있는지 조회
            query = "SELECT * FROM users WHERE userid = :userid"
            with engine.connect() as conn:
                res = conn.execute(
                    text(query),
                    {"userid":data.userid}
                    )
                user = res.fetchone()
                print(user)
        except :
            return JSONResponse(
                content={"message":"유저id 조회에 실패하였습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )
        if user:
            return JSONResponse(
                content={"message":"이미 존재하는 아이디입니다."},
                status_code=status.HTTP_400_BAD_REQUEST
            )
        else:
            try :
                query = """
                        INSERT INTO auth.users
                        ( userid, userName, password)
                        VALUES(:userid, :username, :password);
                    """
                with engine.begin() as conn:
                    conn.execute(
                        text(query), {
                            "userid":data.userid,"username":data.username,"password":hashed_pw
                        }
                    )
                return JSONResponse(
                    content={"message":"회원 가입이 정상적으로 완료되었습니다."},
                    status_code=status.HTTP_201_CREATED
                )
            except:
               return JSONResponse(
                content={"message":"데이터 삽입에 실패하였습니다."},
                status_code=status.HTTP_404_NOT_FOUND
            )      
    except Exception as e:
        return JSONResponse(
            content={"message":f"회원 가입 실패 : {str(e)}"},
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR
        ) 
    #  return JSONResponse(
    #     content={"message":"회원가입 API 테스트"},
    #     status_code=status.HTTP_200_OK
    # )

@app.get("/")
async def test_api():
    with engine.connect() as con:
        res = con.execute(text("show databases;"))
        res = res.fetchall()
        print(res)
    return JSONResponse(
        content={"message":"정상작동중입니다."},
        status_code=status.HTTP_200_OK
    )

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app,host="0.0.0.0",port = 8000)
    # uvicorn main:app --reload --port 8000

    """
    혹시 python 연결이 기억이 안나시는 분들은 ctrl + shift + p
    """