from fastapi import FastAPI ;
from app.db.base import Base ; 
from app.db.session import engine ;
from app.modules.auth.routes import auth_router
from app.modules.todos.routes import todos_router




Base.metadata.create_all(bind=engine)
app = FastAPI()
app.include_router(auth_router)
app.include_router(todos_router)





@app.get('/')
def hello_world():
    return {'Server is running'}



