from datetime import timedelta , datetime, timezone
from typing import Annotated
from fastapi import Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from fastapi import status
from jose import jwt
from pwdlib import PasswordHash ;
from sqlalchemy.orm import defer
from app.db.deps import db_dependency
from app.modules.auth.model import Users;




password_hasher = PasswordHash.recommended()
oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/user/login")


def hash_password(password:str)->str:
    return password_hasher.hash(password)

def verify_password(password:str,hashed_password:str)->bool:
    return password_hasher.verify(password,hashed_password)

JWT_SECRET = '363a622517321f24c6cf1186b99ca65b3382632a4581148c1dfd38afbfe111a7'
ALGORITHM = 'HS256'

def create_access_token (username:str,user_id:int,role:str,expire_delta : timedelta)->str:
 
    encode: dict[str, str |int| datetime] = {
        'sub':username,
        'id':user_id,
        'role':role
    }
    expires = datetime.now(timezone.utc) + expire_delta
    encode.update({'exp': expires})
    return jwt.encode(encode, JWT_SECRET, algorithm=ALGORITHM)

def get_current_user (db:db_dependency,token:Annotated[str, Depends(oauth2_scheme)]) -> Users:
    try :
        payload = jwt.decode(token , JWT_SECRET, ALGORITHM)
        username = payload.get("sub")
        user_id = payload.get("id")
        role = payload.get('role')
        
       
        credentials_exception = HTTPException(
         status_code=status.HTTP_401_UNAUTHORIZED,
         detail="Could not validate credentials",
         headers={"WWW-Authenticate": "Bearer"},
         ) 
        if username is None or user_id is None or role is None :
            raise credentials_exception
        user = db.query(Users).options(defer(Users.password)).filter(Users.id == user_id).first()
        if user is None:
            raise credentials_exception
        return user
    except :
        raise HTTPException(
            status_code=404,
            detail = "Could not validate credentials"
        )
            

