FROM python:3.12.12-slim-bookworm

RUN useradd -s /bin/bash -m foagent

RUN apt update -y \
    && apt install -y gosu

COPY entrypoint.sh entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

