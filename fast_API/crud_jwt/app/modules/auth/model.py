from sqlalchemy import Boolean, String, Integer
from sqlalchemy.orm import Mapped, mapped_column,relationship
from typing import TYPE_CHECKING

from app.db.base import Base

if TYPE_CHECKING:
    from app.modules.todos.model import Todos



class Users(Base):
    __tablename__ = "users"

    id: Mapped[int] = mapped_column(
        Integer,
        primary_key=True,
        index=True
    )

    email: Mapped[str] = mapped_column(
        String(255),
        unique=True,
        nullable=False,
        index=True
    )

    username: Mapped[str] = mapped_column(
        String(50),
        unique=True,
        nullable=False,
        index=True
    )

    firstname: Mapped[str] = mapped_column(
        String(100),
        nullable=False
    )

    lastname: Mapped[str] = mapped_column(
        String(100),
        nullable=False
    )

    password: Mapped[str] = mapped_column(
        String(255),
        nullable=False
    )

    is_active: Mapped[bool] = mapped_column(
        Boolean,
        default=True,
        nullable=False
    )
    phone_number: Mapped[str] = mapped_column(
        String(20),
        nullable=True
    )

    role: Mapped[str] = mapped_column(
        String(20),
        default="user",
        nullable=False
    )
    todos: Mapped[list["Todos"]] = relationship(
        "Todos",
        back_populates="user",
    )
