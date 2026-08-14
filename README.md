# 🏥 Clínica New Age — Base de Datos II

Proyecto de la materia Base de Datos II, que cubre tanto el modelo **relacional (T-SQL)** como una parte de **NoSQL**, sobre un caso de negocio de gestión de una clínica: pacientes, profesionales, turnos, terapias alternativas y ventas de productos.

![T-SQL](https://img.shields.io/badge/T--SQL-1c3f7c?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![NoSQL](https://img.shields.io/badge/NoSQL-1c3f7c?style=for-the-badge&logo=mongodb&logoColor=white)

<br>

## 📄 Archivos

- **`ClinicaNewAgeScript.sql`** — Creación de la base de datos y sus tablas (esquema relacional).
- **`1_IndicesYCargaDeDatosScript.sql`** — Índices y carga de datos de prueba.
- **`2_ScriptsTSQL.sql`** — Consultas complejas, procedimientos almacenados, triggers y vistas.
- **`CLINICA_NEWAGE_NOSQL.js`** — Ejercicios de modelado y consultas en NoSQL sobre el mismo dominio.

<br>

## 🔑 Qué incluye el lado T-SQL

- **Vistas** para simplificar consultas que se repetían.
- **Procedimientos almacenados** para centralizar lógica de negocio.
- **Triggers** para mantener la integridad de los datos automáticamente.
- **Índices** para que las consultas no se degraden a medida que crecen los datos.
- **Subconsultas y CTEs** (Common Table Expressions) para consultas más complejas y legibles.

<br>

## ⚙️ Cómo correrlo

1. Ejecutá `ClinicaNewAgeScript.sql` primero — crea la base y las tablas.
2. Ejecutá `1_IndicesYCargaDeDatosScript.sql` — agrega índices y carga los datos de prueba.
3. Ejecutá `2_ScriptsTSQL.sql` — corre las consultas, procedimientos, triggers y vistas.
4. `CLINICA_NEWAGE_NOSQL.js` es independiente del modelo relacional — pensado para correr contra una instancia de MongoDB.

> Nota: los datos de carga (nombres, emails, teléfonos) son completamente ficticios, generados solo para pruebas.

<br>

## 🛠️ Stack

`T-SQL` `SQL Server` `Procedimientos Almacenados` `Triggers` `Vistas` `Índices` `NoSQL`

<br>

## 👤 Autor

**Mateo Bragunde** — [LinkedIn](https://www.linkedin.com/in/mateo-bragunde-dufour-627602361) · [Portfolio](https://mateob18.github.io/)
