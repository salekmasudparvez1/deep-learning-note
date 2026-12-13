"""add_phone_number_to_users

Revision ID: 6991c68fd805
Revises: 
Create Date: 2026-12-13 22:24:25.371779

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = '6991c68fd805'
down_revision: Union[str, Sequence[str], None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    op.add_column(
        "users",
        sa.Column("phone_number", sa.String(length=20), nullable=True)
    )
    pass


def downgrade() -> None:
    """Downgrade schema."""
    pass
