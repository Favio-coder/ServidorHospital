from app.database import engine
from sqlalchemy import text

def test_db():
    try:
        with engine.connect() as conn: 
            resultado = conn.execute(text('Select 1'))
            print("Conexión Exitosa :D")

            if resultado.scalar() == 1:
                print("Si funciona el test")
            else:
                print("No funciona el test")

    except Exception as e:
        print("Error de conexión: ")
        print(e)

if __name__ == "__main__":
    test_db()
