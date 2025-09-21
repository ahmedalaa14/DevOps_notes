# Nginx Documentation

## What is Nginx?
Nginx (pronounced "engine-x") is a powerful open-source web server, reverse proxy server, load balancer, and HTTP cache. It was created by Igor Sysoev and first released in 2004. Known for its high performance, stability, rich feature set, simple configuration, and low resource consumption.

## Key Features
- **Web Server**: Serves static content with high efficiency
- **Reverse Proxy**: Routes requests to appropriate backend servers
- **Load Balancer**: Distributes traffic across multiple servers
- **HTTP Cache**: Caches content to improve performance
- **SSL/TLS Termination**: Handles HTTPS traffic
- **WebSocket Support**: Supports WebSocket connections
- **HTTP/2 Support**: Provides modern HTTP protocol support

## Basic Installation

### Ubuntu/Debian
```bash
sudo apt update
sudo apt install nginx
```

### CentOS/RHEL
```bash
sudo yum install epel-release
sudo yum install nginx
```

## Basic Commands
```bash
# Start Nginx
sudo systemctl start nginx

# Stop Nginx
sudo systemctl stop nginx

# Restart Nginx
sudo systemctl restart nginx

# Reload Configuration
sudo systemctl reload nginx

# Check Status
sudo systemctl status nginx

# Enable at Boot
sudo systemctl enable nginx
```

## Directory Structure
- `/etc/nginx/`: Main configuration directory
- `/etc/nginx/nginx.conf`: Main configuration file
- `/etc/nginx/sites-available/`: Available virtual host configurations
- `/etc/nginx/sites-enabled/`: Enabled virtual host configurations
- `/var/log/nginx/`: Log files location
- `/var/www/html/`: Default web content directory

## Basic Configuration
The main configuration file (`/etc/nginx/nginx.conf`):

```nginx
user www-data;
worker_processes auto;
pid /run/nginx.pid;

events {
    worker_connections 768;
}

http {
    sendfile on;
    tcp_nopush on;
    tcp_nodelay on;
    keepalive_timeout 65;
    types_hash_max_size 2048;

    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    access_log /var/log/nginx/access.log;
    error_log /var/log/nginx/error.log;

    include /etc/nginx/conf.d/*.conf;
    include /etc/nginx/sites-enabled/*;
}
```

## Virtual Host Configuration Example
A basic server block (`/etc/nginx/sites-available/example.com`):

```nginx
server {
    listen 80;
    server_name example.com www.example.com;
    root /var/www/example.com;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php7.4-fpm.sock;
    }

    location ~ /\.ht {
        deny all;
    }
}
```

## Common Use Cases

### Static Content Server
```nginx
server {
    listen 80;
    server_name static.example.com;
    root /var/www/static;

    location / {
        try_files $uri $uri/ =404;
    }

    # Enable gzip compression
    gzip on;
    gzip_types text/plain text/css application/javascript;
}
```

### Reverse Proxy
```nginx
server {
    listen 80;
    server_name proxy.example.com;

    location / {
        proxy_pass http://backend_server;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### Load Balancer
```nginx
upstream backend {
    server backend1.example.com:8080;
    server backend2.example.com:8080;
    server backend3.example.com:8080;
}

server {
    listen 80;
    server_name loadbalancer.example.com;

    location / {
        proxy_pass http://backend;
    }
}
```

## Security Best Practices
1. **Hide Server Version**
```nginx
server_tokens off;
```

2. **Enable HTTPS**
```nginx
server {
    listen 443 ssl;
    ssl_certificate /path/to/cert.pem;
    ssl_certificate_key /path/to/private.key;
    ssl_protocols TLSv1.2 TLSv1.3;
}
```

3. **Configure Security Headers**
```nginx
add_header X-Frame-Options "SAMEORIGIN";
add_header X-XSS-Protection "1; mode=block";
add_header X-Content-Type-Options "nosniff";
```

## Performance Tuning

### Worker Processes
```nginx
worker_processes auto;
```

### Worker Connections
```nginx
events {
    worker_connections 1024;
}
```

### Buffer Size Optimization
```nginx
client_body_buffer_size 10K;
client_header_buffer_size 1k;
client_max_body_size 8m;
large_client_header_buffers 2 1k;
```

### Caching
```nginx
location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
    expires 30d;
    add_header Cache-Control "public, no-transform";
}
```

## Monitoring and Troubleshooting
- Check error logs: `tail -f /var/log/nginx/error.log`
- Check access logs: `tail -f /var/log/nginx/access.log`
- Test configuration: `nginx -t`
- Check running processes: `ps aux | grep nginx`

## References
- [Official Nginx Documentation](https://nginx.org/en/docs/)
- [Nginx Wiki](https://www.nginx.com/resources/wiki/)
- [Digital Ocean Nginx Tutorials](https://www.digitalocean.com/community/tags/nginx)