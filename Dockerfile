# Use Ubuntu base image with multi-architecture support (both amd64 and arm64)
FROM --platform=$BUILDPLATFORM ubuntu:22.04

# Avoid interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install basic utilities and dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    unzip \
    zsh \
    build-essential \
    python3 \
    python3-pip \
    ca-certificates \
    software-properties-common \
    htop \
    jq \
    fzf \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js (LTS) and npm
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g npm

# Install Claude Code
RUN npm install -g claude-code

# Install Gemini CLI
RUN npm install -g @google/generative-ai-cli

# Install Oh My Zsh
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# Set up default work directory and volume for persistence
WORKDIR /workspace
VOLUME ["/workspace"]

# Set default shell to zsh for convenience
SHELL ["/bin/zsh", "-c"]

# Default command: start a shell
CMD ["zsh"]
