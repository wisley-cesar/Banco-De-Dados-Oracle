
````markdown
# 📝 Funções de String em SQL

Este guia apresenta as principais funções de manipulação de **strings em SQL** com exemplos práticos.  
Essas funções são muito usadas para **formatar textos, concatenar colunas, extrair partes de uma string, remover espaços, substituir trechos e muito mais**.

---

## 🔡 1. Alterando maiúsculas e minúsculas

### `LOWER()`
Converte todo o texto para **minúsculas**.  
```sql
SELECT nome, LOWER(nome) AS nome_minusculo
FROM tabela_de_clientes;
````

### `UPPER()`

Converte todo o texto para **maiúsculas**.

```sql
SELECT nome, UPPER(nome) AS nome_maiusculo
FROM tabela_de_clientes;
```

### `INITCAP()`

Deixa a **primeira letra de cada palavra maiúscula**.

```sql
SELECT nome_do_produto, INITCAP(nome_do_produto) AS nome_formatado
FROM tabela_de_produtos;
```

---

## 🔗 2. Concatenando strings

### `CONCAT()`

Une **duas strings** (apenas 2 por vez).

```sql
SELECT CONCAT(CONCAT(endereco_1, ' - '), bairro) AS endereco_completo
FROM tabela_de_clientes;
```

⚠️ Importante: use **aspas simples `'`**, aspas duplas não funcionam.

---

### Operador `||`

Permite concatenar **várias strings** de forma mais prática:

```sql
SELECT endereco_1 || ' - ' || bairro || ' - ' || cidade AS endereco_completo
FROM tabela_de_clientes;
```

---

## ➡️ 3. Preenchimento de strings

### `LPAD()`

Adiciona caracteres à **esquerda** até atingir o tamanho desejado.

```sql
SELECT LPAD(nome_do_produto, 70, '*') AS produto_formatado
FROM tabela_de_produtos;
```

### `RPAD()`

Adiciona caracteres à **direita**.

```sql
SELECT RPAD(nome_do_produto, 70, '*') AS produto_formatado
FROM tabela_de_produtos;
```

---

## ✂️ 4. Extraindo e localizando substrings

### `SUBSTR()`

Extrai parte de uma string.

```sql
-- Exemplo: SUBSTR('Banana', 2, 3) → 'ana'
SELECT SUBSTR(nome_do_produto, 3, 5) AS nome_substr
FROM tabela_de_produtos;
```

### `INSTR()`

Informa a posição de uma substring.

```sql
-- Exemplo: INSTR('Abacaxi', 'ca') → 3
SELECT INSTR(nome_do_produto, 'Campo') AS posicao
FROM tabela_de_produtos;
```

Também pode ser usado para **filtrar**:

```sql
SELECT nome
FROM tabela_de_clientes
WHERE INSTR(nome, 'Mattos') <> 0;
```

---

## 🧹 5. Removendo espaços

### `LTRIM()`

Remove espaços (ou caracteres) à **esquerda**.

```sql
SELECT LTRIM('   SQL ') AS resultado;  -- "SQL "
```

### `RTRIM()`

Remove espaços (ou caracteres) à **direita**.

```sql
SELECT RTRIM('SQL   ') AS resultado;   -- "SQL"
```

### `TRIM()`

Remove espaços (ou caracteres) dos **dois lados**.

```sql
SELECT TRIM('   SQL   ') AS resultado; -- "SQL"
```

---

## 🔄 6. Substituindo textos

### `REPLACE()`

Substitui uma substring por outra.

```sql
-- Exemplo: REPLACE('Banana', 'na', 'xo') → 'Baxoxa'
SELECT REPLACE(nome_do_produto, 'Litro', 'L') AS nome_replace
FROM tabela_de_produtos;
```

👉 Se houver casos como `"Litro"` e `"Litros"`, podemos aplicar duas vezes:

```sql
SELECT REPLACE(REPLACE(nome_do_produto, 'Litro', 'L'), 'Ls', 'L')
FROM tabela_de_produtos;
```

---

## ✅ Resumo Rápido

| Função    | O que faz                    |    |                      |
| --------- | ---------------------------- | -- | -------------------- |
| `LOWER`   | Converte para minúsculas     |    |                      |
| `UPPER`   | Converte para maiúsculas     |    |                      |
| `INITCAP` | Primeira letra maiúscula     |    |                      |
| `CONCAT`  | Junta 2 strings              |    |                      |
| \`        |                              | \` | Junta várias strings |
| `LPAD`    | Preenche à esquerda          |    |                      |
| `RPAD`    | Preenche à direita           |    |                      |
| `SUBSTR`  | Extrai parte de uma string   |    |                      |
| `INSTR`   | Retorna posição de substring |    |                      |
| `LTRIM`   | Remove à esquerda            |    |                      |
| `RTRIM`   | Remove à direita             |    |                      |
| `TRIM`    | Remove dos dois lados        |    |                      |
| `REPLACE` | Substitui trecho de texto    |    |                      |

---

📌 **Dica Final:**

* Use funções de string sempre que precisar **formatar dados para relatórios, padronizar entradas ou extrair partes específicas de textos**.
* Em bancos como Oracle, MySQL e PostgreSQL, a maioria dessas funções existe, mas pode haver pequenas diferenças de sintaxe.

```

