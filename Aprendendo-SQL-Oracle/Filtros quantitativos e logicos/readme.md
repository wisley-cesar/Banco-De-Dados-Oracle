
---

### 📁 README.md — **Filtros Quantitativos e Lógicos com `WHERE` no Oracle SQL**

#### 📌 Objetivo

Aprenda a utilizar operadores de comparação para filtrar dados em consultas SQL, aplicando condições quantitativas e lógicas, incluindo o uso da função `TO_DATE` para tratar datas corretamente.

---

## ✅ Operadores de comparação no `WHERE`

| Operador  | Significado                    |
| --------- | ------------------------------ |
| `>`       | Maior que                      |
| `<`       | Menor que                      |
| `>=`      | Maior ou igual a               |
| `<=`      | Menor ou igual a               |
| `=`       | Igual a                        |
| `<>`      | Diferente de                   |
| `BETWEEN` | Entre dois valores (inclusive) |

---

## 🧪 Exemplos práticos

### 1. Filtrando por idade maior que 18

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE > 18;
```

---

### 2. Idade igual a 18

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE = 18;
```

---

### 3. Idade menor que 18

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE < 18;
```

---

### 4. Idade maior ou igual a 18

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE >= 18;
```

---

### 5. Idade diferente de 18

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE <> 18;
```

---

### 6. Idade entre 18 e 25 (inclusive)

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE BETWEEN 18 AND 25;
```

---

## 📅 Trabalhando com datas

### 7. Filtrando data de nascimento maior ou igual a '24/01/1990'

Forma incorreta (pode gerar erros):

```sql
SELECT * 
FROM TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= '24/01/90';
```

Forma correta, usando `TO_DATE` para converter a string para data:

```sql
SELECT * 
FROM TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= TO_DATE('24/01/1990', 'DD/MM/YYYY');
```

---

### 8. Usando formato americano na função `TO_DATE`

```sql
SELECT * 
FROM TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= TO_DATE('01/24/1990', 'MM/DD/YYYY');
```

> O Oracle permite converter a string usando o formato desejado, mesmo que o banco esteja armazenando no formato padrão `DD/MM/YYYY`.

---

### 9. Filtrando intervalo de datas com `BETWEEN`

```sql
SELECT * 
FROM TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO BETWEEN TO_DATE('01/24/1990', 'MM/DD/YYYY') AND TO_DATE('01/24/2000', 'MM/DD/YYYY');
```

---

## 🔤 Comparação alfabética

```sql
SELECT * 
FROM TABELA_DE_CLIENTES
WHERE BAIRRO >= 'Lapa';
```

> Retorna todos os registros cujo bairro seja **lexicograficamente maior ou igual** a "Lapa".

---

## 🧠 Resumo Rápido

| Operador / Função              | Uso                                                                          |
| ------------------------------ | ---------------------------------------------------------------------------- |
| `>` `<` `>=` `<=` `=` `<>`     | Comparação de valores numéricos e strings (ordem lexicográfica para strings) |
| `BETWEEN x AND y`              | Valores dentro do intervalo \[x, y]                                          |
| `TO_DATE('string', 'formato')` | Converte texto para data conforme o formato especificado                     |

---

## 💡 Dicas importantes

* Sempre use `TO_DATE` ao comparar datas para evitar erros de formato.
* Strings são comparadas em ordem alfabética (lexicográfica).
* `BETWEEN` inclui os valores limites do intervalo.

---
