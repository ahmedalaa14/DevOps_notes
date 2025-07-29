# AWS Solutions Architect Notes

---

## Table of Contents

- [AWS Fundamentals](#aws-fundamentals)
- [Identity and Access Management (IAM)](#identity-and-access-management-iam)
- [Compute Services](#compute-services)
- [Storage Services](#storage-services)
- [Database Services](#database-services)
- [Networking & Content Delivery](#networking--content-delivery)
- [Security & Compliance](#security--compliance)
- [Monitoring & Management](#monitoring--management)
- [Application Integration](#application-integration)
- [Analytics](#analytics)
- [Machine Learning](#machine-learning)
- [Cost Management](#cost-management)
- [Well-Architected Framework](#well-architected-framework)
- [Disaster Recovery](#disaster-recovery)
- [Migration Strategies](#migration-strategies)
- [Best Practices](#best-practices)

---

## AWS Fundamentals

### Global Infrastructure
- **Regions:** Geographic areas with multiple Availability Zones
- **Availability Zones (AZs):** Isolated data centers within a region
- **Edge Locations:** Content delivery network (CDN) endpoints
- **Local Zones:** Extensions of AWS regions for ultra-low latency

### AWS Management
- **AWS Management Console:** Web-based interface
- **AWS CLI:** Command-line interface
- **AWS SDKs:** Software development kits for various languages
- **AWS CloudFormation:** Infrastructure as Code
- **AWS CDK:** Cloud Development Kit

---

## Identity and Access Management (IAM)

### Core Components
- **Users:** Individual identities
- **Groups:** Collections of users
- **Roles:** Temporary credentials for services/applications
- **Policies:** JSON documents defining permissions

### Best Practices
- **Principle of Least Privilege:** Grant minimum required permissions
- **Use Roles instead of Users:** For applications and services
- **Enable MFA:** Multi-Factor Authentication for enhanced security
- **Regular Access Reviews:** Audit and rotate credentials

### IAM Policy Example
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject"
      ],
      "Resource": "arn:aws:s3:::my-bucket/*"
    }
  ]
}
```

---

## Compute Services

### Amazon EC2 (Elastic Compute Cloud)
- **Instance Types:** General Purpose, Compute Optimized, Memory Optimized, Storage Optimized
- **Purchasing Options:** 
  - On-Demand: Pay per hour/second
  - Reserved: 1-3 year commitments with discounts
  - Spot: Bid for unused capacity
  - Dedicated: Physical servers for compliance

### Auto Scaling
- **Auto Scaling Groups:** Automatically adjust capacity
- **Launch Templates:** Define instance configuration
- **Scaling Policies:** Target tracking, step, simple

### Elastic Load Balancing (ELB)
- **Application Load Balancer (ALB):** Layer 7, HTTP/HTTPS
- **Network Load Balancer (NLB):** Layer 4, TCP/UDP
- **Classic Load Balancer:** Legacy, Layer 4 & 7

### AWS Lambda
- **Serverless Computing:** Event-driven, pay-per-execution
- **Triggers:** API Gateway, S3, DynamoDB, CloudWatch Events
- **Languages:** Python, Node.js, Java, C#, Go, Ruby

### Amazon ECS & EKS
- **ECS:** Elastic Container Service (Docker containers)
- **EKS:** Elastic Kubernetes Service (Managed Kubernetes)
- **Fargate:** Serverless container platform

---

## Storage Services

### Amazon S3 (Simple Storage Service)
- **Storage Classes:**
  - Standard: Frequently accessed data
  - IA (Infrequent Access): Less frequent access
  - Glacier: Long-term archival
  - Glacier Deep Archive: Lowest cost archival

### Amazon EBS (Elastic Block Store)
- **Volume Types:**
  - gp3/gp2: General Purpose SSD
  - io2/io1: Provisioned IOPS SSD
  - st1: Throughput Optimized HDD
  - sc1: Cold HDD

### Amazon EFS (Elastic File System)
- **Shared File Storage:** Multiple EC2 instances
- **Performance Modes:** General Purpose, Max I/O
- **Throughput Modes:** Provisioned, Bursting

### AWS Storage Gateway
- **File Gateway:** NFS/SMB access to S3
- **Volume Gateway:** iSCSI block storage
- **Tape Gateway:** Virtual Tape Library (VTL)

---

## Database Services

### Amazon RDS (Relational Database Service)
- **Engines:** MySQL, PostgreSQL, MariaDB, Oracle, SQL Server, Aurora
- **Features:** Multi-AZ, Read Replicas, Automated Backups
- **Aurora:** MySQL/PostgreSQL compatible, serverless option

### Amazon DynamoDB
- **NoSQL Database:** Key-value and document
- **Features:** Auto-scaling, Global Tables, DynamoDB Streams
- **Performance:** Single-digit millisecond latency

### Amazon ElastiCache
- **In-Memory Caching:** Redis and Memcached
- **Use Cases:** Session storage, real-time analytics

### Amazon Redshift
- **Data Warehouse:** Petabyte-scale analytics
- **Features:** Columnar storage, compression, parallel processing

---

## Networking & Content Delivery

### Amazon VPC (Virtual Private Cloud)
- **Subnets:** Public and Private
- **Route Tables:** Define traffic routing
- **Internet Gateway:** Internet access for public subnets
- **NAT Gateway/Instance:** Internet access for private subnets

### AWS Direct Connect
- **Dedicated Network Connection:** On-premises to AWS
- **Benefits:** Consistent bandwidth, reduced costs

### Amazon CloudFront
- **CDN Service:** Global content delivery
- **Features:** Edge caching, SSL/TLS, custom domains

### Amazon Route 53
- **DNS Service:** Domain registration and DNS routing
- **Routing Policies:** Simple, weighted, latency-based, failover

### VPC Peering & Transit Gateway
- **VPC Peering:** Connect VPCs directly
- **Transit Gateway:** Central hub for VPC connectivity

---

## Security & Compliance

### AWS Security Services
- **AWS WAF:** Web Application Firewall
- **AWS Shield:** DDoS protection
- **AWS GuardDuty:** Threat detection
- **AWS Inspector:** Security assessment
- **AWS Macie:** Data security and privacy

### Encryption
- **KMS:** Key Management Service
- **CloudHSM:** Hardware Security Modules
- **Encryption in Transit:** SSL/TLS
- **Encryption at Rest:** EBS, S3, RDS

### Compliance
- **AWS Config:** Configuration compliance
- **AWS CloudTrail:** API logging and auditing
- **AWS Organizations:** Multi-account management

---

## Monitoring & Management

### Amazon CloudWatch
- **Metrics:** System and application monitoring
- **Logs:** Centralized log management
- **Alarms:** Automated responses to metrics
- **Events/EventBridge:** Event-driven architecture

### AWS Systems Manager
- **Parameter Store:** Configuration management
- **Session Manager:** Secure shell access
- **Patch Manager:** OS patching

### AWS X-Ray
- **Distributed Tracing:** Application performance analysis
- **Service Map:** Visualize application components

---

## Application Integration

### Amazon SQS (Simple Queue Service)
- **Message Queuing:** Decouple application components
- **Types:** Standard (at-least-once), FIFO (exactly-once)

### Amazon SNS (Simple Notification Service)
- **Pub/Sub Messaging:** Fan-out architecture
- **Endpoints:** Email, SMS, HTTP, Lambda, SQS

### Amazon API Gateway
- **API Management:** REST and WebSocket APIs
- **Features:** Authentication, rate limiting, caching

### AWS Step Functions
- **Workflow Orchestration:** Coordinate distributed applications
- **State Machines:** Visual workflow designer

---

## Analytics

### Amazon Kinesis
- **Data Streams:** Real-time data streaming
- **Data Firehose:** Load streaming data to AWS services
- **Analytics:** Real-time analytics on streaming data

### Amazon EMR (Elastic MapReduce)
- **Big Data Processing:** Hadoop, Spark, HBase
- **Managed Clusters:** Auto-scaling, spot instances

### AWS Glue
- **ETL Service:** Extract, Transform, Load
- **Data Catalog:** Metadata repository

---

## Machine Learning

### Amazon SageMaker
- **ML Platform:** Build, train, deploy ML models
- **Jupyter Notebooks:** Interactive development
- **Endpoints:** Real-time and batch inference

### AI Services
- **Amazon Rekognition:** Image and video analysis
- **Amazon Comprehend:** Natural language processing
- **Amazon Polly:** Text-to-speech
- **Amazon Lex:** Conversational interfaces

---

## Cost Management

### Cost Optimization
- **Reserved Instances:** 1-3 year commitments
- **Spot Instances:** Unused capacity at discount
- **Savings Plans:** Flexible pricing model

### Cost Tools
- **AWS Cost Explorer:** Visualize and analyze costs
- **AWS Budgets:** Set custom cost and usage budgets
- **AWS Trusted Advisor:** Cost optimization recommendations

---

## Well-Architected Framework

### Five Pillars
1. **Operational Excellence:** Operations processes and monitoring
2. **Security:** Protect information and systems
3. **Reliability:** Recover from failures and meet demand
4. **Performance Efficiency:** Use resources efficiently
5. **Cost Optimization:** Avoid unnecessary costs

### Design Principles
- **Design for Failure:** Assume components will fail
- **Decouple Components:** Reduce dependencies
- **Implement Elasticity:** Scale up and down
- **Think Parallel:** Design for concurrency

---

## Disaster Recovery

### RTO & RPO
- **RTO (Recovery Time Objective):** Time to restore service
- **RPO (Recovery Point Objective):** Acceptable data loss

### DR Strategies
1. **Backup and Restore:** Lowest cost, highest RTO/RPO
2. **Pilot Light:** Core components always running
3. **Warm Standby:** Scaled-down version running
4. **Multi-Site Active/Active:** Full environment running

---

## Migration Strategies

### 6 Rs of Migration
1. **Rehost:** Lift and shift
2. **Replatform:** Lift, tinker, and shift
3. **Refactor/Re-architect:** Redesign application
4. **Retire:** Eliminate unnecessary applications
5. **Retain:** Keep on-premises
6. **Repurchase:** Move to SaaS

### Migration Tools
- **AWS Migration Hub:** Central tracking
- **AWS Application Migration Service:** Lift and shift
- **AWS Database Migration Service:** Database migrations
- **AWS Snowball Family:** Large-scale data transfer

---

## Best Practices

### Security
- Enable MFA for root and privileged accounts
- Use IAM roles instead of long-term credentials
- Encrypt data in transit and at rest
- Implement least privilege access

### Cost Optimization
- Right-size instances based on utilization
- Use Reserved Instances for predictable workloads
- Implement auto-scaling to match demand
- Regular cost reviews and optimization

### High Availability
- Design across multiple AZs
- Use load balancers for distribution
- Implement health checks
- Plan for disaster recovery

### Performance
- Use CloudFront for global content delivery
- Implement caching strategies
- Choose appropriate instance types
- Monitor and optimize database performance

---

**Exam Tips:**
- Understand the shared responsibility model
- Know when to use each service and pricing model
- Practice designing resilient architectures
- Understand the Well-Architected Framework principles
- Familiarize yourself with service limits and constraints