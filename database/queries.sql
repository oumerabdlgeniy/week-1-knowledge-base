-- Query 1: Count the number of documents created by each user

SELECT
    users.username,
    COUNT(documents.id) AS total_documents
FROM users
JOIN documents
    ON users.id = documents.user_id
GROUP BY users.username
ORDER BY total_documents DESC;

-- Query 2: Count documents in each category

SELECT
    categories.name AS category_name,
    COUNT(documents.id) AS total_documents
FROM categories
JOIN documents
    ON categories.id = documents.category_id
GROUP BY categories.id, categories.name
ORDER BY total_documents DESC;

-- Query 3: Find the most-used tags

SELECT
    tags.name AS tag_name,
    COUNT(document_tags.document_id) AS usage_count
FROM tags
JOIN document_tags
    ON tags.id = document_tags.tag_id
GROUP BY tags.id, tags.name
ORDER BY usage_count DESC;

-- Query 4: Find users who created more than 3 documents

SELECT
    users.username,
    COUNT(documents.id) AS total_documents
FROM users
JOIN documents
    ON users.id = documents.user_id
GROUP BY users.id, users.username
HAVING COUNT(documents.id) > 3
ORDER BY total_documents DESC;
-- Query 5: Calculate document statistics for each category

SELECT
    categories.name AS category_name,
    COUNT(documents.id) AS total_documents,
    SUM(LENGTH(documents.content)) AS total_content_characters,
    AVG(LENGTH(documents.content)) AS average_content_characters
FROM categories
JOIN documents
    ON categories.id = documents.category_id
GROUP BY categories.id, categories.name
ORDER BY total_documents DESC;