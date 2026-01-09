from sqlalchemy.orm import Session
from sqlalchemy import text


def obtener_doctores(db: Session):
    query = text('SELECT * FROM doctores;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_pacientes(db: Session):
    query= text('SELECT * FROM pacientes;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_consultas(db: Session):
    query= text('SELECT * FROM consultas;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_enfermedades(db: Session):
    query= text('SELECT * FROM enfermedades;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_especialidades(db: Session):
    query= text('SELECT * FROM especialidades;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_examenes(db: Session):
    query= text('SELECT * FROM examenes;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_hospitalizaciones(db: Session):
    query= text('SELECT * FROM hospitalizaciones;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]

def obtener_resultados_examen(db: Session):
    query= text('SELECT * FROM resultados_examen;')
    result = db.execute(query)

    return [dict(row._mapping) for row in result]
