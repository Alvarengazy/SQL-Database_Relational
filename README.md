<div align="center">

# 🗄️ SQL --- Database_Relational

**Connect data. Query with purpose. Build solid foundations.**

A practical study of relational SQL using PostgreSQL.

Um estudo prático de SQL relacional utilizando PostgreSQL.

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1)
![Language](https://img.shields.io/badge/Language-SQL-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)
![Documentation](https://img.shields.io/badge/Documentation-Bilingual-blue)

[English](#-english) · [Português](#-português) · [Roadmap](#-roadmap) · [Project Structure](#-project-structure)

</div>

---

<details open>
<summary><h2>🇺🇸 English</h2></summary>

## 📌 About the project

This repository documents the relational SQL stage of my database studies using PostgreSQL.

Building on the fundamentals covered in the previous repository, `SQL-Database_Fundamentals`, this stage focused on how tables relate to one another and how to query and summarize data across those relationships.

The practical model uses two tables: `rotina` and `categorias`.

## 📚 What you will find here

- **Relational modeling** --- organizing related information in separate tables.
- **Primary keys** --- uniquely identifying records.
- **Foreign keys** --- defining and enforcing relationships between tables.
- **`ALTER TABLE`** --- modifying an existing table.
- **`JOIN`** --- retrieving related information from multiple tables.
- **`GROUP BY`** --- grouping records for summaries.
- **`COUNT`** --- counting records within a query.
- **SQL scripts** --- commands practiced during this stage.

## 🔗 1. Creating the categories table

The `categorias` table stores category names separately from the routines.

```sql
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);
```

## 🔑 2. Relating tables with a foreign key

The `rotina` table receives a `categoria_id` column that references the `id` of a category.

```sql
ALTER TABLE rotina
ADD COLUMN categoria_id INTEGER;

ALTER TABLE rotina
ADD CONSTRAINT fk_rotina_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(id);
```

- `categoria_id` stores the category ID associated with a routine.
- `FOREIGN KEY` defines the relationship.
- PostgreSQL checks that the referenced category exists.

## 🔍 3. Retrieving related data with `JOIN`

```sql
SELECT
    rotina.titulo,
    categorias.nome
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id;
```

`JOIN` combines information from related tables. The `ON` condition defines how their records match.

## 🧮 4. Grouping data with `GROUP BY`

```sql
SELECT
    categorias.nome,
    COUNT(rotina.id) AS total_rotinas
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id
GROUP BY categorias.nome;
```

`GROUP BY` groups routines by category, while `COUNT` calculates how many routines belong to each group.

## 💡 Important relational SQL principles

- A primary key uniquely identifies a record.
- A foreign key references a key in another table and enforces referential integrity.
- A relationship connects records; it does not create a nested table inside another table.
- `JOIN` queries information from related tables.
- `GROUP BY` creates groups that can be summarized with aggregate functions such as `COUNT`.
- `ALTER TABLE` can modify a table after it has been created.

</details>

---

<details>
<summary><h2>🇧🇷 Português</h2></summary>

## 📌 Sobre o projeto

Este repositório documenta a etapa de SQL relacional dos meus estudos de banco de dados utilizando PostgreSQL.

Dando continuidade aos fundamentos estudados no repositório anterior, `SQL-Database_Fundamentals`, esta etapa teve como foco entender como tabelas se relacionam e como consultar e resumir dados por meio desses relacionamentos.

O modelo prático utiliza duas tabelas: `rotina` e `categorias`.

## 📚 O que você encontrará aqui

- **Modelagem relacional** --- organizar informações relacionadas em tabelas separadas.
- **Chaves primárias** --- identificar registros de forma única.
- **Chaves estrangeiras** --- definir e garantir relacionamentos entre tabelas.
- **`ALTER TABLE`** --- modificar uma tabela existente.
- **`JOIN`** --- consultar informações relacionadas em mais de uma tabela.
- **`GROUP BY`** --- agrupar registros para gerar resumos.
- **`COUNT`** --- contar registros dentro de uma consulta.
- **Scripts SQL** --- comandos praticados durante esta etapa.

## 🔗 1. Criando a tabela de categorias

A tabela `categorias` armazena os nomes das categorias separadamente das rotinas.

```sql
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);
```

## 🔑 2. Relacionando tabelas com uma chave estrangeira

A tabela `rotina` recebe uma coluna `categoria_id`, que referencia o `id` de uma categoria.

```sql
ALTER TABLE rotina
ADD COLUMN categoria_id INTEGER;

ALTER TABLE rotina
ADD CONSTRAINT fk_rotina_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(id);
```

- `categoria_id` armazena o ID da categoria associada à rotina.
- `FOREIGN KEY` define o relacionamento.
- O PostgreSQL verifica se a categoria referenciada existe.

## 🔍 3. Consultando dados relacionados com `JOIN`

```sql
SELECT
    rotina.titulo,
    categorias.nome
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id;
```

O `JOIN` combina informações de tabelas relacionadas. A condição `ON` define como os registros correspondem entre si.

## 🧮 4. Agrupando dados com `GROUP BY`

```sql
SELECT
    categorias.nome,
    COUNT(rotina.id) AS total_rotinas
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id
GROUP BY categorias.nome;
```

O `GROUP BY` agrupa as rotinas por categoria, enquanto `COUNT` calcula quantas rotinas pertencem a cada grupo.

## 💡 Princípios importantes de SQL relacional

- Uma chave primária identifica um registro de forma única.
- Uma chave estrangeira referencia uma chave de outra tabela e garante a integridade referencial.
- Um relacionamento conecta registros; não cria uma tabela interna dentro de outra tabela.
- `JOIN` consulta informações de tabelas relacionadas.
- `GROUP BY` cria grupos que podem ser resumidos com funções de agregação, como `COUNT`.
- `ALTER TABLE` permite modificar uma tabela depois de criada.

</details>

---

## 🗺️ Roadmap

### SQL Relational / SQL Relacional

- [x] Create a separate categories table / Criar uma tabela separada para categorias
- [x] Relate tables using a foreign key / Relacionar tabelas com uma chave estrangeira
- [x] Modify a table with `ALTER TABLE` / Modificar uma tabela com `ALTER TABLE`
- [x] Retrieve related data with `JOIN` / Consultar dados relacionados com `JOIN`
- [x] Group records with `GROUP BY` / Agrupar registros com `GROUP BY`
- [x] Count grouped records with `COUNT` / Contar registros agrupados com `COUNT`

🏁 **Project status: Completed.** The relational SQL topics planned for this stage have been studied and practiced.

🏁 **Status do projeto: Concluído.** Os tópicos de SQL relacional planejados para esta etapa foram estudados e praticados.

---

## 📂 Project Structure

```text
SQL-Database_Relational/
├── README.md
├── rotina_fase2.sql
├── categorias_fase2.sql
└── CREATE DATA BASE_fase2.sql
```

### Script order / Ordem dos scripts

1. `CREATE DATA BASE_fase2.sql` --- creates the database / cria o banco de dados.
2. `rotina_fase2.sql` --- creates and works with the `rotina` table / cria e trabalha com a tabela `rotina`.
3. `categorias_fase2.sql` --- creates categories, adds the relationship, and contains relational queries / cria categorias, adiciona o relacionamento e contém consultas relacionais.

The categories script depends on the `rotina` table being present.

O script de categorias depende da existência da tabela `rotina`.

---

<div align="center">

## 🧠 Philosophy

> Learn the structure. Understand the relationship. Respect the data.

> Aprenda a estrutura. Entenda o relacionamento. Respeite os dados.

Made with ☕, curiosity, and consistency.

Feito com ☕, curiosidade e consistência.

</div>
