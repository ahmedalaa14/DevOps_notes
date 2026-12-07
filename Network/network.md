# Network Concepts - Interview & Revision Guide
 > A useful content for network concectps https://www.youtube.com/watch?v=ejzVUectnc4
## Table of Contents
1. [OSI Model](#osi-model)
2. [TCP/IP Model](#tcpip-model)
3. [IP Addressing & Subnetting](#ip-addressing--subnetting)
4. [Protocols](#protocols)
5. [Network Devices](#network-devices)
6. [DNS](#dns)
7. [Load Balancing](#load-balancing)
8. [VPN](#vpn)
9. [Security Concepts](#security-concepts)
10. [Common Commands](#common-commands)
11. [Troubleshooting](#troubleshooting)
12. [Interview Questions](#interview-questions)

---

## OSI Model

The **Open Systems Interconnection (OSI)** model is a conceptual framework with 7 layers:

| Layer | Name | Function | Examples |
|-------|------|----------|----------|
| 7 | Application | User interface, network services | HTTP, HTTPS, FTP, SMTP |
| 6 | Presentation | Data encryption, compression, translation | SSL/TLS, JPEG, GIF |
| 5 | Session | Session management, dialog control | NetBIOS, RPC, SQL |
| 4 | Transport | End-to-end delivery, error recovery | TCP, UDP |
| 3 | Network | Routing, logical addressing | IP, ICMP, OSPF, BGP |
| 2 | Data Link | Frame formatting, error detection | Ethernet, Wi-Fi, PPP |
| 1 | Physical | Electrical signals, cables | Cables, Hubs, Repeaters |

### Key Points:
- **Data flow**: Application → Physical (sending), Physical → Application (receiving)
- **Encapsulation**: Each layer adds its own header
- **De-encapsulation**: Each layer removes its header

---

## TCP/IP Model

The **TCP/IP model** has 4 layers, mapping to OSI:

| TCP/IP Layer | OSI Equivalent | Protocols |
|--------------|----------------|-----------|
| Application | Application, Presentation, Session | HTTP, FTP, SMTP, DNS |
| Transport | Transport | TCP, UDP |
| Internet | Network | IP, ICMP, ARP |
| Network Access | Data Link, Physical | Ethernet, Wi-Fi |

### TCP vs UDP

| Feature | TCP | UDP |
|---------|-----|-----|
| Connection | Connection-oriented | Connectionless |
| Reliability | Reliable (guaranteed delivery) | Unreliable (best effort) |
| Speed | Slower | Faster |
| Header Size | 20 bytes | 8 bytes |
| Use Cases | Web browsing, email, file transfer | Streaming, gaming, DNS |

---

## IP Addressing & Subnetting

### IPv4 Addressing

**Format**: `192.168.1.1` (32-bit address)

#### Classes:
| Class | Range | Default Subnet Mask | Use |
|-------|-------|-------------------|-----|
| A | 1-126 | 255.0.0.0 (/8) | Large networks |
| B | 128-191 | 255.255.0.0 (/16) | Medium networks |
| C | 192-223 | 255.255.255.0 (/24) | Small networks |

#### Private IP Ranges:
- **Class A**: 10.0.0.0 - 10.255.255.255
- **Class B**: 172.16.0.0 - 172.31.255.255  
- **Class C**: 192.168.0.0 - 192.168.255.255

### Subnetting

**CIDR Notation**: `192.168.1.0/24` (24 bits for network, 8 bits for hosts)

#### Subnet Mask Cheat Sheet:
```
/24 = 255.255.255.0   (256 hosts)
/25 = 255.255.255.128 (128 hosts)
/26 = 255.255.255.192 (64 hosts)
/27 = 255.255.255.224 (32 hosts)
/28 = 255.255.255.240 (16 hosts)
/29 = 255.255.255.248 (8 hosts)
/30 = 255.255.255.252 (4 hosts)
```

#### Subnetting Steps:
1. **Determine requirements**: Number of subnets and hosts needed
2. **Calculate subnet bits**: log₂(required subnets)
3. **Calculate host bits**: log₂(required hosts + 2)
4. **Create subnet mask**: Default mask + subnet bits
5. **Calculate network addresses**: Increment by subnet size

### IPv6 Addressing

**Format**: `2001:0db8:85a3:0000:0000:8a2e:0370:7334`

#### Features:
- 128-bit address space
- No NAT required
- Built-in security (IPSec)
- Auto-configuration capabilities

---

## Protocols

### HTTP/HTTPS
- **HTTP**: Hypertext Transfer Protocol (Port 80)
- **HTTPS**: HTTP Secure (Port 443)
- **Methods**: GET, POST, PUT, DELETE, PATCH, HEAD, OPTIONS

#### Status Codes:
```
1xx - Informational
2xx - Success (200 OK, 201 Created)
3xx - Redirection (301 Moved, 302 Found)
4xx - Client Error (400 Bad Request, 401 Unauthorized, 404 Not Found)
5xx - Server Error (500 Internal Server Error, 502 Bad Gateway)
```

### SMTP/POP3/IMAP
- **SMTP**: Simple Mail Transfer Protocol (Port 25, 587, 465)
- **POP3**: Post Office Protocol v3 (Port 110, 995)
- **IMAP**: Internet Message Access Protocol (Port 143, 993)

### FTP/SFTP
- **FTP**: File Transfer Protocol (Port 20, 21)
- **SFTP**: SSH File Transfer Protocol (Port 22)

### DHCP
- **Purpose**: Automatic IP configuration
- **Process**: DORA (Discover, Offer, Request, Acknowledge)
- **Lease Time**: Duration IP is assigned

---

## Network Devices

### Router
- **Function**: Routes packets between networks
- **Layer**: Network (Layer 3)
- **Features**: NAT, firewall, DHCP

### Switch
- **Function**: Connects devices in a LAN
- **Layer**: Data Link (Layer 2)
- **Types**: Managed, Unmanaged

### Hub vs Switch
| Feature | Hub | Switch |
|---------|-----|--------|
| Collision Domain | Shared | Per port |
| Bandwidth | Shared | Dedicated |
| Duplex | Half-duplex | Full-duplex |
| Security | Low | Higher |

### Firewall
- **Types**: Packet filtering, Stateful, Application-level
- **Rules**: Allow/Deny based on IP, Port, Protocol

### Load Balancer
- **Purpose**: Distribute traffic across servers
- **Types**: Layer 4 (Transport), Layer 7 (Application)

---

## DNS

### DNS Hierarchy
```
Root (.) → TLD (.com) → Domain (example.com) → Subdomain (www.example.com)
```

### Record Types
| Type | Purpose | Example |
|------|---------|---------|
| A | IPv4 address | example.com → 192.0.2.1 |
| AAAA | IPv6 address | example.com → 2001:db8::1 |
| CNAME | Canonical name (alias) | www → example.com |
| MX | Mail exchange | example.com → mail.example.com |
| NS | Name server | example.com → ns1.example.com |
| TXT | Text records | SPF, DKIM, verification |

### DNS Resolution Process
1. **Browser cache** → **OS cache** → **Router cache**
2. **ISP DNS** → **Root servers** → **TLD servers**
3. **Authoritative servers** → **Response back**

---

## Load Balancing

### Types
1. **Layer 4 (Transport Layer)**
   - Routes based on IP and port
   - Faster, less resource-intensive

2. **Layer 7 (Application Layer)**
   - Routes based on content (URL, headers)
   - More intelligent, resource-intensive

### Algorithms
- **Round Robin**: Requests distributed sequentially
- **Least Connections**: Route to server with fewest active connections
- **Weighted Round Robin**: Assign weights based on server capacity
- **IP Hash**: Route based on client IP hash

### Health Checks
- **HTTP/HTTPS**: Check response codes
- **TCP**: Check port connectivity
- **Custom**: Application-specific checks

---

## VPN

### Types
1. **Site-to-Site**: Connect entire networks
2. **Remote Access**: Individual user connections

### Protocols
- **IPSec**: Internet Protocol Security
- **L2TP**: Layer 2 Tunneling Protocol
- **OpenVPN**: Open-source SSL/TLS-based
- **WireGuard**: Modern, lightweight protocol

### Benefits
- **Security**: Encrypted communications
- **Privacy**: Hide IP address and location
- **Access**: Bypass geo-restrictions

---

## Security Concepts

### SSL/TLS
- **Purpose**: Secure communication over networks
- **Handshake Process**: 
  1. Client Hello
  2. Server Hello + Certificate
  3. Key exchange
  4. Encrypted communication

### Certificates
- **Types**: Domain validated, Organization validated, Extended validation
- **Chain**: Root CA → Intermediate CA → End-entity certificate

### Common Attacks
- **DDoS**: Distributed Denial of Service
- **Man-in-the-Middle**: Intercepting communications
- **DNS Spoofing**: Redirecting DNS queries
- **ARP Spoofing**: Associating attacker's MAC with victim's IP

---

## Common Commands

### Network Diagnostics
```bash
# Check connectivity
ping google.com
ping -c 4 8.8.8.8

# Trace route
traceroute google.com
tracepath google.com

# DNS lookup
nslookup google.com
dig google.com
dig @8.8.8.8 google.com MX

# Network statistics
netstat -tuln
ss -tuln

# Network interfaces
ip addr show
ifconfig

# Routing table
ip route show
route -n

# ARP table
arp -a
ip neigh show
```

### Port Scanning
```bash
# Check open ports
nmap -sn 192.168.1.0/24  # Network scan
nmap -p 80,443 example.com  # Port scan
telnet example.com 80

# Check listening ports
netstat -tuln | grep :80
ss -tuln | grep :80
```

### Network Testing
```bash
# Bandwidth testing
iperf3 -s  # Server
iperf3 -c server_ip  # Client

# HTTP testing
curl -I http://example.com
wget --spider http://example.com
```

---

## Troubleshooting

### Network Connectivity Issues

#### Step-by-Step Approach:
1. **Physical Layer**
   - Check cables, lights, power
   - `ethtool eth0` - Check link status

2. **Data Link Layer**
   - Check switch configuration
   - `ip link show` - Interface status

3. **Network Layer**
   - Check IP configuration
   - `ip addr show`
   - `ping default_gateway`

4. **Transport Layer**
   - Check port connectivity
   - `telnet host port`
   - `netstat -tuln`

5. **Application Layer**
   - Check service status
   - Application logs
   - Firewall rules

### Common Issues & Solutions

| Problem | Symptoms | Solutions |
|---------|----------|-----------|
| No Internet | Can't reach external sites | Check DNS, gateway, ISP |
| Slow Network | High latency, low throughput | Check bandwidth, congestion |
| DNS Issues | Can ping IP but not hostname | Check DNS servers, /etc/hosts |
| Port Blocked | Connection refused/timeout | Check firewall, service status |

---

## Interview Questions

### Basic Questions

1. **Explain the OSI model and its layers.**
   - 7 layers: Physical, Data Link, Network, Transport, Session, Presentation, Application
   - Each layer has specific functions and protocols

2. **What's the difference between TCP and UDP?**
   - TCP: Connection-oriented, reliable, slower
   - UDP: Connectionless, unreliable, faster

3. **What is subnetting and why is it used?**
   - Dividing a network into smaller subnetworks
   - Benefits: Better performance, security, organization

4. **How does DHCP work?**
   - DORA process: Discover, Offer, Request, Acknowledge
   - Automatically assigns IP configurations

5. **Explain DNS resolution process.**
   - Browser → OS → Router → ISP → Root → TLD → Authoritative server

### Intermediate Questions

6. **What's the difference between a hub and a switch?**
   - Hub: Shared collision domain, half-duplex
   - Switch: Separate collision domains, full-duplex

7. **Explain NAT and its types.**
   - Network Address Translation
   - Types: Static, Dynamic, PAT (Port Address Translation)

8. **What is a VLAN and its benefits?**
   - Virtual Local Area Network
   - Benefits: Security, performance, management

9. **How does load balancing work?**
   - Distributes traffic across multiple servers
   - Algorithms: Round-robin, least connections, weighted

10. **Explain SSL/TLS handshake process.**
    - Client Hello → Server Hello → Certificate exchange → Key exchange → Secure communication

### Advanced Questions

11. **What's the difference between Layer 4 and Layer 7 load balancing?**
    - Layer 4: Transport layer (IP, port)
    - Layer 7: Application layer (content-based)

12. **Explain BGP and its use cases.**
    - Border Gateway Protocol
    - Used for routing between autonomous systems on the internet

13. **What are the differences between IPv4 and IPv6?**
    - IPv4: 32-bit, limited addresses, NAT required
    - IPv6: 128-bit, abundant addresses, built-in security

14. **How would you troubleshoot network connectivity issues?**
    - Follow OSI model: Physical → Data Link → Network → Transport → Application
    - Use tools: ping, traceroute, netstat, tcpdump

15. **Explain CDN and its benefits.**
    - Content Delivery Network
    - Benefits: Faster content delivery, reduced latency, improved performance

---

## Quick Reference

### Port Numbers
```
20/21 - FTP
22 - SSH/SFTP
23 - Telnet
25 - SMTP
53 - DNS
67/68 - DHCP
80 - HTTP
110 - POP3
143 - IMAP
443 - HTTPS
993 - IMAPS
995 - POP3S
```

### Subnet Calculations
```
Hosts = 2^(host bits) - 2
Subnets = 2^(subnet bits)
Network increment = 2^(host bits)
```

### Common Network Ranges
```
Loopback: 127.0.0.0/8
Link-local: 169.254.0.0/16
Private Class A: 10.0.0.0/8
Private Class B: 172.16.0.0/12
Private Class C: 192.168.0.0/16
Multicast: 224.0.0.0/4
```

---

### Online Tools
- Wireshark for packet analysis
- Nmap for network scanning
- Speedtest.net for bandwidth testing
- whatsmyip.com for public IP checking

---

## VLAN (Virtual Local Area Network)

A VLAN is a logical grouping of network devices that appear to be on the same LAN regardless of their physical location. VLANs allow network administrators to segment networks without requiring a separate physical infrastructure.

### Key Benefits of VLANs:
1. **Security**
   - Isolate sensitive systems
   - Control broadcast traffic
   - Reduce security vulnerabilities

2. **Performance**
   - Reduce broadcast domains
   - Better bandwidth utilization
   - Lower latency for internal VLAN traffic

3. **Management**
   - Logical grouping by function/department
   - Easier network administration
   - Simplified project/application isolation

### VLAN Types:
1. **Port-based VLAN**
   - Assigns ports to specific VLANs
   - Most common and simple implementation

2. **Protocol-based VLAN**
   - Groups based on protocol type
   - Example: Separate VLANs for IPv4 and IPv6

3. **MAC-based VLAN**
   - Groups based on MAC addresses
   - Useful for device-specific segregation

### VLAN Trunking
- Allows multiple VLANs to share a single physical link
- Uses 802.1Q tagging to identify VLAN membership
- Essential for inter-switch VLAN communication

## NAT (Network Address Translation)

NAT is a process of modifying network address information in packet headers while in transit across a routing device. It's primarily used to enable private networks to communicate with the internet while using a limited number of public IP addresses.

### Types of NAT:

1. **Static NAT**
   - One-to-one mapping between private and public IP
   - Each internal IP has a dedicated public IP
   - Used for servers that need consistent external access
   ```
   Internal IP: 192.168.1.10 ↔ Public IP: 203.0.113.5 (fixed)
   ```

2. **Dynamic NAT**
   - Many-to-many mapping from a pool of IPs
   - Internal IPs are mapped to first available public IP
   - Used when you have multiple public IPs but fewer than internal hosts
   ```
   Internal IPs → Pool of Public IPs [203.0.113.1 - 203.0.113.10]
   ```

3. **PAT (Port Address Translation) / NAT Overload**
   - Many-to-one mapping using ports
   - Most common type used in home/office routers
   - Multiple internal IPs share a single public IP
   ```
   192.168.1.10:1234 → 203.0.113.1:5678
   192.168.1.11:1234 → 203.0.113.1:5679
   ```

### NAT Advantages:
1. **Conservation of public IPv4 addresses**
2. **Enhanced security by hiding internal network structure**
3. **Flexibility in changing internal network without external impact**

### NAT Disadvantages:
1. **Added latency due to translation overhead**
2. **Complications with certain protocols (like VoIP)**
3. **End-to-end connectivity issues**

### Common NAT Use Cases:
1. **Home/Office Networks**
   - Single public IP for multiple devices
   
2. **Multi-site Organizations**
   - Prevent IP conflicts between merged networks
   
3. **Cloud Migrations**
   - Resolve IP conflicts between on-prem and cloud

---

