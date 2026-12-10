from fastapi import HTTPException, status;
from fastapi.responses import JSONResponse;
from fastapi.security import OAuth2PasswordRequestForm;
from sqlalchemy.orm import defer ;
from datetime import timedelta;



from sqlalchemy.orm import Session




from app.modules.auth import model
from app.modules.auth import schema
from app.modules.auth import utils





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
        **user.model_dump(exclude={'password','is_active','role'}),
        password = utils.hash_password(user.password),
        is_active= True,
        role = 'admin'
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
        expire_delta=timedelta(minutes=30),
        role = user.role
        )
    return {
        'access_token':token,
        'token_type':'bearer'
    }

def get_user_profile_data (db:Session,current_user:model.Users):
    user_data = db.query(model.Users).options(defer(model.Users.password)).filter(
        model.Users.username == current_user.username
    ).first()
    if user_data is None :
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail='User Not Found'
        )
    return user_data