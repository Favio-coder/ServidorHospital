from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session
from database import get_deb

from models import obtener_doctores
from models import obtener_pacientes
from models import obtener_consultas
from models import obtener_enfermedades
from models import obtener_especialidades
from models import obtener_examenes
from models import obtener_hospitalizaciones
from models import obtener_resultados_examen

app = FastAPI()

@app.get("/devDoctores")
def listDoctores(db: Session = Depends(get_deb)):
    doctores = obtener_doctores(db)
    return doctores

@app.get("/devPacientes")
def listPacientes(db: Session = Depends(get_deb)):
    pacientes = obtener_pacientes(db)
    return pacientes
    
@app.get("/devConsultas")
def listConsultas(db: Session = Depends(get_deb)):
    consultas = obtener_consultas(db)
    return consultas

@app.get("/devEnfermedades")
def listEnfermedades(db: Session = Depends(get_deb)):
    enfermedades = obtener_enfermedades(db)
    return enfermedades

@app.get("/devEspecialidades")
def listEspecialidades(db: Session = Depends(get_deb)):
    especialidades = obtener_especialidades(db)
    return especialidades

@app.get("/devExamenes")
def listExamenes(db: Session = Depends(get_deb)):
    examenes = obtener_examenes(db)
    return examenes

@app.get("/devHospitalizaciones")
def listHospitalizaciones(db: Session = Depends(get_deb)):
    hospitalizaciones = obtener_hospitalizaciones(db)
    return hospitalizaciones

@app.get("/devResultadoExamen")
def listResultados(db: Session = Depends(get_deb)):
    resultados = obtener_resultados_examen(db)
    return resultados