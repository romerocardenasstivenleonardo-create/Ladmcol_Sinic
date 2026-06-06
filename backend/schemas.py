from pydantic import BaseModel
from typing import Optional
from datetime import date, datetime

class UnidadAdministrativaBase(BaseModel):
    codigo: str
    nombre: str
    tipo: Optional[str] = None
    nivel: Optional[int] = None
    padre_id: Optional[int] = None

class UnidadAdministrativaCreate(UnidadAdministrativaBase):
    pass

class UnidadAdministrativaUpdate(BaseModel):
    codigo: Optional[str] = None
    nombre: Optional[str] = None
    tipo: Optional[str] = None
    nivel: Optional[int] = None
    padre_id: Optional[int] = None

class UnidadAdministrativaOut(UnidadAdministrativaBase):
    id: int
    created_at: datetime
    updated_at: datetime
    class Config:
        from_attributes = True

class UnidadEspacialBase(BaseModel):
    folio_matricula: Optional[str] = None
    codigo_predial: Optional[str] = None
    direccion: Optional[str] = None
    area_terreno: Optional[float] = None
    area_construida: Optional[float] = None
    numero_habitantes: Optional[int] = None
    numero_edificaciones: Optional[int] = None
    unidad_administrativa_id: Optional[int] = None

class UnidadEspacialCreate(UnidadEspacialBase):
    pass

class UnidadEspacialUpdate(BaseModel):
    folio_matricula: Optional[str] = None
    codigo_predial: Optional[str] = None
    direccion: Optional[str] = None
    area_terreno: Optional[float] = None
    area_construida: Optional[float] = None
    numero_habitantes: Optional[int] = None
    numero_edificaciones: Optional[int] = None

class InteresadosBase(BaseModel):
    tipo_documento: Optional[str] = None
    numero_documento: str
    primer_nombre: Optional[str] = None
    segundo_nombre: Optional[str] = None
    primer_apellido: Optional[str] = None
    segundo_apellido: Optional[str] = None
    razon_social: Optional[str] = None
    direccion: Optional[str] = None
    telefono: Optional[str] = None
    email: Optional[str] = None
    tipo_persona: Optional[str] = None

class InteresadosCreate(InteresadosBase):
    pass

class InteresadosUpdate(BaseModel):
    tipo_documento: Optional[str] = None
    primer_nombre: Optional[str] = None
    segundo_nombre: Optional[str] = None
    primer_apellido: Optional[str] = None
    segundo_apellido: Optional[str] = None
    razon_social: Optional[str] = None
    direccion: Optional[str] = None
    telefono: Optional[str] = None
    email: Optional[str] = None

class TopografiaBase(BaseModel):
    unidad_espacial_id: int
    tipo_levantamiento: Optional[str] = None
    fecha_levantamiento: Optional[date] = None
    tecnica_medicion: Optional[str] = None
    precision_horizontal: Optional[float] = None
    precision_vertical: Optional[float] = None

class TopografiaCreate(TopografiaBase):
    pass

class TopografiaUpdate(BaseModel):
    tipo_levantamiento: Optional[str] = None
    fecha_levantamiento: Optional[date] = None
    tecnica_medicion: Optional[str] = None
    precision_horizontal: Optional[float] = None
    precision_vertical: Optional[float] = None

class CartografiaBase(BaseModel):
    unidad_espacial_id: int
    tipo_mapa: Optional[str] = None
    escala: Optional[int] = None
    fecha_creacion: Optional[date] = None
    fecha_actualizacion: Optional[date] = None

class CartografiaCreate(CartografiaBase):
    pass

class CartografiaUpdate(BaseModel):
    tipo_mapa: Optional[str] = None
    escala: Optional[int] = None
    fecha_creacion: Optional[date] = None
    fecha_actualizacion: Optional[date] = None