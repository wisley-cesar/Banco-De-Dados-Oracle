

---

### 📁 README.md — **Expressões Lógicas no Oracle SQL**

#### 📌 Objetivo

Este documento explica como utilizar **expressões lógicas** em SQL para **filtrar registros com base em múltiplas condições** usando `AND`, `OR`, `NOT`, `IN` e `BETWEEN`.

---

## 🧠 Operadores Lógicos em SQL

| Operador  | Significado                                     |
| --------- | ----------------------------------------------- |
| `AND`     | Todas as condições devem ser verdadeiras        |
| `OR`      | Pelo menos uma condição deve ser verdadeira     |
| `NOT`     | Inverte o resultado da condição                 |
| `IN`      | Verifica se o valor está dentro de uma lista    |
| `BETWEEN` | Verifica se o valor está dentro de um intervalo |

---

## 🧪 Exemplos práticos

---

### ✅ `AND` e `OR`

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' OR TAMANHO LIKE '%470%';
```

> Retorna produtos de sabor **'Manga'** OU com tamanho contendo **'470'**.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' AND TAMANHO LIKE '%470%';
```

> Retorna produtos que são de sabor **'Manga'** **E** possuem tamanho contendo **'470'**.

---

### 🚫 Usando `NOT`

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE NOT(SABOR = 'Manga' OR TAMANHO LIKE '%470%');
```

> Retorna produtos que **não são de sabor 'Manga'** **nem** têm tamanho com **'470'**.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE NOT(SABOR = 'Manga' AND TAMANHO LIKE '%470%');
```

> Retorna produtos que **não** atendem simultaneamente às duas condições.

---

### 🧾 Uso de `IN` para simplificar múltiplas condições

#### Forma longa com `OR`:

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' OR SABOR = 'Melancia' OR SABOR = 'Laranja';
```

#### Forma curta com `IN`:

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR IN ('Manga', 'Melancia', 'Laranja');
```

> Ambas retornam os mesmos resultados, mas o `IN` deixa a consulta mais limpa.

---

### 🔗 Combinando `IN` com `AND`

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR IN ('Manga', 'Melancia', 'Laranja') 
  AND TAMANHO = '1 Litro';
```

> Retorna produtos de sabores específicos com **tamanho de 1 Litro**.

---

### 🏙️ Usando `IN` com cidades

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') 
  AND IDADE >= 20;
```

> Retorna clientes dessas cidades com idade igual ou superior a 20.

---

### 📉 Usando `BETWEEN` para filtrar intervalos

#### Forma com `AND`:

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') 
  AND (IDADE >= 20 AND IDADE <= 25);
```

#### Forma equivalente com `BETWEEN`:

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') 
  AND IDADE BETWEEN 20 AND 25;
```

> `BETWEEN` é mais legível e recomendado quando se trabalha com intervalos.

---

## ✅ Dicas de boas práticas

* Use parênteses para **controlar a ordem das condições** e evitar ambiguidade.
* Sempre pense: “quero que essa condição aconteça **junto** ou **separado** da outra?”
* Combine `IN`, `BETWEEN`, `AND`, `OR` e `NOT` para escrever filtros mais poderosos e precisos.

---


