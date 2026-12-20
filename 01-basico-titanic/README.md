# 🚢 Quem sobreviveu ao Titanic? (Projeto Básico)

> **Em uma frase:** analisei os dados de 891 passageiros do Titanic para descobrir o que aumentava a chance de sobreviver ao naufrágio.

## 🎯 O problema
Em 1912, o Titanic afundou e só 38% dos passageiros sobreviveram. Será que foi sorte, ou algumas pessoas tinham mais chance que outras? Esse é o tipo de pergunta que um cientista de dados responde: **olhar para os dados e encontrar padrões**.

## 🗂️ Os dados
- Fonte: base pública do Titanic (a mesma usada no Kaggle), carregada do repositório [seaborn-data](https://github.com/mwaskom/seaborn-data).
- 891 passageiros, com idade, sexo, classe da passagem, preço pago, família a bordo e se sobreviveu.

## 🛠️ O que eu fiz
1. **Limpeza:** 177 passageiros estavam sem idade. Em vez de apagá-los, preenchi com a idade mediana do grupo (mesmo sexo e classe).
2. **Novas informações:** criei "tamanho da família" e "faixa etária".
3. **Análise exploratória:** comparei a taxa de sobrevivência entre grupos com tabelas e gráficos.

## 📊 Principais resultados

| Grupo | Sobreviveram |
|---|---|
| Mulheres | **74%** |
| Homens | **19%** |
| 1ª classe | **63%** |
| 3ª classe | **24%** |
| Mulheres da 1ª classe | **97%** |
| Homens da 3ª classe | **14%** |

![Sobrevivência por classe e sexo](imagens/mapa_classe_sexo.png)

## 💡 Conclusões
- **Ser mulher foi o fator mais importante** ("mulheres e crianças primeiro" foi seguido).
- **Dinheiro fez diferença:** quem viajava na 1ª classe sobreviveu muito mais.
- **Crianças** tiveram mais chance que adultos (58%).
- **Família pequena (2 a 4 pessoas) ajudou;** quem estava sozinho ou em família muito grande teve menos chance.
- Quem sobreviveu pagou, em média (mediana), **2,5x mais caro** pela passagem.

## 🧰 Ferramentas
Python · pandas · matplotlib · seaborn

## ▶️ Como rodar
```bash
pip install -r ../requirements.txt
jupyter notebook analise_titanic.ipynb
```
O notebook baixa os dados sozinho da internet.

## 📁 Arquivos
- `analise_titanic.ipynb`: o código completo, comentado e com os gráficos.
- `imagens/`: gráficos gerados.
