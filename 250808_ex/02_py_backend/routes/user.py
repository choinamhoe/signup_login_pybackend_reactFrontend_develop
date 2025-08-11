from fastapi import APIRouter, Response
from controllers import user
from models.user import User, UserLogin

router = APIRouter()

@router.post("/users")
async def create_user_route(data: User):
    return await user.create_user_controller(data)

@router.get("/users")
async def get_users_route():
    return await user.get_users_controller()

@router.post("/login")
async def login_route(data: UserLogin, response: Response):
    return await user.login_controller(data, response)

@router.delete("/users/{userid}")
async def delete_user_route(userid: str):
    return await user.delete_user_controller(userid)
