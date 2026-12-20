# 🍽️ O que faz um cliente dar mais gorjeta? (Projeto Básico)

> **Em uma frase:** analisei 244 contas de um restaurante e usei estatística para separar o que realmente influencia a gorjeta do que é só impressão.

## 🎯 O problema
O dono de um restaurante quer saber: fumantes dão menos gorjeta? Mulheres dão mais? Jantar rende mais que almoço? Muita gente "acha" coisas assim, mas **achismo não é dado**. Aqui eu testo cada ideia com estatística.

## 🗂️ Os dados
- Fonte: base pública "tips" ([seaborn-data](https://github.com/mwaskom/seaborn-data)), muito usada para ensino de estatística.
- 244 contas com: valor da conta, gorjeta, sexo de quem pagou, fumante, dia, período (almoço/jantar) e tamanho da mesa.

## 🛠️ O que eu fiz
1. Traduzi e organizei os dados, e criei a **gorjeta em % da conta** (mais justo para comparar).
2. **Estatística descritiva:** médias, distribuição, correlação.
3. **Teste de hipótese (teste t):** para saber se uma diferença entre grupos é real ou acaso.
4. **Regressão linear:** uma regra simples para prever a gorjeta a partir da conta.

## 📊 Principais resultados
- Gorjeta média: **16% da conta**.
- Correlação conta x gorjeta: **0,68** (forte). A cada US$ 10 a mais na conta, a gorjeta sobe ~US$ 1.
- Regra encontrada: **gorjeta ≈ 0,92 + 0,105 × conta** (explica 46% da variação).

| Comparação | Resultado do teste (p-valor) | Conclusão |
|---|---|---|
| Homens x Mulheres | 0,25 | Sem diferença comprovada |
| Fumantes x Não fumantes | 0,68 | Sem diferença comprovada |
| Almoço x Jantar | 0,51 | Sem diferença comprovada |
| Mesa pequena x Mesa grande | **0,013** | **Diferença real:** mesas pequenas dão % maior |

![Conta x gorjeta](imagens/conta_vs_gorjeta.png)

## 💡 Conclusões
- O que mais importa é **o valor da conta**. Sexo, ser fumante e horário **não mudam** a gorjeta de forma comprovada.
- Mesas pequenas dão uma **porcentagem** maior, mas mesas grandes rendem mais **em dinheiro**.
- **Recomendação:** para aumentar a gorjeta, aumente a conta (sugerir sobremesa, bebida).

## 🧰 Ferramentas
Python · pandas · seaborn · SciPy · scikit-learn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_gorjetas.ipynb
```

## 📁 Arquivos
- `analise_gorjetas.ipynb`: código completo com explicações e gráficos.
- `imagens/`: gráficos gerados.
