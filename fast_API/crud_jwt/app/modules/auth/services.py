from fastapi import HTTPException;
from fastapi.responses import JSONResponse;
from fastapi.security import OAuth2PasswordRequestForm;

from datetime import timedelta;


from pwdlib import PasswordHash;
from sqlalchemy.orm import Session



from app.modules.auth import model
from app.modules.auth import schema
from app.modules.auth import utils


password_hasher = PasswordHash.recommended()


def get_all_users(db: Session):
    return db.query(model.Users).all()


def create_user(user: schema.UserCreate, db: Session):
    existing_user = db.query(model.Users).filter(
        model.Users.email == user.email
    ).first()
    if existing_user:
        raise HTTPException(
            status_code=409,
            detail='The email address already exist'
        )
    new_user = model.Users(
        **user.model_dump(exclude={'password','is_active'}),
        password = utils.hash_password(user.password),
        is_active= True
        )
    db.add(new_user)
    db.commit()
    db.refresh(new_user)
    return JSONResponse(
        status_code=203,
        content={
            'message':'User Created Successfully'
        }
    )

        

def login_user (db : Session,form_data :OAuth2PasswordRequestForm):
    user = db.query(model.Users).filter(
        model.Users.username == form_data.username
    ).first()
    
    if user is None :
        return 'failed to authenticate'
    token = utils.create_access_token(
        username=str(user.username),
        user_id=int(user.id),
        expire_delta=timedelta(minutes=30)
        )
    return {
        'access_token':token,
        'token_type':'bearer'
    }