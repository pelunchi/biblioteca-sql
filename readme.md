# Sistema de Gestión de Biblioteca

Base de datos relacional para gestionar préstamos de libros, con control de disponibilidad,
usuarios y categorías.

## Diagrama ER
![Diagrama ER](docs/diagrama-er.png)

## Decisiones de diseño
- Se normalizó hasta 3FN: la relación Libro-Categoría se separó en tabla intermedia
  `libro_categoria` para evitar duplicar categorías como columnas repetidas.
- Se agregó un `CHECK` en `fecha_devolucion` para evitar devoluciones anteriores al préstamo.
- Se creó un índice en `fecha_prestamo` porque es el campo más consultado en reportes,
  reduciendo el costo de la consulta de Seq Scan a Index Scan (ver sección de rendimiento).

## Cómo correrlo
\`\`\`bash
docker compose up -d
python -m venv venv
source venv/bin/activate  # o venv\Scripts\activate en Windows
pip install faker psycopg2-binary
python sql/generar_datos.py
\`\`\`

## Consultas de ejemplo
Ver `sql/02_consultas.sql`

## Rendimiento
Antes del índice: Seq Scan, costo ~450
Después del índice: Index Scan, costo ~12