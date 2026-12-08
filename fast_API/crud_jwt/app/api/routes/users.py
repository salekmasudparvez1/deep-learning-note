from fastapi import APIRouter,HTTPException;
from fastapi.responses import JSONResponse;
from pwdlib import PasswordHash;


from app.api.deps import db_dependency
from app.models.user import Users
from app.schema.users import UserCreate



router = APIRouter(
    prefix='/user',
     tags=["Users"]
)
password_hasher = PasswordHash.recommended()
@router.get('/')
def get_all_users (db : db_dependency):
    return db.query(Users).all()

@router.post('/create')
def create_user ( user:UserCreate,db:db_dependency):
    existing_user = db.query(Users).filter(
        Users.email == user.email
    ).first()
    if existing_user:
        raise HTTPException(
            status_code=409,
            detail='The email address already exist'
        )
    new_user = Users(
        **user.model_dump(exclude={'password','is_active'}),
        password=password_hasher.hash(user.password),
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

        
