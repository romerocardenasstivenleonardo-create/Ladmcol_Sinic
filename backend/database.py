from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker

# CAMBIA 'postgres' y 'tucontraseña' por los tuyos
SQLALCHEMY_DATABASE_URL = "postgresql://postgres:tucontraseña@localhost:5432/ladmcol"

engine = create_engine(SQLALCHEMY_DATABASE_URL)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()