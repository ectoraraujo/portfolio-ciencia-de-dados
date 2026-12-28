# 📊 Portfólio de Ciência de Dados

Olá! Sou **Ector Araujo**, cientista de dados em início de carreira. Este repositório reúne **9 projetos completos**, do básico ao avançado, com **dados públicos** (quase todos reais), código comentado e explicações em linguagem simples.

Cada projeto responde a uma **pergunta de negócio** e termina com **conclusões práticas**, porque ciência de dados serve para ajudar alguém a tomar uma decisão melhor.

## 🗺️ Projetos

| # | Nível | Projeto | Pergunta respondida | Técnicas principais |
|---|---|---|---|---|
| 1 | 🟢 Básico | [Quem sobreviveu ao Titanic?](01-basico-titanic) | O que aumentava a chance de sobreviver? | Limpeza de dados, análise exploratória, visualização |
| 2 | 🟢 Básico | [O que faz um cliente dar mais gorjeta?](02-basico-gorjetas) | Sexo, horário, fumar ou tamanho da mesa mudam a gorjeta? | Estatística, teste de hipótese (teste t), regressão linear |
| 3 | 🟡 Intermediário | [Prevendo o preço de casas](03-intermediario-preco-de-casas) | Quanto vale uma casa nesta região? | Regressão, engenharia de atributos, Random Forest, XGBoost, validação cruzada |
| 4 | 🟡 Intermediário | [Prevendo cancelamento de clientes (Churn)](04-intermediario-churn-clientes) | Quais clientes vão cancelar e quanto isso custa? | Classificação, dados desbalanceados, métricas (Recall, AUC), simulação de lucro |
| 5 | 🔴 Avançado | [Análise de Sentimentos em português](05-avancado-analise-de-sentimentos) | O cliente está satisfeito? Por que reclama? | NLP, limpeza de texto, TF-IDF, GridSearchCV, interpretação de modelo |
| 6 | 🔴 Avançado | [Segmentação de clientes de e-commerce](06-avancado-segmentacao-de-clientes) | Quais grupos de clientes existem e como tratar cada um? | Junção de tabelas, RFM, K-Means, silhueta, PCA |
| 7 | 🟢 Básico | [O que os dados de uma loja de música contam?](07-basico-sql-loja-de-musica) | O que vende, para quem e o que está parado? | **SQL**: JOIN, GROUP BY, HAVING, CASE WHEN, subconsultas |
| 8 | 🟡 Intermediário | [Quanto custa entregar atrasado?](08-intermediario-sql-entregas) | Quanto o atraso derruba a nota e onde ele nasce? | **SQL**: CTE, VIEW, funções de janela, qualidade dos dados |
| 9 | 🔴 Avançado | [Por que o cliente não volta?](09-avancado-sql-recompra) | Quem volta, quando, e o atraso afasta o cliente? | **SQL**: coortes, RFM, LEAD, NTILE, teste qui-quadrado |

## 🏆 Destaques
- **Churn:** modelo encontra **78%** dos clientes que vão cancelar; campanha simulada com lucro estimado de **~US$ 26 mil** a cada 1.409 clientes.
- **Preço de casas:** XGBoost reduziu o erro em **43%** em relação ao modelo simples (R² = 0,86).
- **Sentimentos:** **94% de acerto** lendo comentários reais em português; descobri que **42% das reclamações são sobre entrega**.
- **Segmentação:** **30% dos clientes geram 57% do faturamento**; 4 grupos com plano de ação para cada um.
- **Entregas (SQL):** só 6,8% dos pedidos atrasam, mas geram **cerca de um terço das notas ruins**.
- **Recompra (SQL):** só **2,1%** dos clientes voltam de verdade, e não encontrei evidência de que o atraso explique isso.

## 🧰 Ferramentas
Python · SQL (SQLite, DuckDB) · pandas · NumPy · scikit-learn · XGBoost · SciPy · matplotlib · seaborn · Jupyter · Git/GitHub

## ▶️ Como rodar qualquer projeto
```bash
git clone https://github.com/ectoraraujo/portfolio-ciencia-de-dados.git
cd portfolio-ciencia-de-dados
pip install -r requirements.txt
jupyter notebook
```
Os notebooks baixam os dados sozinhos da internet (fontes públicas citadas em cada projeto). Também dá para abrir os notebooks direto aqui no GitHub e ver o código com os gráficos já gerados.

## 📬 Contato
- LinkedIn: _adicione aqui o link do seu perfil_
- GitHub: [@ectoraraujo](https://github.com/ectoraraujo)
