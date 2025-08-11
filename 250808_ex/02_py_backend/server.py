from fastapi import FastAPI
from routes import user
from middlewares.cors import add_cors_middleware

app = FastAPI()

add_cors_middleware(app)

app.include_router(user.router)

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
    # 실행 명령어 uvicorn server:app --reload --port 8000