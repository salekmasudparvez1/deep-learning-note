from fastapi import FastAPI ;
from app.db.base import Base ; 
from app.db.session import engine ;
from app.api.routes import users



Base.metadata.create_all(bind = engine)
app = FastAPI()
app.include_router(users.router)





@app.get('/')
def hello_world():
    return {'Server is running'}



