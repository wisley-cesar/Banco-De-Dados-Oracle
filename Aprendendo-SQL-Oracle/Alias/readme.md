
---

### 📁 **Uso de Aliases (Apelidos) em SQL com Oracle**

#### 📌 Objetivo

Nesta pasta, exploramos como utilizar **aliases** (ou **apelidos**) tanto para **colunas** quanto para **tabelas** em consultas SQL utilizando o SGBD **Oracle**. Aliases são extremamente úteis para tornar os nomes mais legíveis, amigáveis e organizados em seus resultados.

---

## ✅ Conceitos Abordados

### 1. Selecionando todos os campos de uma tabela

```sql
SELECT 
    *
FROM TABELA_DE_CLIENTES;
```

> **💡 Pense da seguinte forma:** esse comando retorna **todos os dados** da tabela `TABELA_DE_CLIENTES`, incluindo todas as colunas e todas as linhas cadastradas.
> Use com cuidado em tabelas muito grandes para evitar sobrecarga desnecessária.

---

### 2. Selecionando colunas específicas e renomeando com `AS`

```sql
SELECT
    cpf,
    nome AS "NOME DE CLIENTE",
    bairro,
    cidade,
    estado,
    cep
FROM TABELA_DE_CLIENTES;
```

> **🔍 O que está acontecendo aqui?**
> Estamos selecionando **apenas algumas colunas** da tabela e renomeando a coluna `nome` para `NOME DE CLIENTE` no resultado exibido.
>
> **📘 Dica:** Em Oracle, para exibir um alias com espaços, use aspas duplas.

---

### 3. Usando alias para a tabela inteira

```sql
SELECT
    cpf,
    nome AS "NOME DE CLIENTE",
    bairro,
    TDC.cidade,
    estado,
    cep
FROM TABELA_DE_CLIENTES TDC;
```

> **🧠 Pense assim:** estamos atribuindo o **apelido `TDC`** à tabela `TABELA_DE_CLIENTES`. Assim, podemos chamar a tabela de forma mais curta no restante da consulta, como `TDC.cidade`.

---

### 4. Selecionando todos os campos usando alias de tabela

```sql
SELECT
    TDC.*
FROM TABELA_DE_CLIENTES TDC;
```

> **🔎 Detalhe importante:**
> O `TDC.*` indica que você quer **todas as colunas** da tabela que foi apelidada de `TDC`. Funciona exatamente como `SELECT *`, mas já indicando de qual tabela (útil em joins).

---

## 🧠 Resumo Rápido

| Tipo de Alias   | Sintaxe                 | Exemplo                   |
| --------------- | ----------------------- | ------------------------- |
| Alias de Coluna | `coluna AS "Novo Nome"` | `nome AS "Nome Completo"` |
| Alias de Tabela | `nome_tabela alias`     | `TABELA_DE_CLIENTES TDC`  |
| Uso com Prefixo | `alias.coluna`          | `TDC.cidade`              |
| Todos os campos | `alias.*`               | `TDC.*`                   |

---

## 🧪 Teste você mesmo

Tente rodar os exemplos em um ambiente Oracle (como Oracle Live SQL) e experimente:

* Alterar os aliases.
* Esconder colunas desnecessárias.
* Deixar os nomes mais legíveis para relatórios.

---
