# todos/model.py
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.modules.auth.model import Users

from sqlalchemy import Boolean, String, Integer, ForeignKey
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.modules.auth.model import Users


class Todos(Base):
    __tablename__ = "todos"
    id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    title: Mapped[str] = mapped_column(String(225), nullable=False)
    description: Mapped[str] = mapped_column(String(225), nullable=False)
    is_publish: Mapped[bool] = mapped_column(Boolean, default=True)
    user_id: Mapped[int] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), nullable=False
    )
    user: Mapped["Users"] = relationship("Users", back_populates="todos")
