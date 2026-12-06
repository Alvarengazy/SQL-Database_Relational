::: {align="center"}
# 🗄️ SQL --- Database_Relational

**Store data. Query with purpose. Build solid foundations.**

A practical introduction to SQL and relational databases using
PostgreSQL.

Um estudo prático de SQL e bancos de dados relacionais utilizando
PostgreSQL.

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1)
![Language](https://img.shields.io/badge/Language-SQL-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)
![Documentation](https://img.shields.io/badge/Documentation-Bilingual-blue)

[English](#-english) · [Português](#-português) · [Roadmap](#-roadmap) ·
[Project Structure](#-project-structure)
:::

------------------------------------------------------------------------

```{=html}
<details open>
```
```{=html}
<summary>
```
```{=html}
<h2>
```
🇺🇸 English

```{=html}
</h2>
```
```{=html}
</summary>
```
## 📌 About the project

This project documents my completed study of SQL fundamentals and
relational database concepts using PostgreSQL.

The goal was to understand how databases store, organize, relate, and
manipulate information through SQL commands.

The study began with essential operations on the `rotina` table and
evolved into a relational structure using a separate `categorias` table,
a foreign key, joins, and grouped queries.

## 📚 What you will find here

-   **Database structure** --- create tables and define columns, data
    types, and constraints.
-   **Data manipulation** --- insert, retrieve, update, and delete
    records.
-   **Filtering and sorting** --- use conditions to retrieve specific
    information.
-   **Text search** --- search for patterns inside text columns.
-   **Basic aggregation** --- count records using aggregate functions.
-   **Relational modeling** --- connect tables using primary and foreign
    keys.
-   **Joining tables** --- retrieve related information with `JOIN`.
-   **Grouping data** --- summarize records using `GROUP BY` and
    `COUNT`.
-   **Practical SQL scripts** --- commands developed and tested
    throughout the study.

## 🏗️ 1. Creating a table --- `CREATE TABLE`

A table stores related information in rows and columns.

``` sql
CREATE TABLE rotina (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    concluida BOOLEAN NOT NULL DEFAULT FALSE
);
```

### Understanding the structure

  Element           Purpose
  ----------------- -----------------------------------------------------
  `SERIAL`          Generates numeric IDs automatically
  `PRIMARY KEY`     Uniquely identifies each record
  `VARCHAR(100)`    Stores text with a maximum length of 100 characters
  `NOT NULL`        Prevents a column from receiving `NULL`
  `BOOLEAN`         Stores `TRUE` or `FALSE`
  `DEFAULT FALSE`   Uses `FALSE` when no value is provided

## ➕ 2. Inserting data --- `INSERT`

The `INSERT INTO` command adds new records to a table.

``` sql
INSERT INTO rotina (titulo, concluida)
VALUES ('Study SQL', FALSE);
```

When a column has an automatic or default value, it can be omitted:

``` sql
INSERT INTO rotina (titulo)
VALUES ('Learn PostgreSQL');
```

In this example, PostgreSQL generates the ID and sets `concluida` to
`FALSE`.

## 🔍 3. Retrieving data --- `SELECT`

The `SELECT` command retrieves information from a table.

``` sql
SELECT * FROM rotina;
```

The `*` represents all columns.

Specific columns can also be selected:

``` sql
SELECT titulo, concluida
FROM rotina;
```

## 🎯 4. Filtering records --- `WHERE`

The `WHERE` clause filters records according to a condition.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE;
```

### Combining conditions with `AND`

Both conditions must be true.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE
AND id > 1;
```

### Combining conditions with `OR`

At least one condition must be true.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE
OR id = 2;
```

## ↕️ 5. Sorting results --- `ORDER BY`

The `ORDER BY` clause organizes query results.

``` sql
SELECT * FROM rotina
ORDER BY id ASC;
```

-   `ASC` --- ascending order.
-   `DESC` --- descending order.

Sorting by text is also possible:

``` sql
SELECT * FROM rotina
ORDER BY titulo ASC;
```

## 🔢 6. Limiting results --- `LIMIT`

The `LIMIT` clause restricts the number of records returned.

``` sql
SELECT * FROM rotina
ORDER BY id DESC
LIMIT 1;
```

This query returns at most one record after sorting.

## 🔎 7. Searching text --- `LIKE`

The `LIKE` operator searches for text patterns.

``` sql
SELECT * FROM rotina
WHERE titulo LIKE '%SQL%';
```

The `%` wildcard represents zero or more characters.

  Pattern     Meaning
  ----------- -------------------
  `'SQL%'`    Starts with `SQL`
  `'%SQL'`    Ends with `SQL`
  `'%SQL%'`   Contains `SQL`

In PostgreSQL, `LIKE` is case-sensitive. `ILIKE` performs a
case-insensitive search.

``` sql
SELECT * FROM rotina
WHERE titulo ILIKE '%sql%';
```

## 🧮 8. Counting records --- `COUNT`

The `COUNT` function returns the number of records matching a query.

``` sql
SELECT COUNT(*) FROM rotina;
```

Counting only pending tasks:

``` sql
SELECT COUNT(*) FROM rotina
WHERE concluida = FALSE;
```

`COUNT(*)` counts rows; it does not return the complete records.

## ✏️ 9. Updating data --- `UPDATE`

The `UPDATE` command modifies existing records.

``` sql
UPDATE rotina
SET concluida = TRUE
WHERE id = 1;
```

The `WHERE` clause identifies which record should be updated.

Without a `WHERE` clause, every record in the table would be updated.

## 🗑️ 10. Deleting data --- `DELETE`

The `DELETE` command removes records from a table.

``` sql
DELETE FROM rotina
WHERE id = 1;
```

The table structure remains after deleting a record.

**Important:** Always check the `WHERE` condition before executing an
`UPDATE` or `DELETE`.

## 💡 Important SQL principles

-   SQL commands are terminated with a semicolon (`;`).
-   Text values are written using single quotes.
-   `WHERE` filters records before `ORDER BY` sorts them.
-   `ORDER BY` must appear before `LIMIT`.
-   `DELETE` removes records; `DROP TABLE` removes the table itself.
-   Primary key values should generally remain stable after creation.
-   Automatic IDs should be generated by the database instead of being
    manually changed.

## 🔗 11. Relational SQL --- categories and routines

The study evolved from a single-table structure into a simple relational
model.

### Creating the `categorias` table

``` sql
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);
```

The `categorias` table stores category names, while `rotina` stores
individual tasks.

### Adding a relationship with a foreign key

``` sql
ALTER TABLE rotina
ADD COLUMN categoria_id INTEGER;

ALTER TABLE rotina
ADD CONSTRAINT fk_rotina_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(id);
```

`categoria_id` stores the ID of the category associated with a routine.
The foreign key makes PostgreSQL enforce that the referenced category
exists.

### Joining related tables --- `JOIN`

``` sql
SELECT
    rotina.titulo,
    categorias.nome
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id;
```

`JOIN` combines information from related tables in a query. The `ON`
condition specifies how the rows are matched.

### Grouping records --- `GROUP BY`

``` sql
SELECT
    categorias.nome,
    COUNT(rotina.id) AS total_rotinas
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id
GROUP BY categorias.nome;
```

`GROUP BY` groups routines by category, while `COUNT` calculates how
many routines belong to each group.

```{=html}
</details>
```

------------------------------------------------------------------------

```{=html}
<details>
```
```{=html}
<summary>
```
```{=html}
<h2>
```
🇧🇷 Português

```{=html}
</h2>
```
```{=html}
</summary>
```
## 📌 Sobre o projeto

Este projeto documenta a conclusão dos meus estudos de fundamentos de
SQL e conceitos de bancos de dados relacionais utilizando PostgreSQL.

O objetivo foi compreender como bancos de dados armazenam, organizam,
relacionam e manipulam informações por meio de comandos SQL.

O estudo começou com operações essenciais na tabela `rotina` e evoluiu
para uma estrutura relacional com uma tabela separada `categorias`,
chave estrangeira, consultas com `JOIN` e agrupamentos.

## 📚 O que você encontrará aqui

-   **Estrutura de banco de dados** --- criação de tabelas, colunas,
    tipos de dados e restrições.
-   **Manipulação de dados** --- inserir, consultar, atualizar e excluir
    registros.
-   **Filtros e ordenação** --- utilizar condições para buscar
    informações específicas.
-   **Pesquisa textual** --- encontrar padrões dentro de colunas de
    texto.
-   **Agregação básica** --- contar registros com funções de agregação.
-   **Modelagem relacional** --- relacionar tabelas por meio de chaves
    primárias e estrangeiras.
-   **Junção de tabelas** --- consultar informações relacionadas com
    `JOIN`.
-   **Agrupamento de dados** --- resumir registros usando `GROUP BY` e
    `COUNT`.
-   **Scripts SQL práticos** --- comandos desenvolvidos e testados
    durante os estudos.

## 🏗️ 1. Criando uma tabela --- `CREATE TABLE`

Uma tabela armazena informações relacionadas em linhas e colunas.

``` sql
CREATE TABLE rotina (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    concluida BOOLEAN NOT NULL DEFAULT FALSE
);
```

### Entendendo a estrutura

  Elemento          Finalidade
  ----------------- ------------------------------------------------
  `SERIAL`          Gera IDs numéricos automaticamente
  `PRIMARY KEY`     Identifica cada registro de forma única
  `VARCHAR(100)`    Armazena texto com até 100 caracteres
  `NOT NULL`        Impede que a coluna receba `NULL`
  `BOOLEAN`         Armazena `TRUE` ou `FALSE`
  `DEFAULT FALSE`   Define `FALSE` quando nenhum valor é informado

## ➕ 2. Inserindo dados --- `INSERT`

O comando `INSERT INTO` adiciona novos registros à tabela.

``` sql
INSERT INTO rotina (titulo, concluida)
VALUES ('Estudar SQL', FALSE);
```

Quando uma coluna possui valor automático ou padrão, ela pode ser
omitida:

``` sql
INSERT INTO rotina (titulo)
VALUES ('Aprender PostgreSQL');
```

Nesse exemplo, o PostgreSQL gera o ID e define `concluida` como `FALSE`.

## 🔍 3. Consultando dados --- `SELECT`

O comando `SELECT` recupera informações de uma tabela.

``` sql
SELECT * FROM rotina;
```

O `*` representa todas as colunas.

Também podemos selecionar colunas específicas:

``` sql
SELECT titulo, concluida
FROM rotina;
```

## 🎯 4. Filtrando registros --- `WHERE`

A cláusula `WHERE` filtra registros de acordo com uma condição.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE;
```

### Combinando condições com `AND`

As duas condições precisam ser verdadeiras.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE
AND id > 1;
```

### Combinando condições com `OR`

Pelo menos uma condição precisa ser verdadeira.

``` sql
SELECT * FROM rotina
WHERE concluida = FALSE
OR id = 2;
```

## ↕️ 5. Ordenando resultados --- `ORDER BY`

A cláusula `ORDER BY` organiza os resultados da consulta.

``` sql
SELECT * FROM rotina
ORDER BY id ASC;
```

-   `ASC` --- ordem crescente.
-   `DESC` --- ordem decrescente.

Também é possível ordenar pelo texto:

``` sql
SELECT * FROM rotina
ORDER BY titulo ASC;
```

## 🔢 6. Limitando resultados --- `LIMIT`

A cláusula `LIMIT` restringe a quantidade de registros retornados.

``` sql
SELECT * FROM rotina
ORDER BY id DESC
LIMIT 1;
```

Essa consulta retorna no máximo um registro após a ordenação.

## 🔎 7. Pesquisando textos --- `LIKE`

O operador `LIKE` pesquisa padrões dentro de textos.

``` sql
SELECT * FROM rotina
WHERE titulo LIKE '%SQL%';
```

O caractere `%` representa zero ou mais caracteres.

  Padrão      Significado
  ----------- -------------------
  `'SQL%'`    Começa com `SQL`
  `'%SQL'`    Termina com `SQL`
  `'%SQL%'`   Contém `SQL`

No PostgreSQL, `LIKE` diferencia maiúsculas de minúsculas. O `ILIKE`
realiza a pesquisa sem essa diferenciação.

``` sql
SELECT * FROM rotina
WHERE titulo ILIKE '%sql%';
```

## 🧮 8. Contando registros --- `COUNT`

A função `COUNT` retorna a quantidade de registros que correspondem à
consulta.

``` sql
SELECT COUNT(*) FROM rotina;
```

Contando apenas tarefas pendentes:

``` sql
SELECT COUNT(*) FROM rotina
WHERE concluida = FALSE;
```

O `COUNT(*)` conta as linhas; ele não retorna os registros completos.

## ✏️ 9. Atualizando dados --- `UPDATE`

O comando `UPDATE` modifica registros existentes.

``` sql
UPDATE rotina
SET concluida = TRUE
WHERE id = 1;
```

A cláusula `WHERE` identifica qual registro deve ser atualizado.

Sem `WHERE`, todos os registros da tabela seriam atualizados.

## 🗑️ 10. Excluindo dados --- `DELETE`

O comando `DELETE` remove registros de uma tabela.

``` sql
DELETE FROM rotina
WHERE id = 1;
```

A estrutura da tabela permanece após a exclusão de um registro.

**Importante:** Sempre confira a condição `WHERE` antes de executar um
`UPDATE` ou `DELETE`.

## 💡 Princípios importantes de SQL

-   Os comandos SQL são finalizados com ponto e vírgula (`;`).
-   Valores de texto são escritos entre aspas simples.
-   `WHERE` filtra os registros antes de `ORDER BY` ordená-los.
-   `ORDER BY` deve aparecer antes de `LIMIT`.
-   `DELETE` remove registros; `DROP TABLE` remove a própria tabela.
-   Os valores de chave primária geralmente devem permanecer estáveis
    após a criação.
-   IDs automáticos devem ser gerados pelo banco, em vez de serem
    alterados manualmente.

## 🔗 11. SQL relacional --- categorias e rotinas

O estudo evoluiu de uma estrutura com uma única tabela para um modelo
relacional simples.

### Criando a tabela `categorias`

``` sql
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);
```

A tabela `categorias` armazena os nomes dos grupos, enquanto `rotina`
armazena as tarefas individuais.

### Adicionando um relacionamento com chave estrangeira

``` sql
ALTER TABLE rotina
ADD COLUMN categoria_id INTEGER;

ALTER TABLE rotina
ADD CONSTRAINT fk_rotina_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(id);
```

`categoria_id` guarda o ID da categoria associada à rotina. A chave
estrangeira faz o PostgreSQL garantir que a categoria referenciada
exista.

### Juntando tabelas relacionadas --- `JOIN`

``` sql
SELECT
    rotina.titulo,
    categorias.nome
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id;
```

O `JOIN` combina informações de tabelas relacionadas em uma consulta. A
condição `ON` define como as linhas serão relacionadas.

### Agrupando registros --- `GROUP BY`

``` sql
SELECT
    categorias.nome,
    COUNT(rotina.id) AS total_rotinas
FROM rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id
GROUP BY categorias.nome;
```

O `GROUP BY` agrupa as rotinas por categoria, enquanto `COUNT` calcula
quantas rotinas existem em cada grupo.

```{=html}
</details>
```

------------------------------------------------------------------------

## 🗺️ Roadmap

`<a id="-roadmap">`{=html}`</a>`{=html}

### SQL Fundamentals / Fundamentos de SQL

-   [x] Understand relational databases / Entender bancos de dados
    relacionais
-   [x] Create tables and define constraints / Criar tabelas e definir
    restrições
-   [x] Insert and retrieve records / Inserir e consultar registros
-   [x] Update and delete records / Atualizar e excluir registros
-   [x] Filter data with `WHERE`, `AND`, and `OR` / Filtrar dados com
    `WHERE`, `AND` e `OR`
-   [x] Sort query results / Ordenar resultados
-   [x] Limit query results / Limitar resultados
-   [x] Search text with `LIKE` / Pesquisar textos com `LIKE`
-   [x] Count records with `COUNT` / Contar registros com `COUNT`
-   [x] Create related tables and foreign keys / Criar tabelas
    relacionadas e chaves estrangeiras
-   [x] Retrieve related data with `JOIN` / Consultar dados relacionados
    com `JOIN`
-   [x] Group records with `GROUP BY` / Agrupar registros com `GROUP BY`

🏁 **Project status: Completed.** SQL fundamentals and the planned
relational SQL topics have been studied and practiced.

🏁 **Status do projeto: Concluído.** Os fundamentos e os tópicos
relacionais planejados de SQL foram estudados e praticados.

------------------------------------------------------------------------

## 📂 Project Structure

`<a id="-project-structure">`{=html}`</a>`{=html}

``` text
SQL/
├── README.md
├── rotina_fase2.sql
├── categorias_fase2.sql
└── CREATE DATA BASE_fase2.sql
```

The scripts are organized by purpose:

-   `CREATE DATA BASE_fase2.sql` --- creates the Phase 2 database.
-   `rotina_fase2.sql` --- contains the routine table and the commands
    practiced with it.
-   `categorias_fase2.sql` --- contains categories, the relationship
    with routines, and relational queries such as `JOIN` and `GROUP BY`.

Execute the database creation script first, then the routine script, and
finally the categories/relationship script. The latter depends on the
`rotina` table being present.

Os scripts estão organizados por finalidade:

-   `CREATE DATA BASE_fase2.sql` --- cria o banco de dados da Fase 2.
-   `rotina_fase2.sql` --- contém a tabela de rotinas e os comandos
    praticados com ela.
-   `categorias_fase2.sql` --- contém categorias, o relacionamento com
    rotinas e consultas relacionais como `JOIN` e `GROUP BY`.

## Execute primeiro o script de criação do banco, depois o script de rotinas e, por último, o script de categorias/relacionamento. O último depende da existência da tabela `rotina`.

## 🧠 Philosophy

> Learn the structure. Understand the query. Respect the data.

> Aprenda a estrutura. Entenda a consulta. Respeite os dados.

::: {align="center"}
Made with ☕, curiosity, and consistency.

Feito com ☕, curiosidade e consistência.
:::
