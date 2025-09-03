
---

### 📁 — **Uso do `DISTINCT` em SQL com Oracle**

#### 📌 Objetivo

Neste material vamos aprender a usar o **`DISTINCT`** para **eliminar valores duplicados** nos resultados de uma consulta SQL. Isso é muito útil quando queremos obter apenas os valores **únicos** de uma ou mais colunas.

---

## ✅ O que faz o `DISTINCT`?

> O `DISTINCT` remove valores duplicados no resultado de uma consulta.

Ele analisa as colunas selecionadas e **retorna apenas linhas com combinações únicas** desses valores.

---

### 🔍 1. Exemplo sem `DISTINCT`

```sql
SELECT 
    EMBALAGEM
FROM TABELA_DE_PRODUTOS;
```

> Retorna **todas as embalagens** dos produtos, inclusive com **valores repetidos**.

---

### ✅ 2. Exemplo com `DISTINCT`

```sql
SELECT DISTINCT
    EMBALAGEM
FROM TABELA_DE_PRODUTOS;
```

> Retorna **somente os tipos de embalagem únicos**.

Exemplo de saída:

| EMBALAGEM |
| --------- |
| PET       |
| Garrafa   |
| Lata      |

---

### 🧠 3. Usando `DISTINCT` com mais de uma coluna

```sql
SELECT DISTINCT
    CIDADE,
    ESTADO
FROM TABELA_DE_CLIENTES;
```

> Retorna **todas as combinações únicas de cidade e estado** onde há clientes.
> Isso evita mostrar cidades repetidas no mesmo estado.

---

### 🍎 4. Filtrando com `WHERE` e usando `DISTINCT`

```sql
SELECT DISTINCT
    EMBALAGEM
FROM TABELA_DE_PRODUTOS 
WHERE SABOR = 'Maca';
```

> Retorna os tipos de **embalagens únicas** disponíveis para o sabor **"Maca"**.

---

### 🍹 5. Combinando sabor e embalagem

```sql
SELECT DISTINCT
    SABOR,
    EMBALAGEM
FROM TABELA_DE_PRODUTOS;
```

> Retorna todas as **combinações únicas de sabor e embalagem**.
> Se houver o mesmo sabor em duas embalagens diferentes, ele aparecerá nas duas linhas.

---

## 🧠 Resumo Rápido

| Comando                      | Explicação                                         |
| ---------------------------- | -------------------------------------------------- |
| `SELECT DISTINCT coluna`     | Retorna valores únicos da coluna                   |
| `SELECT DISTINCT col1, col2` | Retorna combinações únicas de col1 e col2          |
| `DISTINCT` + `WHERE`         | Pode filtrar os dados antes de eliminar duplicados |

---

## ⚠️ Dica importante

* O `DISTINCT` **considera todas as colunas** listadas.
* Se você fizer `SELECT DISTINCT *`, só elimina se **todas as colunas forem idênticas** entre linhas.

---

## 🧪 Teste você mesmo

* Quais são os sabores únicos de produtos no seu banco?

```sql
SELECT DISTINCT SABOR FROM TABELA_DE_PRODUTOS;
```

* Quais sabores têm mais de uma embalagem?

```sql
SELECT SABOR, COUNT(DISTINCT EMBALAGEM)
FROM TABELA_DE_PRODUTOS
GROUP BY SABOR
HAVING COUNT(DISTINCT EMBALAGEM) > 1;
```

---

