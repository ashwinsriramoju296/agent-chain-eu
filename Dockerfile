# agent-chain-eu runtime wrapper. Installs the core packages only, no dev extras.
FROM python:3.12-slim
LABEL eu.brand="agent-chain-eu" eu.upstream="langchain-ai/langchain" eu.licence="MIT"
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir langchain-core langchain-community
COPY LICENSE /opt/agent-chain-eu/LICENSE
WORKDIR /opt/agent-chain-eu
CMD ["python", "-c", "import langchain_core; print('agent-chain-eu ready')"]
