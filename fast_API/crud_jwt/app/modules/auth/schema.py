from pydantic import BaseModel, Field;

class UserCreate(BaseModel):
    email : str
    username : str = Field(min_length=3 , max_length=10)
    firstname:str = Field(min_length=3, max_length=10)
    lastname : str = Field(min_length=3, max_length=10)
    password:str
