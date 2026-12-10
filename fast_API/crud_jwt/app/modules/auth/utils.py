from datetime import timedelta , datetime, timezone
from jose import jwt
from pwdlib import PasswordHash ;



password_hasher = PasswordHash.recommended()

def hash_password(password:str)->str:
    return password_hasher.hash(password)

def verify_password(password:str,hashed_password:str)->bool:
    return password_hasher.verify(password,hashed_password)

JWT_SECRET = '363a622517321f24c6cf1186b99ca65b3382632a4581148c1dfd38afbfe111a7'
ALGORITHM = 'HS256'

def create_access_token (username:str,user_id:int,expire_delta : timedelta)->str:
 
    encode: dict[str, str |int| datetime] = {
        'username':username,
        'id':user_id
    }
    expires = datetime.now(timezone.utc) + expire_delta
    encode.update({'exp': expires})
    return jwt.encode(encode, JWT_SECRET, algorithm=ALGORITHM)

