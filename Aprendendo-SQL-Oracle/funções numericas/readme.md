
---

# 📘 Funções Matemáticas e de Arredondamento no SQL

Este script apresenta exemplos práticos de como calcular idades e como utilizar diferentes funções matemáticas e de arredondamento no **Oracle SQL**.

---

## 📌 1. Cálculo da Idade dos Clientes

```sql
-- Calcula a idade em dias (diferença entre a data atual e a data de nascimento)
SELECT 
    nome,
    (sysdate - data_de_nascimento) AS idade
FROM tabela_de_clientes;

-- Calcula a idade em anos inteiros, arredondando para baixo
SELECT 
    nome,
    FLOOR((sysdate - data_de_nascimento)) AS idade
FROM tabela_de_clientes;
```

* `SYSDATE`: retorna a data atual do sistema.
* `(sysdate - data_de_nascimento)`: retorna a diferença em **dias**.
* `FLOOR`: arredonda para baixo (idade inteira).

---

## 📌 2. Testes de Arredondamento

Esses exemplos utilizam a tabela especial `DUAL`, presente no Oracle, usada apenas para executar expressões.

### 🔹 ROUND (arredonda para o inteiro mais próximo)

```sql
SELECT ROUND(3.4) FROM DUAL; -- 3
SELECT ROUND(3.6) FROM DUAL; -- 4
SELECT ROUND(3.5) FROM DUAL; -- 4
```

### 🔹 TRUNC (corta a parte decimal, sempre para baixo)

```sql
SELECT TRUNC(3.4) FROM DUAL; -- 3
SELECT TRUNC(3.6) FROM DUAL; -- 3
SELECT TRUNC(3.5) FROM DUAL; -- 3
```

### 🔹 CEIL (sempre arredonda para cima)

```sql
SELECT CEIL(3.4) FROM DUAL; -- 4
SELECT CEIL(3.6) FROM DUAL; -- 4
SELECT CEIL(3.5) FROM DUAL; -- 4
```

### 🔹 FLOOR (sempre arredonda para baixo)

```sql
SELECT FLOOR(3.4) FROM DUAL; -- 3
SELECT FLOOR(3.6) FROM DUAL; -- 3
SELECT FLOOR(3.5) FROM DUAL; -- 3
```

---

## 📌 3. Outras Funções Matemáticas

### 🔹 Potência (`POWER`)

```sql
SELECT POWER(10, 4) FROM DUAL; -- 10000
```

### 🔹 Exponencial (`EXP`)

```sql
SELECT EXP(4) FROM DUAL; -- ≈ 54.59
```

### 🔹 Raiz quadrada (`SQRT`)

```sql
SELECT SQRT(144) FROM DUAL; -- 12
```

### 🔹 Valor absoluto (`ABS`)

```sql
SELECT ABS(19) FROM DUAL;   -- 19
SELECT ABS(-19) FROM DUAL;  -- 19
```

### 🔹 Resto da divisão (`MOD`)

```sql
SELECT MOD(10, 3) FROM DUAL; -- 1
```

---

## ✅ Resumo

* **Cálculo de Idade:** `SYSDATE`, `FLOOR`
* **Arredondamento:** `ROUND`, `TRUNC`, `CEIL`, `FLOOR`
* **Funções matemáticas úteis:** `POWER`, `EXP`, `SQRT`, `ABS`, `MOD`

Essas funções são fundamentais para manipulação de números, datas e cálculos em **SQL Oracle**.

---

