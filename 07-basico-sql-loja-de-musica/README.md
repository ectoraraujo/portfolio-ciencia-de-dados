# 🎵 O que os dados de uma loja de música contam? (Projeto Básico, SQL)

> **Em uma frase:** respondi 7 perguntas de negócio de uma loja de música usando SQL e descobri que 43% do catálogo nunca foi vendido.

## 🎯 O problema
A loja quer vender mais. Para isso precisa saber **o que vende, para quem vende e o que está parado**.

## 🗂️ Os dados
[Chinook](https://github.com/lerocha/chinook-database), um banco de dados de exemplo muito usado para estudar SQL. A loja é **fictícia**: 59 clientes, 412 compras e 3.503 faixas. O foco aqui é a técnica. Os projetos [8](../08-intermediario-sql-entregas) e [9](../09-avancado-sql-recompra) usam SQL com dados reais.

## 🛠️ As perguntas e as consultas

| Pergunta | O que uso de SQL | Consulta |
|---|---|---|
| A loja está crescendo? | GROUP BY, SUM, AVG | [01](consultas/01_vendas_por_ano.sql) |
| Quais países mais compram? | JOIN, COUNT(DISTINCT), HAVING | [02](consultas/02_paises.sql) |
| Quais estilos trazem mais dinheiro? | JOIN de 3 tabelas, subconsulta | [03](consultas/03_generos.sql) |
| O que nunca foi vendido? | LEFT JOIN, IS NULL | [04](consultas/04_catalogo_parado.sql) |
| As compras são pequenas ou grandes? | CASE WHEN | [05](consultas/05_tamanho_da_compra.sql) |
| Os vendedores têm desempenho diferente? | JOIN de 3 tabelas | [06](consultas/06_vendedores.sql) |
| Quem são os melhores clientes? | Subconsulta no HAVING | [07](consultas/07_clientes_acima_da_media.sql) |

## 📊 Resultados
- O faturamento está **parado há 5 anos**, sempre perto de 465 dólares por ano.
- **43% das faixas** nunca foram vendidas.
- **16% das compras** (as de 10 dólares ou mais) trazem **40% do dinheiro**.
- 4 estilos somam 74% do faturamento, com o rock em primeiro.

![Tamanho das compras](imagens/tamanho_da_compra.png)
![Estilos](imagens/generos.png)

## 💡 Conclusões
- Testar um desconto a partir de 10 dólares, já que as compras maiores sustentam a loja.
- Criar pacotes com as músicas paradas.
- Cuidado com o total: a vendedora que mais fatura só tem mais clientes. O gasto por cliente é quase igual entre os três.

## 🧰 Ferramentas
SQL (SQLite) · Python · pandas · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_loja_de_musica.ipynb
```
O notebook baixa o banco de dados sozinho.
