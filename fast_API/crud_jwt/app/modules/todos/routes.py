from fastapi import APIRouter

from app.db.deps import db_dependency
from app.modules.todos import model

todos_router = APIRouter(
    prefix="/todos",
    tags = ["Todos"]
)

@todos_router.get("/")
def get_all_todos(db:db_dependency):
    return db.query(model.Todos).all()
     