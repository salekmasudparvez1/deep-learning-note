from sqlalchemy import create_engine 
from sqlalchemy.orm import sessionmaker

# database_name = "todomanagement.db"

# sqlite_url = f"sqlite:///./{database_name}"


database_name = "todo_database"
username = "postgres"
password = "password"
postgresql_url = f"postgresql://{username}:{password}@localhost:5432/{database_name}"
connect_args = {"check_same_thread": True}
engine = create_engine(postgresql_url)

session_local = sessionmaker(autoflush=False, autocommit=False,bind=engine)