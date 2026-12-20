# 🏠 Prevendo o preço de casas com Machine Learning (Projeto Intermediário)

> **Em uma frase:** criei um modelo que estima o preço das casas de uma região a partir da renda dos moradores, localização e características dos imóveis, errando em média cerca de US$ 28 mil.

## 🎯 O problema
Imobiliárias, bancos e sites de anúncio precisam saber se um preço é justo. Avaliar imóvel por imóvel é caro e lento. Um modelo de **regressão** (que prevê um número) faz essa estimativa em segundos.

## 🗂️ Os dados
- Fonte: base pública **California Housing** (censo de 1990), do repositório do livro *Hands-On Machine Learning* ([link](https://github.com/ageron/handson-ml2)).
- 20.640 regiões da Califórnia com renda mediana, idade das casas, número de cômodos, população, localização e distância do mar.

## 🛠️ O que eu fiz
1. **Exploração:** mapa de preços e correlações. A renda dos moradores é o fator mais ligado ao preço.
2. **Limpeza:** preenchi 207 valores faltantes de "quartos" com a mediana.
3. **Engenharia de atributos:** criei "cômodos por casa", "quartos por cômodo" e "pessoas por casa" (proporções dizem mais que totais).
4. **Treino x teste:** 80% para o modelo aprender, 20% guardados para a "prova final".
5. **Comparação de 3 modelos** dentro de um *pipeline* (preparo + modelo juntos, sem vazamento de dados).
6. **Validação cruzada** (5 rodadas) para confirmar que o resultado é estável.
7. **Explicação do modelo:** quais fatores mais pesam.

## 📊 Resultados (dados de teste)

| Modelo | Erro médio (MAE) | R² |
|---|---|---|
| Regressão Linear (base) | US$ 49.645 | 0,64 |
| Random Forest | US$ 31.767 | 0,81 |
| **XGBoost** ✅ | **US$ 28.137** | **0,86** |

Validação cruzada do XGBoost: erro médio de US$ 29.095 (± 375), ou seja, **resultado estável**.

![Comparação de modelos](imagens/comparacao_modelos.png)
![Mapa de preços](imagens/mapa_precos.png)

## 💡 Conclusões
- O **XGBoost** reduziu o erro em **43%** em relação ao modelo simples.
- O preço é decidido principalmente por **localização (litoral x interior)** e **renda do bairro**.
- As variáveis que eu criei (proporções) estão entre as mais importantes para o modelo.
- **Limitações:** dados de 1990 e preços limitados em US$ 500 mil na base original. Para uso real, seria preciso treinar com dados atuais.

## 🧰 Ferramentas
Python · pandas · scikit-learn (Pipeline, ColumnTransformer, validação cruzada) · XGBoost · matplotlib/seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook previsao_preco_casas.ipynb
```

## 📁 Arquivos
- `previsao_preco_casas.ipynb`: código completo com explicações e gráficos.
- `imagens/`: gráficos gerados.
