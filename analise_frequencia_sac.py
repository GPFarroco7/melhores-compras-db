import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv('ocorrencias_sac_v2.csv', sep=',')
# Tirando o espaço no cabeçalho
df.columns = df.columns.str.strip()
# Convertendo a coluna para o formato de data
df['data_ocorrencia'] = pd.to_datetime(df['data_ocorrencia'])
# Contando a ocorrências por dia
ocorrencias_dia = df['data_ocorrencia'].value_counts().sort_index()
# Calcular a frequência relativa (probabilidade)
frequencia_relativa = ocorrencias_dia.value_counts(normalize=True).sort_index()
# Plotar os gráficos
plt.figure(figsize=(14, 6))
# Frequência absoluta
plt.subplot(1, 2, 1)
sns.histplot(ocorrencias_dia, bins=range(ocorrencias_dia.min(), ocorrencias_dia.max() + 2), kde=False)
plt.title('Frequência Absoluta de Ocorrências por Dia')
plt.xlabel('Número de Ocorrências')
plt.ylabel('Número de Dias')
# Frequência relativa (distribuição de probabilidade)
plt.subplot(1, 2, 2)
frequencia_relativa.plot(kind='bar', color='orange')
plt.title('Distribuição de Probabilidade')
plt.xlabel('Ocorrências por Dia')
plt.ylabel('Probabilidade')
plt.tight_layout()
plt.show()
