# Test network connectivity for Docker containers
docker run --rm busybox ping -c 4 google.com
docker run --rm busybox nslookup google.com
docker run --rm busybox wget -qO- http://example.com
docker run --rm busybox curl -I http://example.com
docker network inspect bridge
docker network inspect host
docker network inspect none