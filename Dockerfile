FROM ubuntu:24.04
RUN apt-get update && apt-get install -y \
    curl \
    git \
    python3 \
    python3-pip \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
ENV PATH="/usr/local/bin:/root/.hermes/bin:$PATH"

CMD ["hermes", "gateway", "run"]
