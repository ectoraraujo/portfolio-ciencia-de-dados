# 🛒 Segmentação de clientes de e-commerce com RFM e K-Means (Projeto Avançado)

> **Em uma frase:** juntei dados reais de pedidos, pagamentos e clientes de um e-commerce brasileiro e usei Machine Learning para dividir 93 mil clientes em 4 grupos, cada um com uma estratégia de marketing.

## 🎯 O problema
Mandar a mesma promoção para todos os clientes desperdiça dinheiro. Cliente fiel, cliente que gastou muito e cliente que sumiu há um ano precisam de tratamentos diferentes. A pergunta é: **quais grupos existem e o que fazer com cada um?**

## 🗂️ Os dados
- Fonte: dados **reais e públicos** da Olist ([link](https://github.com/olist/work-at-olist-data)).
- 3 tabelas: **pedidos** (99 mil), **pagamentos** (104 mil) e **clientes** (99 mil), de out/2016 a ago/2018.

## 🛠️ O que eu fiz
1. **Juntei 3 tabelas** como em um banco de dados real, com atenção a duas armadilhas:
   - um pedido pode ter vários pagamentos (somei por pedido);
   - o `customer_id` muda a cada pedido; o cliente real é o `customer_unique_id`.
2. **RFM** para cada cliente: **R**ecência (dias desde a última compra), **F**requência (nº de compras) e **M**onetário (valor gasto).
3. **Preparação:** logaritmo para reduzir valores extremos e padronização das escalas.
4. **K-Means** (aprendizado **não supervisionado**: o algoritmo descobre os grupos sozinho).
5. **Escolha do número de grupos** com método do cotovelo, silhueta e bom senso de negócio.
6. **Visualização com PCA** e nomes de grupo que qualquer pessoa entende.
7. **Exportei** a lista de clientes com seu grupo (`segmentos_clientes.csv.gz`) para o time de marketing.

## 📊 Resultados

**97% dos clientes compraram uma única vez.** O grande desafio da loja é a recompra.

| Grupo | % dos clientes | % do faturamento | Gasto médio | Ação sugerida |
|---|---|---|---|---|
| **Alto Valor (compra única)** | 30% | **57%** | R$ 319 | Cupom para a 2ª compra, recomendações |
| **Recentes de Baixo Valor** | 38% | 16% | R$ 69 | Kits, "leve mais", frete grátis acima de X |
| **Inativos (+1 ano sem comprar)** | 29% | 21% | R$ 119 | Campanha de reativação com orçamento limitado |
| **Clientes Fiéis** | 3% | 6% | R$ 309 | Programa de fidelidade, vantagens exclusivas |

![Perfil dos grupos](imagens/perfil_grupos.png)
![Clientes x faturamento](imagens/clientes_vs_faturamento.png)

## 💡 Conclusões
- **30% dos clientes geram 57% do faturamento.** Fazer esse grupo comprar de novo é a maior oportunidade da loja.
- Os clientes fiéis gastam quase o **dobro da média**, mas são só 3%. Aumentar esse grupo deve ser uma meta.
- Escolhi **4 grupos** e não 2 (que tinha a maior silhueta) porque 2 grupos só separariam "comprou 1 vez" de "comprou mais de 1 vez", algo óbvio que não ajuda o marketing.

## 🧰 Ferramentas
Python · pandas (merge de tabelas, groupby) · scikit-learn (K-Means, StandardScaler, silhueta, PCA) · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook segmentacao_clientes.ipynb
```

## 📁 Arquivos
- `segmentacao_clientes.ipynb`: código completo com explicações e gráficos.
- `segmentos_clientes.csv.gz`: grupo de cada cliente.
- `imagens/`: gráficos gerados.
