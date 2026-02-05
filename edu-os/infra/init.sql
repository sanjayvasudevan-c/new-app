-- Enable the vector extension for AI similarity search
CREATE EXTENSION IF NOT EXISTS vector;

-- Core Vault Table for Student Notes
CREATE TABLE vault_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    content TEXT,
    embedding vector(768), -- Dimension for Gemini 1.5 text-embedding-004
    file_type TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create an HNSW index for high-speed AI retrieval
CREATE INDEX ON vault_items USING hnsw (embedding vector_cosine_ops);

