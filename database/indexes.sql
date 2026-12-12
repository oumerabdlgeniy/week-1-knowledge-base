
-- 1. Analyze query before creating index
EXPLAIN
SELECT *
FROM documents
WHERE user_id = 1;

-- 2. Create an index on user_id
CREATE INDEX idx_documents_user_id
ON documents(user_id);

-- 3. Analyze query after creating index
EXPLAIN
SELECT *
FROM documents
WHERE user_id = 1;
