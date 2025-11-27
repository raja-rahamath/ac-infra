-- Enable pgvector extension for AI embeddings (requires pgvector image)
-- Uncomment when using pgvector/pgvector:pg16 image
-- CREATE EXTENSION IF NOT EXISTS vector;

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE agentcare TO agentcare;

-- Log success
SELECT 'AgentCare database initialized successfully' AS status;
