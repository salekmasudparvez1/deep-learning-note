from typing import Annotated ,TypeAlias

from fastapi import Depends
from sqlalchemy.orm import Session;
from app.db.session import session_local



def get_db():
    db = session_local()
    try : 
        yield db 
    finally :
        db.close()
        
db_dependency:TypeAlias = Annotated[Session, Depends(get_db)]
        