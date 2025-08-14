# CTF Challenge: Administrator Guide

This guide provides complete setup and management instructions for the Network Reconnaissance CTF challenge.

## Quick Start

### Prerequisites

- Docker installed and running
- Root/administrator privileges (required for container networking and iptables)
- At least 1GB free disk space
- Network access for participants to reach the container

### Build and Deploy

1. **Clone/Download all files** to a single directory:
   ```
   ctf-challenge/
   ├── Dockerfile
   ├── vsftpd.conf
   ├── knockd.conf
   ├── index.html
   ├── start.sh
   ├── README_USER.md
   └── README_ADMIN.md
   ```

2. **Build the Docker image**:
   ```bash
   cd ctf-challenge/
   docker build -t ctf-challenge .
   ```

3. **Run the container**:
   ```bash
   docker run -d --privileged --name ctf-container \
     -p 21:21 -p 13337:13337 -p 31337:31337 \
     -p 1001:1001 -p 1002:1002 -p 1003:1003 -p 22:22 \
     ctf-challenge
   ```

4. **Get the target IP** for participants:
   ```bash
   # For external access (Docker host IP)
   hostname -I
   
   # For internal Docker network access
   docker inspect ctf-container | grep '"IPAddress"' | head -1
   ```

## Flag Solutions & Verification

### Flag 1: The Welcoming Banner
- **Location**: Service banner on port 13337
- **Flag**: `flag{nmap_banner_grab}`
- **Discovery Method**:
  ```bash
  nmap -sV -p 13337 <target_ip>
  # Alternative: nc <target_ip> 13337
  ```

### Flag 2: The Anonymous FTP
- **Location**: `/var/ftp/flag.txt` on anonymous FTP
- **Flag**: `flag{ftp_fun_with_nmap}`
- **Discovery Method**:
  ```bash
  nmap --script ftp-anon -p 21 <target_ip>
  # Alternative: ftp <target_ip> (anonymous login, get flag.txt)
  ```

### Flag 3: The Obscure Web Port
- **Location**: Web page on port 31337
- **Flag**: `flag{obscure_ports_are_fun}`
- **Discovery Method**:
  ```bash
  nmap -p- <target_ip>  # Discover non-standard ports
  curl http://<target_ip>:31337
  ```

### Flag 4: The OS Identification
- **Location**: Container hostname
- **Flag**: `flag-os-detection-is-cool` (embedded in hostname)
- **Discovery Method**:
  ```bash
  nmap -O <target_ip>
  nmap -A <target_ip>
  ```

### Flag 5: The Knock-Knock SSH
- **Location**: SSH MOTD after port knocking
- **Flag**: `flag{knock_knock_whos_there}`
- **Discovery Method**:
  ```bash
  # Port knocking sequence: 1001, 1002, 1003
  nmap -Pn --max-retries 0 -p 1001 <target_ip>
  nmap -Pn --max-retries 0 -p 1002 <target_ip>
  nmap -Pn --max-retries 0 -p 1003 <target_ip>
  
  # SSH should now be accessible
  ssh root@<target_ip>  # Password: ctf_password
  ```

## Container Management

### Starting/Stopping the Challenge

```bash
# Stop the container
docker stop ctf-container

# Start existing container
docker start ctf-container

# Remove container (will need to rebuild)
docker rm ctf-container

# View logs
docker logs ctf-container

# Access container shell (for debugging)
docker exec -it ctf-container /bin/bash
```

### Monitoring Participants

```bash
# Monitor container resource usage
docker stats ctf-container

# View active connections
docker exec ctf-container netstat -tulpn

# Monitor knockd logs
docker exec ctf-container tail -f /var/log/knockd.log

# View iptables rules
docker exec ctf-container iptables -L -n -v
```

## Troubleshooting

### Common Issues

1. **Container won't start**:
   ```bash
   # Check if ports are already in use
   netstat -tulpn | grep -E ':(21|22|1001|1002|1003|13337|31337)'
   
   # Try running without port mapping to test
   docker run -d --privileged --name ctf-test ctf-challenge
   docker exec ctf-test /bin/bash
   ```

2. **Services not accessible**:
   ```bash
   # Verify services are running inside container
   docker exec ctf-container ps aux
   docker exec ctf-container netstat -tulpn
   
   # Check firewall rules
   docker exec ctf-container iptables -L -n
   ```

3. **Port knocking not working**:
   ```bash
   # Check knockd is running
   docker exec ctf-container pgrep knockd
   
   # Manually test iptables rule
   docker exec ctf-container iptables -I INPUT -s <participant_ip> -p tcp --dport 22 -j ACCEPT
   ```

4. **Permission denied errors**:
   - Ensure Docker is run with `--privileged` flag
   - Check host system firewall settings
   - Verify Docker daemon has necessary permissions

### Resetting the Challenge

```bash
# Quick reset (keeps same container)
docker restart ctf-container

# Full reset (rebuilds everything)
docker stop ctf-container
docker rm ctf-container
docker rmi ctf-challenge
docker build -t ctf-challenge .
docker run -d --privileged --name ctf-container \
  -p 21:21 -p 13337:13337 -p 31337:31337 \
  -p 1001:1001 -p 1002:1002 -p 1003:1003 -p 22:22 \
  ctf-challenge
```

## Security Considerations

### Network Isolation

For production CTF events, consider:

```bash
# Create isolated network
docker network create ctf-network --subnet=172.20.0.0/16

# Run container in isolated network
docker run -d --privileged --name ctf-container \
  --network ctf-network \
  -p 21:21 -p 13337:13337 -p 31337:31337 \
  -p 1001:1001 -p 1002:1002 -p 1003:1003 -p 22:22 \
  ctf-challenge
```

### Access Control

- Use firewall rules to restrict access to authorized participants only
- Monitor for suspicious scanning activity
- Set up logging for all connection attempts
- Consider implementing rate limiting for aggressive scanners

## Customization

### Modifying Flags

Edit the following locations to change flags:

1. **Flag 1**: Modify the `socat` command in `start.sh`
2. **Flag 2**: Edit the echo command creating `/var/ftp/flag.txt` in `Dockerfile`
3. **Flag 3**: Update `index.html`
4. **Flag 4**: Change hostname in `Dockerfile` and `start.sh`
5. **Flag 5**: Modify `/etc/motd` creation in `Dockerfile`

### Adding New Challenges

To add additional flags:

1. Install required software in `Dockerfile`
2. Configure services in appropriate config files
3. Add startup commands to `start.sh`
4. Expose necessary ports in `Dockerfile` and docker run command
5. Update firewall rules in `start.sh` if needed

### Scaling for Multiple Teams

```bash
# Create multiple containers with different port ranges
for i in {1..10}; do
  base_port=$((i * 100 + 20000))
  docker run -d --privileged --name ctf-team${i} \
    -p $((base_port + 21)):21 \
    -p $((base_port + 22)):22 \
    -p $((base_port + 37)):13337 \
    -p $((base_port + 1)):1001 \
    -p $((base_port + 2)):1002 \
    -p $((base_port + 3)):1003 \
    -p $((base_port + 37)):31337 \
    ctf-challenge
done
```

## Support & Maintenance

### Logs to Monitor

- Container logs: `docker logs ctf-container`
- SSH attempts: `docker exec ctf-container tail -f /var/log/auth.log`
- FTP access: `docker exec ctf-container tail -f /var/log/vsftpd.log`
- Port knocking: `docker exec ctf-container tail -f /var/log/knockd.log`

### Performance Monitoring

```bash
# Resource usage
docker stats ctf-container

# Connection counts
docker exec ctf-container ss -tuln

# Process monitoring
docker exec ctf-container top
```

---

## Contact & Updates

For issues with this CTF setup, check:
1. Docker daemon status and logs
2. Container health and resource usage
3. Network connectivity and firewall rules
4. Individual service status within the container

Remember to provide participants with the target IP address and the `Readme.md` file for challenge instructions.
