FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y openssh-server sudo curl wget && \
    wget https://github.com/tsl0922/ttyd/releases/download/1.7.3/ttyd.x86_64 -O /usr/local/bin/ttyd && \
    chmod +x /usr/local/bin/ttyd && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Setup SSH
RUN mkdir -p /var/run/sshd
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Create user level1 with password
RUN useradd -m -s /bin/bash level1
RUN echo "level1:level1_password_123" | chpasswd

# Create webuser for ttyd
RUN useradd -m -s /bin/bash webuser

# Copy entrypoint
COPY entrypoint.sh .
RUN chmod +x entrypoint.sh

# Vulnerability: Leaked password in .env (placed where webuser can see it)
RUN echo "LEVEL1_PASSWORD=level1_password_123" > /home/webuser/.env
RUN chown webuser:webuser /home/webuser/.env

# Setup hidden SSH key for Server 2
RUN mkdir -p /home/level1/.ssh && chmod 700 /home/level1/.ssh
COPY id_rsa /home/level1/.ssh/id_rsa
RUN echo "server-2 ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBNwibA/btuWeUC/192AXYWAYBlDqDuwi+QEvjCpAe6xIKKCHUJvj0f2HLUivB/M/eRPDoImaPuCY3GpzvWLjKEE=" > /home/level1/.ssh/known_hosts
RUN chmod 600 /home/level1/.ssh/id_rsa && chmod 644 /home/level1/.ssh/known_hosts && chown -R level1:level1 /home/level1/.ssh

EXPOSE 8001 22

CMD ["./entrypoint.sh"]
