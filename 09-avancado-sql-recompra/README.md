# 🔁 Por que o cliente não volta? (Projeto Avançado, SQL)

> **Em uma frase:** refiz em SQL a análise de clientes do projeto 6, conferi que os 93 mil resultados batem e descobri que a recompra real é de só 2,1%.

## 🎯 O problema
No [projeto 6](../06-avancado-segmentacao-de-clientes) vi que 97% dos clientes compram uma única vez. A pergunta agora é: **quem volta, quando volta, e o atraso na entrega afasta o cliente?**

## 🗂️ Os dados
Dados **reais e públicos** da Olist ([link](https://github.com/olist/work-at-olist-data)): pedidos, clientes e pagamentos, de 2016 a 2018.

## 🛠️ As perguntas e as consultas

| Pergunta | O que uso de SQL | Consulta |
|---|---|---|
| Como organizar os dados? | VIEW, CTE, soma antes do JOIN | [00](consultas/00_criar_banco.sql) |
| Quando, quantas vezes e quanto cada cliente comprou (RFM)? | CTE, CROSS JOIN, datas | [01](consultas/01_rfm.sql) |
| O faturamento depende de poucos? | NTILE, soma acumulada | [02](consultas/02_pareto.sql) |
| Dá para criar grupos sem Machine Learning? | CASE WHEN, MEDIAN | [03](consultas/03_segmentos_por_regra.sql) |
| Quem volta, volta quando? | ROW_NUMBER, LEAD | [04](consultas/04_tempo_ate_voltar.sql) |
| As turmas novas voltam mais? | Análise de coorte, 3 CTEs | [05](consultas/05_coortes.sql) |
| O atraso afasta o cliente? | LEAD, período igual para todos | [06](consultas/06_atraso_e_recompra.sql) |

**Conferência:** o RFM em SQL bate com o do projeto 6 (feito em pandas) para **todos os 93.357 clientes**.

## 📊 Resultados
- **30% das "recompras" são no mesmo dia** da primeira compra. Descontando essas, só **2,1%** dos clientes voltaram de verdade.
- Os **10% que mais gastam** trazem **38% do faturamento**.
- Nenhuma turma de clientes teve mais de 0,72% de volta em nenhum dos 6 meses seguintes.
- **Não há evidência de que o atraso explique a falta de recompra:** voltaram 1,16% dos que receberam atrasado e 1,32% dos que receberam no prazo. O teste estatístico não encontrou diferença (valor-p = 0,43).

![Tempo até voltar](imagens/tempo_ate_voltar.png)
![Coortes](imagens/coortes.png)

## 💡 Conclusões
- Resolver a entrega melhora a nota (projeto 8), mas não há evidência de que traga o cliente de volta. São **dois problemas diferentes**.
- Mais da metade das voltas (sem contar o mesmo dia) acontece em até 90 dias: é a melhor janela para testar um cupom de segunda compra.

**Limite do estudo:** tão pouca gente volta que um efeito pequeno do atraso pode passar despercebido.

## 🧰 Ferramentas
SQL (DuckDB) · Python · pandas · SciPy · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_recompra.ipynb
```
O notebook baixa os dados sozinho. Não é preciso instalar um servidor de banco de dados.
