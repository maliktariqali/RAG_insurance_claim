-- Run as SYS or ADMIN
CREATE TABLESPACE tbs_ragvec DATAFILE 'ragvec01.dbf' SIZE 512M AUTOEXTEND ON MAXSIZE 4G;

CREATE USER claims_rag IDENTIFIED BY "Use_A_Strong_Password_1!"
  DEFAULT TABLESPACE tbs_ragvec
  QUOTA UNLIMITED ON tbs_ragvec;

GRANT DB_DEVELOPER_ROLE TO claims_rag;
GRANT CREATE MINING MODEL TO claims_rag; 

--Now, as claims_rag, create the core tables.

CREATE TABLE claim_documents (
  doc_id        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  claim_id      VARCHAR2(50),
  policy_type   VARCHAR2(50),      -- 'AUTO', 'HOME', 'HEALTH'
  region        VARCHAR2(50),
  source_file   VARCHAR2(400),
  chunk_text    CLOB,
  chunk_index   NUMBER,
  embedding     VECTOR(1024, FLOAT32),   -- dimension must match your embedding model
  created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- Vector index for fast approximate nearest-neighbor search at scale
CREATE VECTOR INDEX claim_docs_vidx ON claim_documents (embedding)
  ORGANIZATION NEIGHBOR PARTITIONS
  DISTANCE COSINE
  WITH TARGET ACCURACY 95;

-- Ordinary indexes for the structured filters
CREATE INDEX idx_claim_policy ON claim_documents (policy_type);
CREATE INDEX idx_claim_region ON claim_documents (region);

--ORGANIZATION NEIGHBOR PARTITIONS (IVF-style) is a good default for most workloads; for smaller datasets (<~100k vectors) you can skip the index entirely and Oracle will do an exact scan, which is often fast enough.

