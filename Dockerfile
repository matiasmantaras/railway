# ========================================
# SYMMETRICDS EN RAILWAY - DOCKERFILE
# ========================================

FROM openjdk:17-jre-slim

# Instalar dependencias necesarias
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Crear directorio de trabajo
WORKDIR /app

# Descargar SymmetricDS (versión 3.16.5)
RUN wget https://github.com/JumpMind/symmetric-ds/releases/download/sym-3.16.5/symmetric-server-3.16.5.zip && \
    unzip symmetric-server-3.16.5.zip && \
    mv symmetric-server-3.16.5/* . && \
    rm -rf symmetric-server-3.16.5 symmetric-server-3.16.5.zip

# Copiar archivos de configuración
COPY config/ ./conf/
COPY scripts/ ./scripts/

# Dar permisos de ejecución
RUN chmod +x bin/sym
RUN chmod +x scripts/*.sh

# Puerto por defecto (Railway asignará automáticamente)
EXPOSE 31415

# Variables de entorno que Railway puede sobrescribir
ENV JAVA_HOME=/usr/local/openjdk-17
ENV SYM_JAVA=/usr/local/openjdk-17/bin/java

# Comando de inicio
CMD ["./scripts/start-server.sh"]
