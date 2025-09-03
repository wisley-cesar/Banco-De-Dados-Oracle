
---

### — **Uso de `LIKE` e `COUNT` em SQL com Oracle**

#### 📌 Objetivo

Aqui vamos aprender como realizar **buscas flexíveis com o operador `LIKE`**, além de **contar registros** que satisfazem uma determinada condição usando `COUNT`. Esses recursos são essenciais para consultas textuais e análises simples.

---

## ✅ Conceitos Abordados

---

### 🔎 1. Buscando produtos que terminam com "Limão"

```sql
SELECT
    *
FROM TABELA_DE_PRODUTOS 
WHERE SABOR LIKE '%Limao';
```

> **💡 Pense da seguinte forma:** o operador `LIKE` permite buscar padrões dentro de textos.
> O caractere `%` representa **qualquer sequência de caracteres**.

* `%Limao` → Qualquer coisa antes, **terminando com "Limao"**
* Ex: `"Abacaxi/Limao"`, `"Uva com Limao"`, `"Suco Limao"` não entraria, mas `"Vitamina de Limao"` sim.

---

### 🧪 Exemplo prático

Imagine que novos sabores sejam adicionados ao banco:

| Produto            | Sabor         |
| ------------------ | ------------- |
| Suco Tropical      | Manga         |
| Delícia Gelada     | Abacaxi/Limao |
| Bebida Refrescante | Limão         |
| Sabor da Serra     | Laranja/Limão |

> Todos os sabores **que terminam com "Limao"** (como `"Abacaxi/Limao"`) serão retornados.
> Mas **"Limao/Laranja"** **não** será retornado pois **não termina** com "Limao".

---

### 📌 2. Buscando nomes com "Silva" (em qualquer parte do nome)

```sql
SELECT 
  COUNT(*) AS Total_Silvas
FROM 
  TABELA_DE_CLIENTES
WHERE 
  NOME LIKE '%Silva%';
```

> **🔍 Explicação:**

* `%Silva%` → Qualquer texto que **contenha "Silva"** em **qualquer posição**.
* `COUNT(*)` → Conta **quantas linhas** satisfazem essa condição.
* `AS Total_Silvas` → Renomeia a coluna do resultado como `Total_Silvas`.

---

### 🧠 Exemplo prático

| Nome               |
| ------------------ |
| João da Silva      |
| Ana Beatriz        |
| Pedro Silva Junior |
| Carlos Silvano     |
| Maria Silva        |

* Resultados retornados: `João da Silva`, `Pedro Silva Junior`, `Maria Silva`.
* `Carlos Silvano` **não entra** (pois "Silvano" não é o mesmo que "Silva").

---

## 🧠 Resumo Rápido

| Comando          | Significado                                                  |
| ---------------- | ------------------------------------------------------------ |
| `LIKE 'abc%'`    | Começa com "abc"                                             |
| `LIKE '%abc'`    | Termina com "abc"                                            |
| `LIKE '%abc%'`   | Contém "abc"                                                 |
| `COUNT(*)`       | Conta o número total de registros que atendem a uma condição |
| `AS nome_coluna` | Dá um nome mais amigável à coluna do resultado               |

---

## 💡 Dica Extra

O Oracle **diferencia maiúsculas e minúsculas** em buscas com `LIKE`, a menos que o banco esteja configurado para não diferenciar.

> Se quiser ignorar o caso (caixa alta/baixa), use:

```sql
WHERE UPPER(NOME) LIKE '%SILVA%'
```

---

