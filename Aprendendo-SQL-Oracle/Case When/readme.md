
---

# 📘 Entendendo o `CASE WHEN` no SQL

## 🧠 O que é `CASE WHEN`?

O `CASE WHEN` no SQL funciona como uma estrutura condicional — **exatamente como um `if / else` em linguagens de programação tradicionais como Java, Dart, Python ou JavaScript**.

> 🗣️ **Pense assim:**
> "`CASE WHEN` é o jeito do SQL dizer:
> **'Se isso for verdade, faça isso. Se não, veja outra condição. Se nada for verdade, faça aquilo.'"**

---

## ✅ Exemplo 1: Classificar produtos pelo preço

```sql
SELECT 
    nome_do_produto,         
    preco_de_lista,          
    CASE 
        WHEN preco_de_lista >= 12 THEN 'PRODUTO CARO'
        WHEN preco_de_lista >= 7 AND preco_de_lista < 12 THEN 'PRODUTO EM CONTA'
        ELSE 'PRECO BARATO'
    END AS CLASIFICACAO
FROM tabela_de_produtos
ORDER BY CLASIFICACAO;
```

### 🧾 Explicação passo a passo:

* Para cada produto, o SQL verifica o valor da coluna `preco_de_lista`.
* Se for **maior ou igual a 12**, o produto é classificado como `"PRODUTO CARO"`.
* Se estiver **entre 7 e 12**, ele será `"PRODUTO EM CONTA"`.
* Caso não atenda nenhuma das condições acima (ou seja, for **menor que 7**), será `"PRECO BARATO"`.

### 🔁 Equivalente em programação comum:

```dart
if (preco >= 12) {
    return "PRODUTO CARO";
} else if (preco >= 7 && preco < 12) {
    return "PRODUTO EM CONTA";
} else {
    return "PRECO BARATO";
}
```

---

## ✅ Exemplo 2: Classificar clientes pelo limite de crédito

```sql
SELECT 
    NOME,                  
    CIDADE,                
    IDADE,                 
    LIMITE_DE_CREDITO,     
    CASE 
        WHEN LIMITE_DE_CREDITO >= 150000 THEN 'LIMITE ALTO'
        WHEN LIMITE_DE_CREDITO >= 110000 THEN 'LIMITE BOM'
        ELSE 'LIMITE BAIXO'
    END AS CLASIFICACAO_DE_LIMITE
FROM TABELA_DE_CLIENTES
ORDER BY CLASIFICACAO_DE_LIMITE, CIDADE, IDADE;
```

### 🧾 Explicação passo a passo:

* Verificamos o valor da coluna `LIMITE_DE_CREDITO`.
* Se for **maior ou igual a 150.000**, é `"LIMITE ALTO"`.
* Se estiver **entre 110.000 e 149.999**, é `"LIMITE BOM"`.
* Abaixo disso, será `"LIMITE BAIXO"`.

### 🔁 Equivalente em programação comum:

```python
if limite >= 150000:
    return "LIMITE ALTO"
elif limite >= 110000:
    return "LIMITE BOM"
else:
    return "LIMITE BAIXO"
```

---

## 💡 Dica Final

> 📌 Você pode usar o `CASE WHEN`:
>
> * Para criar colunas com rótulos personalizados
> * Para realizar **classificações ou agrupamentos** com base em regras
> * Em **SELECT**, **UPDATE**, **ORDER BY** e até dentro de funções

---

## 🧪 Teste você mesmo!

Tente modificar os valores dos `THEN` ou adicionar novas regras com mais `WHEN`. O segredo está em entender a lógica sequencial: **o SQL avalia de cima para baixo e para na primeira condição verdadeira**.

---

## 👨‍💻 Autor

**Wisley César Borges do Vale**
Estudante de Ciências da Computação
Instituto Federal Goiano — Campus Morrinhos

---

