# AgentCare Infrastructure

Infrastructure as Code for AgentCare platform.

## Structure

```
├── docker/              # Docker configurations
│   ├── docker-compose.yml        # Local development
│   └── docker-compose.prod.yml   # Production reference
├── terraform/           # Terraform IaC
│   ├── modules/         # Reusable modules
│   │   ├── vpc/
│   │   ├── rds/
│   │   ├── redis/
│   │   └── eks/
│   └── environments/    # Environment configs
│       ├── dev/
│       ├── staging/
│       └── prod/
└── kubernetes/          # Kubernetes manifests
    ├── base/            # Base configurations
    └── overlays/        # Environment overlays
        ├── dev/
        ├── staging/
        └── prod/
```

## Local Development

### Prerequisites

- Docker Desktop
- Docker Compose

### Quick Start

```bash
# Start PostgreSQL and Redis
cd docker
docker-compose up -d

# Start with management tools (pgAdmin, Redis Commander)
docker-compose --profile tools up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Stop and remove volumes (clean slate)
docker-compose down -v
```

### Service Ports

| Service | Port | Description |
|---------|------|-------------|
| PostgreSQL | 5432 | Database |
| Redis | 6379 | Cache/Queue |
| pgAdmin | 5050 | DB Management (optional) |
| Redis Commander | 8081 | Redis Management (optional) |

### Connection Strings

```bash
# PostgreSQL
DATABASE_URL=postgresql://agentcare:agentcare_dev_password@localhost:5432/agentcare

# Redis
REDIS_URL=redis://localhost:6379
```

## Production Deployment

For production, we recommend:

1. **AWS/Azure managed services:**
   - RDS PostgreSQL or Azure Database for PostgreSQL
   - ElastiCache Redis or Azure Cache for Redis
   - EKS/AKS for container orchestration

2. **Use Terraform** for infrastructure provisioning
3. **Use Kubernetes** for application deployment

## Related Repositories

- [agentcare-api](../agentcare-api) - Backend API
- [agentcare-web](../agentcare-web) - Web applications
- [agentcare-ai](../agentcare-ai) - AI Service
- [agentcare-docs](../agentcare-docs) - Documentation

## License

Proprietary - All rights reserved.
