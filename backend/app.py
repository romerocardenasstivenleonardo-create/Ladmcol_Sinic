from fastapi import FastAPI, HTTPException, Depends
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
import models
import schemas
import database

app = FastAPI(title="LADMCOL SINIC API", version="1.0")

# Configuración CORS - Permite conexiones desde cualquier frontend
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Dependencia para obtener la sesión de la base de datos
def get_db():
    db = database.SessionLocal()
    try:
        yield db
    finally:
        db.close()

# ============================================
# RUTA RAÍZ - Mensaje de bienvenida
# ============================================
@app.get("/")
def root():
    return {
        "mensaje": "API LADMCOL SINIC funcionando correctamente",
        "documentacion": "/docs",
        "documentacion_alternativa": "/redoc",
        "endpoints_disponibles": [
            "/api/unidades-administrativas",
            "/api/unidades-espaciales",
            "/api/interesados",
            "/api/topografia",
            "/api/cartografia"
        ]
    }

# ============================================
# CRUD UNIDAD ADMINISTRATIVA
# ============================================

@app.get("/api/unidades-administrativas")
def get_unidades_administrativas(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Obtener todas las unidades administrativas"""
    return db.query(models.UnidadAdministrativa).offset(skip).limit(limit).all()

@app.get("/api/unidades-administrativas/{id}")
def get_unidad_administrativa(id: int, db: Session = Depends(get_db)):
    """Obtener una unidad administrativa por ID"""
    unidad = db.query(models.UnidadAdministrativa).filter(models.UnidadAdministrativa.id == id).first()
    if not unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    return unidad

@app.post("/api/unidades-administrativas")
def create_unidad_administrativa(unidad: schemas.UnidadAdministrativaCreate, db: Session = Depends(get_db)):
    """Crear una nueva unidad administrativa"""
    db_unidad = models.UnidadAdministrativa(**unidad.dict())
    db.add(db_unidad)
    db.commit()
    db.refresh(db_unidad)
    return db_unidad

@app.put("/api/unidades-administrativas/{id}")
def update_unidad_administrativa(id: int, unidad: schemas.UnidadAdministrativaUpdate, db: Session = Depends(get_db)):
    """Actualizar una unidad administrativa existente"""
    db_unidad = db.query(models.UnidadAdministrativa).filter(models.UnidadAdministrativa.id == id).first()
    if not db_unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    for key, value in unidad.dict(exclude_unset=True).items():
        setattr(db_unidad, key, value)
    db.commit()
    db.refresh(db_unidad)
    return db_unidad

@app.delete("/api/unidades-administrativas/{id}")
def delete_unidad_administrativa(id: int, db: Session = Depends(get_db)):
    """Eliminar una unidad administrativa"""
    db_unidad = db.query(models.UnidadAdministrativa).filter(models.UnidadAdministrativa.id == id).first()
    if not db_unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    db.delete(db_unidad)
    db.commit()
    return {"message": "Eliminado correctamente"}

# ============================================
# CRUD UNIDAD ESPACIAL
# ============================================

@app.get("/api/unidades-espaciales")
def get_unidades_espaciales(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Obtener todas las unidades espaciales (predios)"""
    return db.query(models.UnidadEspacial).offset(skip).limit(limit).all()

@app.get("/api/unidades-espaciales/{id}")
def get_unidad_espacial(id: int, db: Session = Depends(get_db)):
    """Obtener una unidad espacial por ID"""
    unidad = db.query(models.UnidadEspacial).filter(models.UnidadEspacial.id == id).first()
    if not unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    return unidad

@app.post("/api/unidades-espaciales")
def create_unidad_espacial(unidad: schemas.UnidadEspacialCreate, db: Session = Depends(get_db)):
    """Crear una nueva unidad espacial (predio)"""
    db_unidad = models.UnidadEspacial(**unidad.dict())
    db.add(db_unidad)
    db.commit()
    db.refresh(db_unidad)
    return db_unidad

@app.put("/api/unidades-espaciales/{id}")
def update_unidad_espacial(id: int, unidad: schemas.UnidadEspacialUpdate, db: Session = Depends(get_db)):
    """Actualizar una unidad espacial existente"""
    db_unidad = db.query(models.UnidadEspacial).filter(models.UnidadEspacial.id == id).first()
    if not db_unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    for key, value in unidad.dict(exclude_unset=True).items():
        setattr(db_unidad, key, value)
    db.commit()
    db.refresh(db_unidad)
    return db_unidad

@app.delete("/api/unidades-espaciales/{id}")
def delete_unidad_espacial(id: int, db: Session = Depends(get_db)):
    """Eliminar una unidad espacial"""
    db_unidad = db.query(models.UnidadEspacial).filter(models.UnidadEspacial.id == id).first()
    if not db_unidad:
        raise HTTPException(status_code=404, detail="Unidad no encontrada")
    db.delete(db_unidad)
    db.commit()
    return {"message": "Eliminado correctamente"}

# ============================================
# CRUD INTERESADOS
# ============================================

@app.get("/api/interesados")
def get_interesados(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Obtener todos los interesados (personas)"""
    return db.query(models.Interesados).offset(skip).limit(limit).all()

@app.get("/api/interesados/{id}")
def get_interesado(id: int, db: Session = Depends(get_db)):
    """Obtener un interesado por ID"""
    interesado = db.query(models.Interesados).filter(models.Interesados.id == id).first()
    if not interesado:
        raise HTTPException(status_code=404, detail="Interesado no encontrado")
    return interesado

@app.post("/api/interesados")
def create_interesado(interesado: schemas.InteresadosCreate, db: Session = Depends(get_db)):
    """Crear un nuevo interesado"""
    db_interesado = models.Interesados(**interesado.dict())
    db.add(db_interesado)
    db.commit()
    db.refresh(db_interesado)
    return db_interesado

@app.put("/api/interesados/{id}")
def update_interesado(id: int, interesado: schemas.InteresadosUpdate, db: Session = Depends(get_db)):
    """Actualizar un interesado existente"""
    db_interesado = db.query(models.Interesados).filter(models.Interesados.id == id).first()
    if not db_interesado:
        raise HTTPException(status_code=404, detail="Interesado no encontrado")
    for key, value in interesado.dict(exclude_unset=True).items():
        setattr(db_interesado, key, value)
    db.commit()
    db.refresh(db_interesado)
    return db_interesado

@app.delete("/api/interesados/{id}")
def delete_interesado(id: int, db: Session = Depends(get_db)):
    """Eliminar un interesado"""
    db_interesado = db.query(models.Interesados).filter(models.Interesados.id == id).first()
    if not db_interesado:
        raise HTTPException(status_code=404, detail="Interesado no encontrado")
    db.delete(db_interesado)
    db.commit()
    return {"message": "Eliminado correctamente"}

# ============================================
# CRUD TOPOGRAFÍA Y REPRESENTACIÓN
# ============================================

@app.get("/api/topografia")
def get_topografia(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Obtener todos los registros de topografía"""
    return db.query(models.TopografiaRepresentacion).offset(skip).limit(limit).all()

@app.get("/api/topografia/{id}")
def get_topografia_by_id(id: int, db: Session = Depends(get_db)):
    """Obtener un registro de topografía por ID"""
    topografia = db.query(models.TopografiaRepresentacion).filter(models.TopografiaRepresentacion.id == id).first()
    if not topografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    return topografia

@app.post("/api/topografia")
def create_topografia(topografia: schemas.TopografiaCreate, db: Session = Depends(get_db)):
    """Crear un nuevo registro de topografía"""
    db_topografia = models.TopografiaRepresentacion(**topografia.dict())
    db.add(db_topografia)
    db.commit()
    db.refresh(db_topografia)
    return db_topografia

@app.put("/api/topografia/{id}")
def update_topografia(id: int, topografia: schemas.TopografiaUpdate, db: Session = Depends(get_db)):
    """Actualizar un registro de topografía existente"""
    db_topografia = db.query(models.TopografiaRepresentacion).filter(models.TopografiaRepresentacion.id == id).first()
    if not db_topografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    for key, value in topografia.dict(exclude_unset=True).items():
        setattr(db_topografia, key, value)
    db.commit()
    db.refresh(db_topografia)
    return db_topografia

@app.delete("/api/topografia/{id}")
def delete_topografia(id: int, db: Session = Depends(get_db)):
    """Eliminar un registro de topografía"""
    db_topografia = db.query(models.TopografiaRepresentacion).filter(models.TopografiaRepresentacion.id == id).first()
    if not db_topografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    db.delete(db_topografia)
    db.commit()
    return {"message": "Eliminado correctamente"}

# ============================================
# CRUD CARTOGRAFÍA CATASTRAL
# ============================================

@app.get("/api/cartografia")
def get_cartografia(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Obtener todos los registros de cartografía catastral"""
    return db.query(models.CartografiaCatastral).offset(skip).limit(limit).all()

@app.get("/api/cartografia/{id}")
def get_cartografia_by_id(id: int, db: Session = Depends(get_db)):
    """Obtener un registro de cartografía por ID"""
    cartografia = db.query(models.CartografiaCatastral).filter(models.CartografiaCatastral.id == id).first()
    if not cartografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    return cartografia

@app.post("/api/cartografia")
def create_cartografia(cartografia: schemas.CartografiaCreate, db: Session = Depends(get_db)):
    """Crear un nuevo registro de cartografía catastral"""
    db_cartografia = models.CartografiaCatastral(**cartografia.dict())
    db.add(db_cartografia)
    db.commit()
    db.refresh(db_cartografia)
    return db_cartografia

@app.put("/api/cartografia/{id}")
def update_cartografia(id: int, cartografia: schemas.CartografiaUpdate, db: Session = Depends(get_db)):
    """Actualizar un registro de cartografía existente"""
    db_cartografia = db.query(models.CartografiaCatastral).filter(models.CartografiaCatastral.id == id).first()
    if not db_cartografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    for key, value in cartografia.dict(exclude_unset=True).items():
        setattr(db_cartografia, key, value)
    db.commit()
    db.refresh(db_cartografia)
    return db_cartografia

@app.delete("/api/cartografia/{id}")
def delete_cartografia(id: int, db: Session = Depends(get_db)):
    """Eliminar un registro de cartografía"""
    db_cartografia = db.query(models.CartografiaCatastral).filter(models.CartografiaCatastral.id == id).first()
    if not db_cartografia:
        raise HTTPException(status_code=404, detail="Registro no encontrado")
    db.delete(db_cartografia)
    db.commit()
    return {"message": "Eliminado correctamente"}

# ============================================
# MENSAJE AMIGABLE EN LA TERMINAL
# ============================================

def mostrar_mensaje():
    """Muestra un mensaje bonito en la terminal al iniciar el servidor"""
    print("\n" + "=" * 70)
    print("🚀 SERVIDOR LADMCOL SINIC INICIADO CORRECTAMENTE")
    print("=" * 70)
    print("\n📌 INTERFAZ GRÁFICA (Swagger UI):")
    print("   👉 http://127.0.0.1:8000/docs")
    print("\n📌 INTERFAZ ALTERNATIVA (ReDoc):")
    print("   👉 http://127.0.0.1:8000/redoc")
    print("\n📌 ENDPOINTS DISPONIBLES (5 CRUD completos):")
    print("   " + "-" * 50)
    print("   🏛️  UNIDADES ADMINISTRATIVAS:")
    print("       • GET    /api/unidades-administrativas")
    print("       • GET    /api/unidades-administrativas/{id}")
    print("       • POST   /api/unidades-administrativas")
    print("       • PUT    /api/unidades-administrativas/{id}")
    print("       • DELETE /api/unidades-administrativas/{id}")
    print("\n   🏠 UNIDADES ESPACIALES (Predios):")
    print("       • GET    /api/unidades-espaciales")
    print("       • GET    /api/unidades-espaciales/{id}")
    print("       • POST   /api/unidades-espaciales")
    print("       • PUT    /api/unidades-espaciales/{id}")
    print("       • DELETE /api/unidades-espaciales/{id}")
    print("\n   👥 INTERESADOS (Personas):")
    print("       • GET    /api/interesados")
    print("       • GET    /api/interesados/{id}")
    print("       • POST   /api/interesados")
    print("       • PUT    /api/interesados/{id}")
    print("       • DELETE /api/interesados/{id}")
    print("\n   📐 TOPOGRAFÍA Y REPRESENTACIÓN:")
    print("       • GET    /api/topografia")
    print("       • GET    /api/topografia/{id}")
    print("       • POST   /api/topografia")
    print("       • PUT    /api/topografia/{id}")
    print("       • DELETE /api/topografia/{id}")
    print("\n   🗺️  CARTOGRAFÍA CATASTRAL:")
    print("       • GET    /api/cartografia")
    print("       • GET    /api/cartografia/{id}")
    print("       • POST   /api/cartografia")
    print("       • PUT    /api/cartografia/{id}")
    print("       • DELETE /api/cartografia/{id}")
    print("\n" + "=" * 70)
    print("💡 TIP: Para probar la API, haz clic en el enlace de Swagger UI (/docs)")
    print("🛑 Para detener el servidor: CTRL + C")
    print("=" * 70 + "\n")

# ============================================
# INICIAR EL SERVIDOR
# ============================================

if __name__ == "__main__":
    import uvicorn
    mostrar_mensaje()
    uvicorn.run(app, host="127.0.0.1", port=8000)
