from pydantic import BaseModel

class User(BaseModel):
    userid: str
    username: str
    password: str

class UserLogin(BaseModel):
    userid: str
    password: str
