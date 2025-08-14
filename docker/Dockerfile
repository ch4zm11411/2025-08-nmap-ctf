FROM ubuntu:22.04

# Set hostname for Flag 4
ENV HOSTNAME=flag-os-detection-is-cool

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists and install required packages
RUN apt-get update && apt-get install -y \
    socat \
    vsftpd \
    knockd \
    openssh-server \
    python3 \
    iptables \
    net-tools \
    procps \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create necessary directories
RUN mkdir -p /var/ftp \
    && mkdir -p /var/www/html \
    && mkdir -p /var/run/sshd \
    && mkdir -p /etc/knockd

# Set up FTP directory and flag (Flag 2)
RUN echo "flag{ftp_fun_with_nmap}" > /var/ftp/flag.txt \
    && chmod 644 /var/ftp/flag.txt \
    && chown ftp:ftp /var/ftp/flag.txt

# Set up web directory and flag (Flag 3)
COPY index.html /var/www/html/index.html

# Configure SSH for Flag 5
RUN echo 'root:ctf_password' | chpasswd \
    && echo "flag{knock_knock_whos_there}" > /etc/motd \
    && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Copy configuration files
COPY vsftpd.conf /etc/vsftpd.conf
COPY knockd.conf /etc/knockd.conf

# Copy and make the start script executable
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Expose the ports we want to be accessible
EXPOSE 13337 21 31337

# Set the hostname
RUN echo "flag-openbracket-os-detection-is-cool-closebracket" > /etc/hostname

# Set the entrypoint
ENTRYPOINT ["/start.sh"]
