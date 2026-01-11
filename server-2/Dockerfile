FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y openssh-server sudo procps net-tools && rm -rf /var/lib/apt/lists/*

# Setup SSH
RUN mkdir /var/run/sshd
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PubkeyAuthentication yes/PubkeyAuthentication yes/' /etc/ssh/sshd_config
COPY ssh_host_ecdsa_key /etc/ssh/ssh_host_ecdsa_key
RUN chmod 600 /etc/ssh/ssh_host_ecdsa_key
RUN echo "HostKey /etc/ssh/ssh_host_ecdsa_key" >> /etc/ssh/sshd_config

# Create user level2
RUN useradd -m -s /bin/bash level2

# Setup SSH keys for level2 (Access from Server 1)
RUN mkdir -p /home/level2/.ssh && chmod 700 /home/level2/.ssh
COPY authorized_keys_from_server1 /home/level2/.ssh/authorized_keys
RUN chmod 644 /home/level2/.ssh/authorized_keys && chown -R level2:level2 /home/level2/.ssh

# Hide the private key for Server 3
# Scenario: Admin backed up the key to a "safe" place
COPY id_rsa /var/backups/.secret.key
RUN chmod 644 /var/backups/.secret.key

# Add a hint in bash history
RUN echo "cp /var/backups/.secret.key ~/.ssh/id_rsa" >> /home/level2/.bash_history

# Setup SSH config and known_hosts as a clue for Server 3
RUN echo "Host server-3\n    HostName server-3\n    User level3\n    IdentityFile ~/.ssh/id_rsa" > /home/level2/.ssh/config
RUN echo "server-3 ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBMT2FEXseGYay5LBpYHaWinjPRAcH9D/AZbBcUcU9GRWCt9cBM8bE1QTozno8U+Bv3hbV1Oo6ohI1WGRuzvs2ps=" > /home/level2/.ssh/known_hosts
RUN chmod 600 /home/level2/.ssh/config /home/level2/.ssh/known_hosts && \
    chown -R level2:level2 /home/level2/.ssh

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
