
# Базовый образ Metabase
# FROM metabase/metabase:v0.65.2 - конфликт venv MB v0.65.2 с наитивной библиотекой Duckdb
# Базовый образ Окружения, Операционнаая среда для metabase на базе Ubuntu и java21,совместимая с driver.jar
FROM eclipse-temurin:21-jre-jammy

RUN apt-get update && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

# Создание пользователя metabase
RUN useradd --system --no-create-home --shell /usr/sbin/nologin metabase

# Рабочий каталог Metabase
WORKDIR /app

# Загрузка Metabase 1-й вариант
# RUN curl -fL https://downloads.metabase.com/v0.65.2.x/metabase.jar -o metabase.jar

# Загрузка DuckDB driver 2.0.1.0 1-й вариант
# RUN curl -fL https://github.com/motherduckdb/metabase_duckdb_driver/releases/download/2.0.1.0/duckdb.metabase-driver.jar -o /plugins/duckdb.metabase-driver.jar

# Копирование Metabase
COPY metabase.jar /app/metabase.jar

# Создание каталога плагинов
RUN mkdir -p /plugins

# Копирование DuckDB driver 2.0.1.0
COPY plugins/duckdb.metabase-driver.jar /plugins/duckdb.metabase-driver.jar

# Передача прав пользователю metabase
RUN chown -R metabase:metabase /app /plugins

# Каталог данных Metabase
RUN mkdir -p /metabase-data \
    && chown -R metabase:metabase /metabase-data

# Запуск от пользователя metabase
USER metabase

# Запуск Metabase в среде 21-jre-jammy
ENTRYPOINT ["java", "-jar", "/app/metabase.jar"]

