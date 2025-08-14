# Docker Container Instructions

To build and run the CTF container:

```
# Build the Docker image
docker build -t ctf-challenge .

# Run the container with privileged access (needed for iptables and knockd)
docker run -d --privileged --name ctf-container -p 21:21 -p 13337:13337 -p 31337:31337 -p 1001:1001 -p 1002:1002 -p 1003:1003 -p 22:22 ctf-challenge

# Get the container's IP address
docker inspect ctf-container | grep IPAddress
```
