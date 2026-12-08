from sqlalchemy import Boolean, Column, ForeignKey, Integer, String

from app.db.base import Base;


class Todos (Base):
    __tablename__ = "todos"
    id =  Column(Integer, primary_key = True)
    title = Column(String)
    descriptiom = Column(String)
    priority = Column(Integer)
    is_completed = Column(Boolean, default = False)
    owner_id = Column(Integer, ForeignKey('users.id'))
    
