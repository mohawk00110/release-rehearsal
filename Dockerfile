# Placeholder image for a release-pipeline rehearsal: non-root user, no secrets baked in.
FROM python:3.12-slim@sha256:5b5fe805d367f8f5a359ded6ab2652b7f9a206453ee6ee789c0045ba6ec15016

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY pyproject.toml README.md ./
COPY rehearsal_pkg ./rehearsal_pkg
RUN pip install . \
 && useradd --create-home --uid 10001 --shell /usr/sbin/nologin runner \
 && rm -rf /src

USER 10001
WORKDIR /work
CMD ["rehearsal", "--help"]
