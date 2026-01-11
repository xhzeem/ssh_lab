FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y openssh-server sudo vim && rm -rf /var/lib/apt/lists/*

# Setup SSH
RUN mkdir /var/run/sshd
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Create user level4
RUN useradd -m -s /bin/bash level4
RUN echo "level4:purple_unicorn_42" | chpasswd

# Setup Privilege Escalation Vulnerability (sudo vim)
RUN echo "level4 ALL=(root) NOPASSWD: /usr/bin/vim" >> /etc/sudoers

# Setup Flag
RUN echo "FLAG{ROOT_ACCESS_GRANTED_MASTER_HACKER}" > /root/flag.txt
RUN chmod 400 /root/flag.txt

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
