-- ====================================================================
-- ATIVIDADE DE BANCO DE DADOS - AVALIAÇÃO CONTÍNUA
-- Objetivo: Criar schema e tabelas com restrições de integridade referencial

-- ====================================================================
-- QUESTÃO 01: Criar SCHEMA avaliacaocontinua
-- ====================================================================
CREATE SCHEMA avaliacaocontinua;

-- ====================================================================
-- QUESTÃO 02: Criar tabela company
-- ====================================================================
-- Atributos: company_name (chave primária, NOT NULL), city
CREATE TABLE avaliacaocontinua.company (
    company_name NVARCHAR(255) NOT NULL PRIMARY KEY,
    city NVARCHAR(255)
);

-- ====================================================================
-- QUESTÃO 03: Criar tabela employee
-- ====================================================================
-- Atributos: person_name (chave primária, NOT NULL), street, city
CREATE TABLE avaliacaocontinua.employee (
    person_name NVARCHAR(255) NOT NULL PRIMARY KEY,
    street NVARCHAR(255),
    city NVARCHAR(255)
);

-- ====================================================================
-- QUESTÃO 04: Criar tabela manages
-- ====================================================================
-- Atributos: person_name (chave primária, NOT NULL), manager_name
CREATE TABLE avaliacaocontinua.manages (
    person_name NVARCHAR(255) NOT NULL PRIMARY KEY,
    manager_name NVARCHAR(255)
);

-- ====================================================================
-- QUESTÃO 05: Criar tabela works
-- ====================================================================
-- Atributos: person_name (chave primária, NOT NULL), company_name (NOT NULL), salary
CREATE TABLE avaliacaocontinua.works (
    person_name NVARCHAR(255) NOT NULL PRIMARY KEY,
    company_name NVARCHAR(255) NOT NULL,
    salary DECIMAL(10, 2)
);

-- ====================================================================
-- QUESTÃO 06: Criar integridade referencial entre works e employee
-- ====================================================================
-- person_name da tabela works deve existir em employee
-- Ações em cascata: UPDATE CASCADE, DELETE CASCADE
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT fk_works_employee
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

-- ====================================================================
-- QUESTÃO 07: Criar integridade referencial entre works e company
-- ====================================================================
-- company_name da tabela works deve existir em company
-- Ações em cascata: UPDATE CASCADE, DELETE CASCADE
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT fk_works_company
FOREIGN KEY (company_name) REFERENCES avaliacaocontinua.company(company_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

-- ====================================================================
-- QUESTÃO 08: Criar integridade referencial entre manages e employee
-- ====================================================================
-- person_name da tabela manages deve existir em employee
-- Ações em cascata: UPDATE CASCADE, DELETE CASCADE
ALTER TABLE avaliacaocontinua.manages
ADD CONSTRAINT fk_manages_employee
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

-- ====================================================================
-- RESUMO DA ESTRUTURA CRIADA
-- ====================================================================
-- SCHEMA: avaliacaocontinua
--
-- TABELAS:
-- 1. company
--    - company_name (PK, NOT NULL)
--    - city
--
-- 2. employee
--    - person_name (PK, NOT NULL)
--    - street
--    - city
--
-- 3. manages
--    - person_name (PK, NOT NULL)
--    - manager_name
--    - FK: person_name -> employee(person_name) [CASCADE]
--
-- 4. works
--    - person_name (PK, NOT NULL)
--    - company_name (NOT NULL)
--    - salary
--    - FK: person_name -> employee(person_name) [CASCADE]
--    - FK: company_name -> company(company_name) [CASCADE]
