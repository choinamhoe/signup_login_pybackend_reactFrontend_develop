# pip install sqlalchemy fastapi uvicorn starlette pymysql bcrypt pandas

from sqlalchemy import create_engine, text
import bcrypt

user_id = "root"
password = "test"
host = "localhost"
port = 3307
db_info = f"mysql+pymysql://{user_id}:{password}@{host}:{port}"
engine = create_engine(
    db_info, connect_args={}) 

with engine.connect() as conn:
    result = conn.execute(text("show databases"))
    result = result.fetchall()


querys = [
    # dev 계정 생성
    "CREATE USER IF NOT EXISTS 'dev'@'%' IDENTIFIED BY 'dev';",
    # auth 데이터베이스 생성
    "CREATE DATABASE IF NOT EXISTS auth;",
    #  모든 권한 부여
    "GRANT ALL PRIVILEGES ON *.* TO 'dev'@'%';",
    "FLUSH PRIVILEGES;",
]
with engine.connect() as conn:
    for query in querys:
        conn.execute(text(query))


user_id = "dev"
password = "dev"
db_name = "auth"
db_info = f"mysql+pymysql://{user_id}:{password}@{host}:{port}/{db_name}"
engine = create_engine(db_info, connect_args={}) 

query = """
CREATE TABLE IF NOT EXISTS users 
    (id INT AUTO_INCREMENT PRIMARY KEY, 
    userid VARCHAR(255) NOT NULL UNIQUE KEY,
    username VARCHAR(255) NOT NULL, 
    password VARCHAR(255) NOT NULL);
"""
with engine.connect() as conn:
    conn.execute(text(query))

userid = "cjcho"
username = "조창제"
password = "cjcho1992"

hashed = bcrypt.hashpw(
    password.encode(), 
    bcrypt.gensalt() # Generate a salt for hashing
    ).decode('utf-8')

query = "TRUNCATE TABLE users;"
with engine.begin() as conn:
    conn.execute(text(query))
    
## 유저 생성
query = """
    INSERT INTO users (userid, username, password)
    VALUES (:userid, :username, :password);
"""

with engine.begin() as conn:
    conn.execute(
        text(query), 
        {"userid": userid, "username": username, "password": hashed}
    )


## 유저 검증
query = """
    SELECT password FROM users WHERE userid = :userid;
"""# SQL 인젝션 방지
with engine.connect() as conn:
    result = conn.execute(text(query), {"userid": userid})
    hashed_password = result.fetchone()[0]
bcrypt.checkpw(password.encode(), hashed_password.encode())  







# SQL 인젝션 가능
injected_userid = "abc' OR '1'='1"
query = f"SELECT * FROM users WHERE userid ='{injected_userid}';"  # SQL 인젝션 방지
"""
"SELECT * FROM users WHERE userid ='abc' OR '1'='1';"
userid가 abc 이거나 1=1 이거나
select * from users where True; 는 모든 행 반환
"""

with engine.begin() as conn:
    result = conn.execute(text(query))
    data = result.fetchall()
data

add_query = "show databases;-- "
injected_userid = f"abc' OR '1'='1'; {add_query}"
query = f"SELECT * FROM users WHERE userid ='{injected_userid}';"  # SQL 인젝션 방지
with engine.begin() as conn:
    result = conn.execute(text(query))
    data = result.fetchall()
data