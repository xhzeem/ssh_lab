FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y openssh-server sudo python3 && rm -rf /var/lib/apt/lists/*

# Setup SSH
RUN mkdir /var/run/sshd
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PubkeyAuthentication yes/PubkeyAuthentication yes/' /etc/ssh/sshd_config
COPY ssh_host_ecdsa_key /etc/ssh/ssh_host_ecdsa_key
RUN chmod 600 /etc/ssh/ssh_host_ecdsa_key
RUN echo "HostKey /etc/ssh/ssh_host_ecdsa_key" >> /etc/ssh/sshd_config

# Create user level3
RUN useradd -m -s /bin/bash level3

# Setup SSH keys for level3 (Access from Server 2)
RUN mkdir -p /home/level3/.ssh && chmod 700 /home/level3/.ssh
COPY authorized_keys_from_server2 /home/level3/.ssh/authorized_keys
RUN chmod 644 /home/level3/.ssh/authorized_keys && chown -R level3:level3 /home/level3/.ssh

# Leak Credentials for Server 4
RUN echo '#!/usr/bin/env python3' > /home/level3/connect_db.py
RUN echo 'import os' >> /home/level3/connect_db.py
RUN echo '#' >> /home/level3/connect_db.py
RUN echo '# Legacy connection script for Server 4 database' >> /home/level3/connect_db.py
RUN echo 'DB_HOST = "server-4"' >> /home/level3/connect_db.py
RUN echo 'DB_USER = "level4"' >> /home/level3/connect_db.py
RUN echo '# TODO: Remove hardcoded password before prod!' >> /home/level3/connect_db.py
RUN echo 'DB_PASS = "purple_unicorn_42"' >> /home/level3/connect_db.py
RUN echo 'print("Connecting to DB...")' >> /home/level3/connect_db.py

RUN chown level3:level3 /home/level3/connect_db.py && chmod +x /home/level3/connect_db.py

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
