from sqlalchemy import Boolean, Column, Integer, String

from app.db.base import Base;

  
class Users (Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key = True, index = True)
    email = Column(String, unique=True,nullable=False , index = True)
    username = Column(String ,nullable=False)
    firstname = Column(String ,nullable=False)
    lastname = Column(String , nullable = False)
    is_active = Column(Boolean, default = True)
    role = Column(String ,default="user")
    password = Column(String)