FROM ubuntu:20.04

ENV DOTNET_ROOT=/usr/share/dotnet
ENV PATH="${DOTNET_ROOT}:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libicu66 \
        libssl1.1 \
    && curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh \
    && bash /tmp/dotnet-install.sh --channel 11.0 --install-dir "$DOTNET_ROOT" \
    && rm -f /tmp/dotnet-install.sh \
    && rm -rf /var/lib/apt/lists/*
