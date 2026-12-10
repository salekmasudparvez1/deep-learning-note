from typing import Annotated

from fastapi import APIRouter, Depends, HTTPException, status
from fastapi.security import  OAuth2PasswordRequestForm
from app.db.deps import db_dependency

from app.modules.auth import services
from app.modules.auth import schema
from app.modules.auth.model import Users
from app.modules.auth.utils import get_current_user


auth_router = APIRouter(
    prefix='/user',
     tags=["Users"]
)


@auth_router.get('/')
def get_all_users(
    db: db_dependency,
    current_user: Annotated[Users, Depends(get_current_user)],
):
    if current_user.role != "admin":
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="You are not authorized",
        )
    return services.get_all_users(db)


@auth_router.post('/create')
def create_user(user: schema.UserCreate, db: db_dependency):
    return services.create_user(user, db)

@auth_router.get('/profile')
def get_profile_info(db:db_dependency,current_user:Annotated[Users, Depends(get_current_user)]):
    return services.get_user_profile_data(db=db,current_user=current_user)


@auth_router.post("/login")
def login(
    db: db_dependency,
    form_data: Annotated[OAuth2PasswordRequestForm, Depends()],
) :
    return services.login_user(db=db, form_data=form_data)
    