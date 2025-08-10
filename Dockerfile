# Use uma imagem oficial do Python como imagem base
FROM python:3.9-slim

# Define o diretório de trabalho no contêiner
WORKDIR /app

# Copia o arquivo de dependências para o contêiner
COPY requirements.txt .

# Instala as dependências
RUN pip install --no-cache-dir -r requirements.txt

# Copia o código da aplicação para o contêiner
COPY app.py .

# Expõe a porta 8501 para o mundo fora deste contêiner
EXPOSE 8501

# Define as variáveis de ambiente para o servidor do Streamlit
ENV STREAMLIT_SERVER_PORT 8501
ENV STREAMLIT_SERVER_ADDRESS 0.0.0.0

# Executa o app.py quando o contêiner for iniciado
CMD ["streamlit", "run", "app.py"]