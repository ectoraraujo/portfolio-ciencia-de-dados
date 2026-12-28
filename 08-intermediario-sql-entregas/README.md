# 🚚 Quanto custa entregar atrasado? (Projeto Intermediário, SQL)

> **Em uma frase:** analisei 96 mil entregas reais com SQL e medi que um atraso de mais de 7 dias derruba a nota do cliente de 4,3 para 1,7.

## 🎯 O problema
No [projeto 5](../05-avancado-analise-de-sentimentos) descobri que a entrega é o principal motivo de reclamação. Faltava medir: **quanto o atraso custa em satisfação, onde ele acontece e onde ele nasce?**

## 🗂️ Os dados
Dados **reais e públicos** da Olist ([link](https://github.com/olist/work-at-olist-data)), em 4 tabelas: pedidos, clientes, itens e avaliações, de 2016 a 2018.

## 🛠️ As perguntas e as consultas

| Pergunta | O que uso de SQL | Consulta |
|---|---|---|
| Como organizar os dados? | CREATE TABLE, VIEW, ROW_NUMBER | [00](consultas/00_criar_banco.sql) |
| Posso confiar nos dados? | UNION ALL, subconsulta | [01](consultas/01_qualidade_dos_dados.sql) |
| Quantos pedidos atrasam? | AVG, MEDIAN | [02](consultas/02_visao_geral.sql) |
| Quanto o atraso derruba a nota? | CTE, CASE WHEN | [03](consultas/03_atraso_e_nota.sql) |
| Qual o peso nas reclamações? | FILTER, SUM() OVER | [04](consultas/04_peso_nas_reclamacoes.sql) |
| Onde a entrega é pior? | HAVING, RANK() | [05](consultas/05_estados.sql) |
| O atraso muda com o tempo? | DATE_TRUNC, LAG() | [06](consultas/06_atraso_por_mes.sql) |
| Nasce na loja ou no transporte? | 2 CTEs, JOIN | [07](consultas/07_onde_o_atraso_nasce.sql) |
| Quando a pesquisa é enviada? | FILTER, datas | [08](consultas/08_pesquisa_antes_da_entrega.sql) |

## 📊 Resultados
- **6,8% dos pedidos atrasam**, mas eles geram **cerca de um terço das notas ruins**.
- Até 3 dias de atraso o cliente ainda perdoa em parte (nota 3,3). Depois disso a nota despenca.
- Em **72%** dos atrasos a loja despachou no limite certo: o problema veio depois.
- Em **3 de cada 4** atrasos, a pesquisa de satisfação foi enviada antes de o produto chegar.

![Atraso e nota](imagens/atraso_e_nota.png)
![Atraso por estado](imagens/atraso_por_estado.png)
![Atraso por mês](imagens/atraso_por_mes.png)

## 💡 Conclusões
- Priorizar evitar os atrasos **longos**, que são os que mais destroem a nota.
- Começar pelo transporte e pelo **Rio de Janeiro**: 12% de atraso em mais de 12 mil entregas.
- Testar um aviso de atraso no lugar da pesquisa para quem ainda está esperando.

**Limite do estudo:** os dados mostram que atraso e nota baixa andam juntos, mas não são um experimento.

## 🧰 Ferramentas
SQL (DuckDB) · Python · pandas · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_entregas.ipynb
```
O notebook baixa os dados sozinho. Não é preciso instalar um servidor de banco de dados.
