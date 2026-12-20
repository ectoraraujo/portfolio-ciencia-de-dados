# 💬 Análise de Sentimentos de avaliações em português (Projeto Avançado · NLP)

> **Em uma frase:** treinei um modelo que lê comentários de clientes de e-commerce **em português** e identifica se o cliente está satisfeito ou insatisfeito, com 94% de acerto, e mostrei os principais motivos de reclamação.

## 🎯 O problema
Uma loja online recebe milhares de comentários por mês. Ninguém consegue ler tudo. Com **Processamento de Linguagem Natural (NLP)**, o computador lê os textos sozinho, encontra os clientes insatisfeitos e mostra **por que** eles reclamam.

## 🗂️ Os dados
- Fonte: dados **reais e públicos** da Olist, maior loja de departamentos dos marketplaces brasileiros ([link](https://github.com/olist/work-at-olist-data)).
- ~99 mil avaliações, das quais ~41 mil têm comentário escrito.
- Usei a **nota em estrelas como gabarito**: 1-2 = negativo, 4-5 = positivo (3 = neutro, fica de fora).

## 🛠️ O que eu fiz
1. **Limpeza de texto em português:** minúsculas, remoção de acentos, links, números e *stopwords* (palavras sem significado), **mantendo o "não"**, que muda o sentido da frase.
2. **Exploração:** expressões mais comuns em comentários positivos e negativos.
3. **TF-IDF com pares de palavras:** transforma texto em números e captura expressões como "não chegou".
4. **Modelos:** Naive Bayes x Regressão Logística, com busca automática da melhor configuração (**GridSearchCV**).
5. **Explicação do modelo:** palavras que mais indicam satisfação e insatisfação.
6. **Temas de reclamação:** classifiquei as reclamações por assunto.
7. **Análise de erros** e teste com frases novas.
8. **Modelo salvo** (`modelo/modelo_sentimento.joblib`), pronto para ser usado em um sistema.

## 📊 Resultados (7.444 comentários de teste)

| Modelo | Acurácia | F1 (negativos) | AUC |
|---|---|---|---|
| Naive Bayes | 93,0% | 0,884 | 0,972 |
| **Regressão Logística** ✅ | **93,6%** | **0,896** | **0,975** |

O modelo encontra **95% dos comentários negativos** (recall).

**Principais motivos de reclamação:**

| Motivo | % das reclamações |
|---|---|
| Não recebeu / atraso na entrega | **42%** |
| Atendimento sem resposta | 12% |
| Produto incompleto / faltando | 9% |
| Qualidade ruim | 8% |
| Reembolso / devolução | 8% |
| Produto errado / diferente | 7% |
| Defeito / quebrado | 6% |

![Motivos de reclamação](imagens/motivos_reclamacao.png)
![Palavras importantes](imagens/palavras_importantes.png)

## 💡 Conclusões
- **Entrega é o problema número 1** da loja.
- Um modelo **simples e explicável** (TF-IDF + Regressão Logística) já resolve muito bem o problema.
- **Uso prático:** encaminhar automaticamente comentários negativos para o atendimento e medir a satisfação todo dia.
- **Limitação:** frases mistas ("produto bom, mas atrasou") confundem o modelo. Próximo passo: testar um modelo de linguagem em português (BERTimbau).

## 🧰 Ferramentas
Python · pandas · scikit-learn (TF-IDF, Naive Bayes, Regressão Logística, GridSearchCV) · joblib · matplotlib

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_sentimentos.ipynb
```

Para usar o modelo salvo:
```python
import joblib
modelo = joblib.load("modelo/modelo_sentimento.joblib")
# o texto precisa passar pela mesma função limpar() do notebook
```

## 📁 Arquivos
- `analise_sentimentos.ipynb`: código completo com explicações e gráficos.
- `modelo/modelo_sentimento.joblib`: modelo treinado.
- `imagens/`: gráficos gerados.
