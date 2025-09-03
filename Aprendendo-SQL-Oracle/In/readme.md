# 📄 Consultas SQL com `DISTINCT` e `IN`

Este script contém três consultas SQL exemplificando o uso de:

- **`DISTINCT`** → para obter valores únicos (sem repetições).
- **`IN`** → para filtrar registros que correspondem a uma lista de valores ou resultados de uma subconsulta.

## 📌 Estrutura do Script

### 1️⃣ Selecionar bairros distintos da tabela de vendedores
```sql
SELECT DISTINCT bairro 
FROM tabela_de_vendedores;
````

**Objetivo:**
Retorna apenas os **bairros únicos** encontrados na tabela `tabela_de_vendedores`, eliminando repetições.

**Exemplo de resultado:**

| bairro      |
| ----------- |
| Tijuca      |
| Copacabana  |
| Jardins     |
| Santo Amaro |

---

### 2️⃣ Selecionar clientes que moram em bairros específicos (lista manual)

```sql
SELECT * 
FROM tabela_de_clientes 
WHERE bairro IN (
    'Tijuca',
    'Jardins',
    'Copacabana',
    'Santo Amaro'
);
```

**Objetivo:**
Lista **todos os clientes** cujo bairro esteja entre os informados manualmente na cláusula `IN`.

**Detalhes:**

* A cláusula `IN` funciona como um filtro múltiplo.
* O comando acima retorna todos os registros onde o `bairro` é igual a **qualquer um** dos valores listados.

---

### 3️⃣ Selecionar clientes que moram em bairros onde existem vendedores (subconsulta)

```sql
SELECT * 
FROM tabela_de_clientes 
WHERE bairro IN (
    SELECT bairro 
    FROM tabela_de_vendedores
);
```

**Objetivo:**
Seleciona todos os clientes que moram em **qualquer bairro** listado na tabela de vendedores.

**Como funciona:**

* A subconsulta `SELECT bairro FROM tabela_de_vendedores` gera uma lista de bairros onde há vendedores.
* A cláusula `IN` compara o bairro de cada cliente com essa lista, retornando apenas os que coincidem.

---

## 🔍 Resumo das Diferenças

| Consulta | Uso Principal                              | Fonte de Filtro        |
| -------- | ------------------------------------------ | ---------------------- |
| **1**    | Obter bairros únicos                       | Apenas vendedores      |
| **2**    | Filtrar clientes por bairros pré-definidos | Lista manual no código |
| **3**    | Filtrar clientes por bairros de vendedores | Subconsulta dinâmica   |

---

## 💡 Observações

* `DISTINCT` remove valores duplicados no resultado.
* `IN` pode receber:

  * Uma **lista de valores** (consulta 2).
  * O **resultado de outra consulta** (consulta 3).
* Em bancos de dados grandes, prefira subconsultas com índices para melhor desempenho.

```


