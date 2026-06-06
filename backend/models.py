from sqlalchemy import Column, Integer, String, Float, Date, DateTime, ForeignKey, DECIMAL
from geoalchemy2 import Geometry
from datetime import datetime
from database import Base

class UnidadAdministrativa(Base):
    __tablename__ = "unidad_administrativa"
    id = Column(Integer, primary_key=True, index=True)
    codigo = Column(String(50), unique=True, nullable=False)
    nombre = Column(String(200), nullable=False)
    tipo = Column(String(50))
    nivel = Column(Integer)
    padre_id = Column(Integer, ForeignKey("unidad_administrativa.id"))
    geom = Column(Geometry("MULTIPOLYGON", srid=9377))
    created_at = Column(DateTime, default=datetime.now)
    updated_at = Column(DateTime, default=datetime.now, onupdate=datetime.now)

class UnidadEspacial(Base):
    __tablename__ = "unidad_espacial"
    id = Column(Integer, primary_key=True, index=True)
    folio_matricula = Column(String(50), unique=True)
    codigo_predial = Column(String(50))
    direccion = Column(String)
    area_terreno = Column(DECIMAL(15,2))
    area_construida = Column(DECIMAL(15,2))
    numero_habitantes = Column(Integer)
    numero_edificaciones = Column(Integer)
    unidad_administrativa_id = Column(Integer, ForeignKey("unidad_administrativa.id"))
    geom = Column(Geometry("MULTIPOLYGON", srid=9377))
    created_at = Column(DateTime, default=datetime.now)
    updated_at = Column(DateTime, default=datetime.now, onupdate=datetime.now)

class Interesados(Base):
    __tablename__ = "interesados"
    id = Column(Integer, primary_key=True, index=True)
    tipo_documento = Column(String(20))
    numero_documento = Column(String(50), unique=True, nullable=False)
    primer_nombre = Column(String(100))
    segundo_nombre = Column(String(100))
    primer_apellido = Column(String(100))
    segundo_apellido = Column(String(100))
    razon_social = Column(String(200))
    direccion = Column(String)
    telefono = Column(String(20))
    email = Column(String(200))
    tipo_persona = Column(String(20))
    created_at = Column(DateTime, default=datetime.now)

class TopografiaRepresentacion(Base):
    __tablename__ = "topografia_representacion"
    id = Column(Integer, primary_key=True, index=True)
    unidad_espacial_id = Column(Integer, ForeignKey("unidad_espacial.id"))
    tipo_levantamiento = Column(String(50))
    fecha_levantamiento = Column(Date)
    tecnica_medicion = Column(String(100))
    precision_horizontal = Column(DECIMAL(10,3))
    precision_vertical = Column(DECIMAL(10,3))
    archivo_plano = Column(String(500))
    archivo_nube_puntos = Column(String(500))
    geom = Column(Geometry("MULTILINESTRING", srid=9377))
    created_at = Column(DateTime, default=datetime.now)

class CartografiaCatastral(Base):
    __tablename__ = "cartografia_catastral"
    id = Column(Integer, primary_key=True, index=True)
    unidad_espacial_id = Column(Integer, ForeignKey("unidad_espacial.id"))
    tipo_mapa = Column(String(50))
    escala = Column(Integer)
    fecha_creacion = Column(Date)
    fecha_actualizacion = Column(Date)
    archivo_shape = Column(String(500))
    archivo_geotiff = Column(String(500))
    geom = Column(Geometry("GEOMETRY", srid=9377))
    created_at = Column(DateTime, default=datetime.now)