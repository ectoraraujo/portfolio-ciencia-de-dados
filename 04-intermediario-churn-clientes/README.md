# 📞 Prevendo quais clientes vão cancelar (Churn) (Projeto Intermediário)

> **Em uma frase:** criei um modelo que encontra cerca de 8 em cada 10 clientes que vão cancelar o plano de uma operadora, e calculei quanto dinheiro uma campanha de retenção guiada por ele pode salvar.

## 🎯 O problema
**Churn** é a taxa de clientes que cancelam um serviço. Conquistar um cliente novo custa muito mais caro do que manter um antigo. Se a empresa souber **antes** quem está prestes a cancelar, pode oferecer um desconto ou um atendimento especial.

## 🗂️ Os dados
- Fonte: base pública **Telco Customer Churn**, da IBM ([link](https://github.com/IBM/telco-customer-churn-on-icp4d)).
- 7.043 clientes com tipo de contrato, tempo de casa, mensalidade, serviços contratados, forma de pagamento e se cancelou.

## 🛠️ O que eu fiz
1. **Limpeza:** a coluna "total pago" estava como texto e tinha 11 vazios. Investiguei e descobri que eram clientes com 0 meses de casa, então o valor correto é 0.
2. **Análise exploratória:** perfil de quem cancela.
3. **Dados desbalanceados:** só 26,5% cancelam, então ajustei os modelos para dar mais peso a essa minoria.
4. **Comparei 3 modelos** (Regressão Logística, Random Forest e XGBoost) com validação cruzada.
5. **Métricas certas:** foquei em **Recall** (encontrar quem vai sair) e **AUC**, não só em acurácia.
6. **Simulação de negócio:** calculei o lucro de uma campanha de retenção para cada ponto de corte do modelo.

## 📊 Resultados

| Modelo | AUC | Recall | Precisão |
|---|---|---|---|
| **Regressão Logística** ✅ | 0,84 | **0,78** | 0,51 |
| Random Forest | 0,84 | 0,77 | 0,53 |
| XGBoost | 0,85 | 0,80 | 0,52 |

Escolhi a **Regressão Logística**: desempenho praticamente igual aos outros e **muito mais fácil de explicar** para a área de negócio.

**Quem mais cancela:**
- Contrato **mês a mês**: 43% cancelam (contra 3% no contrato de 2 anos)
- **Fibra ótica**: 42% · **Boleto eletrônico**: 45%
- Clientes novos: quem cancela tinha, em mediana, **10 meses** de casa; quem fica, **38 meses**

![Perfil de cancelamento](imagens/perfil_cancelamento.png)
![Simulação de lucro](imagens/simulacao_lucro.png)

## 💡 Conclusões
- O modelo encontra **78%** dos clientes que vão cancelar.
- Na simulação (desconto de US$ 100, 30% de sucesso), o melhor ponto de corte é **0,70**: abordando só os 373 clientes de maior risco, o lucro estimado é de **~US$ 26 mil** em um grupo de 1.409 clientes.
- **Ações sugeridas:** incentivar contratos anuais, atenção especial nos primeiros meses e suporte técnico para clientes de fibra.

## 🧰 Ferramentas
Python · pandas · scikit-learn · XGBoost · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook previsao_churn.ipynb
```

## 📁 Arquivos
- `previsao_churn.ipynb`: código completo com explicações e gráficos.
- `imagens/`: gráficos gerados.
