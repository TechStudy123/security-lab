FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      openssl curl dnsutils nftables iproute2 python3 python3-venv \
 && rm -rf /var/lib/apt/lists/*

# ほかのユーザーとしてコマンドを動かす（sudo -u）ときもパスワードを聞かない
RUN echo 'vscode ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/vscode && chmod 440 /etc/sudoers.d/vscode

# 依存関係の脆弱性を調べる道具
RUN python3 -m venv /opt/tools \
 && /opt/tools/bin/pip install --no-cache-dir pip-audit \
 && ln -s /opt/tools/bin/pip-audit /usr/local/bin/pip-audit
