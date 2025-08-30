FROM fluent/fluentd:v1.19-1

USER root

# Instala herramientas de compilación necesarias
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      build-essential \
      ruby-dev \
      make \
      gcc \
      g++ \
      libffi-dev \
      bash \
      git && \
    rm -rf /var/lib/apt/lists/*

# Instala los plugins
RUN gem install fluent-plugin-opensearch && \
    gem install fluent-plugin-parser && \
    gem sources --clear-all

# Ya no copiamos el directorio etc, se mapea via volumes
# COPY ./etc /fluentd/etc

CMD ["fluentd", "-c", "/fluentd/etc/fluent.conf", "-vv"]
