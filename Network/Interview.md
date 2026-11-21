# 50 Networking Interview Questions for a Junior DevOps Engineer

> A practical interview-preparation guide covering networking fundamentals, Linux, Docker, Kubernetes, and cloud networking.

## Table of Contents

- [Networking Fundamentals](#networking-fundamentals)
- [TCP, UDP, and Ports](#tcp-udp-and-ports)
- [Core Network Services](#core-network-services)
- [Routing, Switching, and Security](#routing-switching-and-security)
- [Linux Networking and Troubleshooting](#linux-networking-and-troubleshooting)
- [DevOps, Docker, Kubernetes, and Cloud](#devops-docker-kubernetes-and-cloud)
- [Useful Linux Networking Commands](#useful-linux-networking-commands)

---

# Networking Fundamentals

## Networking Fundamentals

1. What is a computer network?
A network is a group of connected devices that communicate and share data or resources using agreed protocols.
2. What is the difference between a LAN, WAN, and MAN?
- LAN: Covers a small area such as an office or home.
- MAN: Covers a city or metropolitan area.
- WAN: Connects networks over large geographical distances; the Internet is the best-known example.
3. What is the OSI model?
The OSI model describes network communication in seven layers:
1. Physical
2. Data Link
3. Network
4. Transport
5. Session
6. Presentation
7. Application
It helps engineers understand where a communication problem may occur.
4. What is the TCP/IP model?
It is the practical networking model used by the Internet. Its four layers are Link, Internet, Transport, and Application. It groups some OSI layers together.
5. What is the difference between a hub, switch, and router?
- Hub: Repeats incoming data to all ports.
- Switch: Forwards frames within a LAN using MAC addresses.
- Router: Forwards packets between different IP networks.
6. What is an IP address?
An IP address is a logical address assigned to an interface so devices can identify and communicate with each other over an IP network.
7. What is the difference between IPv4 and IPv6?
IPv4 uses 32-bit addresses, commonly written in dotted decimal (for example, 192.168.1.10). IPv6 uses 128-bit hexadecimal addresses and provides a vastly larger address space.
8. What is a public IP versus a private IP?
A public IP is globally routable on the Internet. A private IP is used inside private networks and is not directly routed across the public Internet. Private IPv4 ranges include 10.0.0.0/8, 172.16.0.0/12, and 192.168.0.0/16.
9. What is a subnet mask?
A subnet mask identifies which bits of an IPv4 address represent the network portion and which represent the host portion. For example, 255.255.255.0 is /24.
10. What is CIDR notation?
CIDR expresses the network prefix length after a slash. For example, 192.168.1.0/24 means the first 24 bits identify the network.

# TCP, UDP, and Ports

## TCP, UDP, and Ports

11. What is the difference between TCP and UDP?
TCP is connection-oriented and provides ordered, reliable delivery with retransmission. UDP is connectionless and has lower overhead, but does not guarantee delivery or ordering.
12. What is the TCP three-way handshake?
TCP establishes a connection using SYN → SYN-ACK → ACK. This synchronizes sequence numbers and confirms that both endpoints can communicate.
13. What is the TCP four-way termination?
A TCP connection is typically closed using FIN and ACK exchanges in both directions. Each side independently closes its sending direction.
14. What is a port?
A port is a transport-layer number that identifies an application or service on a host. IP identifies the host/interface; the port helps identify the destination service.
15. What are some important ports a DevOps engineer should know?
- SSH: 22
- DNS: 53 (UDP and TCP)
- DHCP: 67/68 (UDP)
- HTTP: 80
- HTTPS: 443
- SMTP: 25
- NTP: 123 (UDP)
- LDAP: 389
- SMB: 445
- MySQL: 3306
- PostgreSQL: 5432
- Redis: 6379
- Kubernetes API server: 6443
16. What is a socket?
A socket is a communication endpoint, commonly identified by protocol, IP address, and port. A TCP connection is identified by the source and destination IPs and ports plus the protocol.
17. What is MTU?
Maximum Transmission Unit is the largest packet payload a network interface can send in one frame without fragmentation at that layer. A common Ethernet MTU is 1500 bytes.

# Core Network Services

## Core Network Services

18. What is DNS?
The Domain Name System translates domain names such as example.com into IP addresses and provides other records used by network services.
19. What happens when you type a URL into a browser?
At a high level, the browser resolves the domain through DNS, establishes a TCP connection (and usually a TLS session for HTTPS), sends an HTTP request, receives a response, and renders the content. Caching and connection reuse may change the exact sequence.
20. What are common DNS record types?
- A: Name to IPv4 address
- AAAA: Name to IPv6 address
- CNAME: Alias to another name
- MX: Mail exchanger
- TXT: Text data, often used for verification and email security
- NS: Authoritative name servers
- PTR: Reverse lookup
21. What is DHCP?
Dynamic Host Configuration Protocol automatically provides clients with network settings such as an IP address, subnet mask, default gateway, and DNS servers.
22. What is the DHCP DORA process?
DORA stands for Discover, Offer, Request, Acknowledge. It describes the common four-step process through which a client obtains a DHCP lease.
23. What is ARP?
Address Resolution Protocol maps an IPv4 address to a MAC address on the local network. IPv6 uses Neighbor Discovery rather than ARP.
24. What is a default gateway?
A default gateway is the router a host sends packets to when the destination is outside the host's directly connected networks.
25. What is NAT?
Network Address Translation modifies IP address information as packets pass through a router or firewall. It is commonly used to allow private IPv4 hosts to share a public IP.

# Routing, Switching, and Security

## Routing, Switching, and Security

26. What is the difference between a switch and a router at OSI level?
A traditional Layer 2 switch forwards Ethernet frames using MAC addresses. A router operates at Layer 3 and forwards IP packets between networks. Multilayer switches can perform both roles.
27. What is a VLAN?
A Virtual LAN logically separates a Layer 2 network into broadcast domains, even when devices share physical switching infrastructure.
28. What is the difference between access and trunk ports?
An access port normally carries traffic for one VLAN. A trunk port carries traffic for multiple VLANs, commonly using IEEE 802.1Q tags.
29. What is routing?
Routing is the process of selecting a path and forwarding IP packets toward a destination network using a routing table.
30. What is the difference between static and dynamic routing?
Static routes are configured manually. Dynamic routing protocols such as OSPF and BGP exchange route information and adapt to topology changes.
31. What is a firewall?
A firewall enforces traffic rules based on attributes such as source/destination IP, port, protocol, and connection state. It can allow or deny network traffic.
32. What is the difference between stateful and stateless firewalls?
A stateful firewall tracks connection state and can allow related return traffic automatically. A stateless firewall evaluates each packet independently against its rules.
33. What is the difference between HTTP and HTTPS?
HTTP transfers web data without transport encryption by itself. HTTPS is HTTP protected by TLS, providing encryption, integrity, and server authentication.
34. What is SSL/TLS?
TLS is a cryptographic protocol that secures communications. It authenticates the server using certificates and negotiates keys to encrypt application data. SSL is obsolete and should not be used.
35. What is a load balancer?
A load balancer distributes incoming requests across multiple backend servers to improve availability, scalability, and performance. It may operate at Layer 4 or Layer 7.

# Linux Networking and Troubleshooting

## Linux Networking and Troubleshooting

36. How do you check the IP address on Linux?
Use ip addr or ip a. The older ifconfig command may not be installed by default.
37. How do you check the routing table on Linux?
Use ip route or ip route show. The output includes connected routes and often the default gateway.
38. How do you test connectivity to another host?
Use ping to test ICMP reachability, while remembering that firewalls may block ICMP. Use traceroute or tracepath to inspect the path, and curl to test an application endpoint.
39. How do you check whether a port is listening on Linux?
Use ss -tulnp (often with sudo to see process details). You can also test a remote TCP port with nc -vz host port.
40. How do you troubleshoot a DNS issue?
Check name resolution with dig domain.com, nslookup domain.com, or getent hosts domain.com. Verify configured DNS servers, resolver settings, and whether the issue affects one name or all names.
41. What is the difference between ping, traceroute, and curl?
- ping tests ICMP reachability and round-trip time.
- traceroute/`tracepath` shows intermediate hops toward a destination.
- curl tests an application protocol such as HTTP/HTTPS and displays the response.
42. How would you troubleshoot a server that is unreachable?
Check the interface and IP configuration, subnet and gateway, routing table, DNS resolution, local firewall/security rules, remote firewall rules, listening service, and network path. Test layer by layer rather than assuming it is a DNS problem.

# DevOps, Docker, Kubernetes, and Cloud

## DevOps, Docker, Kubernetes, and Cloud

43. How does Docker networking work?
Docker provides network drivers such as bridge, host, and overlay. Containers on the same user-defined bridge network can usually communicate by container name, while published ports expose container services to the host or external clients.
44. What is the difference between bridge, host, and overlay Docker networks?
- Bridge: Isolated network on a single Docker host; commonly used for standalone containers.
- Host: Container shares the host network namespace.
- Overlay: Connects containers across multiple Docker hosts, commonly in swarm environments.
45. What is port mapping in Docker?
Port mapping publishes a container port on the host, for example -p 8080:80, where host port 8080 forwards to container port 80.
46. How does Kubernetes networking work at a high level?
Each Pod receives its own IP address, and Pods are expected to communicate across nodes without NAT in the standard model. Services provide stable virtual endpoints for reaching a set of Pods.
47. What is the difference between a Kubernetes Pod, Service, and Ingress?
- Pod: Smallest deployable unit, containing one or more containers.
- Service: Stable virtual IP/DNS name and load distribution to selected Pods.
- Ingress: HTTP/HTTPS routing rules from outside the cluster to Services, implemented by an Ingress controller.
48. What is a NetworkPolicy in Kubernetes?
A NetworkPolicy defines allowed ingress and/or egress traffic for selected Pods. It only has an effect when the cluster's network plugin supports NetworkPolicy enforcement.
49. What are a VPC, subnet, route table, and security group in AWS?
- VPC: Logically isolated virtual network.
- Subnet: IP range inside a VPC, associated with an Availability Zone.
- Route table: Rules that determine where subnet traffic is directed.
- Security group: Stateful virtual firewall attached to resources such as network interfaces.
50. A web application is down. How would you troubleshoot it as a DevOps engineer?
Start from the user-facing symptom and work inward: verify DNS resolution, test the endpoint with curl, inspect load-balancer health, security rules and routes, confirm the server is reachable and the expected port is listening, then check application logs, dependencies, and resource usage. Change one thing at a time and verify the result.

# Useful Linux Networking Commands

## Useful Linux Networking Commands

| Command | Purpose |
| --- | --- |
| `ip addr` | Show IP addresses and interfaces |
| `ip route` | Show routing table |
| `ping host` | Test ICMP reachability |
| `traceroute host` / `tracepath host` | Inspect network path |
| `dig domain.com` | Query DNS |
| `nslookup domain.com` | Query DNS |
| `ss -tulnp` | Show listening sockets |
| `curl -v https://example.com` | Debug HTTP/HTTPS |
| `nc -vz host 443` | Test TCP port connectivity |
| `tcpdump -i eth0` | Capture packets on an interface |
| `ip neigh` | Show neighbor (ARP/NDP) table |