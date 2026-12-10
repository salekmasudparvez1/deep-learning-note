from typing import Annotated

from fastapi import APIRouter, Depends
from fastapi.security import OAuth2PasswordRequestForm
from app.db.deps import db_dependency

from app.modules.auth import services
from app.modules.auth import schema


auth_router = APIRouter(
    prefix='/user',
     tags=["Users"]
)


@auth_router.get('/')
def get_all_users(db: db_dependency):
    return services.get_all_users(db)


@auth_router.post('/create')
def create_user(user: schema.UserCreate, db: db_dependency):
    return services.create_user(user, db)


@auth_router.post("/login")
def login(
    db: db_dependency,
    form_data: Annotated[OAuth2PasswordRequestForm, Depends()],
):
    return services.login_user(db=db, form_data=form_data)
    