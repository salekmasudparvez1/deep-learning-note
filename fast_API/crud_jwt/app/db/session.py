from sqlalchemy import create_engine 
from sqlalchemy.orm import sessionmaker

database_name = "todomanagement.db"

sqlite_url = f"sqlite:///./{database_name}"

connect_args = {"check_same_thread": False}
engine = create_engine(sqlite_url, connect_args=connect_args)

session_local = sessionmaker(autoflush=False, autocommit=False,bind=engine)