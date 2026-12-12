# Knowledge Base API - ERD

```mermaid
erDiagram

    USERS {
        INTEGER id PK
        VARCHAR username UK
        VARCHAR email UK
        VARCHAR password
        TIMESTAMP created_at
    }

    DOCUMENTS {
        INTEGER id PK
        VARCHAR title
        TEXT content
        INTEGER user_id FK
        INTEGER category_id FK
        TIMESTAMP created_at
        TIMESTAMP updated_at
    }

    CATEGORIES {
        INTEGER id PK
        VARCHAR name UK
        TEXT description
        TIMESTAMP created_at
    }

    TAGS {
        INTEGER id PK
        VARCHAR name UK
        TIMESTAMP created_at
    }

    DOCUMENT_TAGS {
        INTEGER document_id PK, FK
        INTEGER tag_id PK, FK
    }

    USERS ||--o{ DOCUMENTS : creates
    CATEGORIES ||--o{ DOCUMENTS : contains
    DOCUMENTS ||--o{ DOCUMENT_TAGS : has
    TAGS ||--o{ DOCUMENT_TAGS : assigned_to
```
