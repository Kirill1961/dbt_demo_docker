FROM python:3.11-slim

WORKDIR /usr/app

RUN apt-get update \
    && apt-get install -y --no-install-recommends git \
    && pip install --no-cache-dir dbt-core==1.12.6 dbt-duckdb==1.11.0 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/