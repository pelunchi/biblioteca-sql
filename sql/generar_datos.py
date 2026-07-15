from faker import Faker
import psycopg2
import random

fake = Faker('es_MX')

conn = psycopg2.connect(
    host="localhost",
    port="5433",
    dbname="biblioteca",
    user="admin",
    password="admin123"
)
cur = conn.cursor()

# Insertar autores
autor_ids = []
for _ in range(15):
    cur.execute(
        "INSERT INTO autor (nombre, nacionalidad) VALUES (%s, %s) RETURNING id_autor",
        (fake.name(), fake.country())
    )
    autor_ids.append(cur.fetchone()[0])

# Insertar categorías
categorias = ["Ficción", "Historia", "Ciencia", "Poesía", "Biografía"]
categoria_ids = []
for nombre in categorias:
    cur.execute(
        "INSERT INTO categoria (nombre) VALUES (%s) RETURNING id_categoria",
        (nombre,)
    )
    categoria_ids.append(cur.fetchone()[0])

# Insertar libros
libro_ids = []
for _ in range(50):
    cur.execute(
        "INSERT INTO libro (titulo, id_autor, anio_publicacion) VALUES (%s, %s, %s) RETURNING id_libro",
        (fake.catch_phrase(), random.choice(autor_ids), random.randint(1950, 2023))
    )
    libro_id = cur.fetchone()[0]
    libro_ids.append(libro_id)
    # Cada libro tiene 1 o 2 categorías
    for cat_id in random.sample(categoria_ids, k=random.randint(1, 2)):
        cur.execute(
            "INSERT INTO libro_categoria (id_libro, id_categoria) VALUES (%s, %s)",
            (libro_id, cat_id)
        )

# Insertar usuarios
usuario_ids = []
for _ in range(30):
    cur.execute(
        "INSERT INTO usuario (nombre, email) VALUES (%s, %s) RETURNING id_usuario",
        (fake.name(), fake.unique.email())
    )
    usuario_ids.append(cur.fetchone()[0])

# Insertar préstamos
for _ in range(80):
    cur.execute(
        "INSERT INTO prestamo (id_libro, id_usuario, fecha_prestamo) VALUES (%s, %s, %s)",
        (random.choice(libro_ids), random.choice(usuario_ids), fake.date_between(start_date='-1y'))
    )

conn.commit()
cur.close()
conn.close()
print("¡Datos generados exitosamente!")