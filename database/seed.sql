INSERT INTO users (username, email, password)
VALUES
('abdi', 'abdi@example.com', 'hashed_password_1'),
('sara', 'sara@example.com', 'hashed_password_2'),
('ali', 'ali@example.com', 'hashed_password_3'),
('mohammed', 'mohammed@example.com', 'hashed_password_4'),
('fatima', 'fatima@example.com', 'hashed_password_5');

INSERT INTO categories (name, description)
VALUES
('Programming', 'Programming languages and tutorials'),
('Database', 'Database design and management'),
('Networking', 'Computer networking and communication'),
('Cybersecurity', 'Information security and protection'),
('Web Development', 'Frontend and backend web development');
INSERT INTO tags (name)
VALUES
('Python'),
('Django'),
('Java'),
('JavaScript'),
('React'),
('HTML'),
('CSS'),
('SQL'),
('PostgreSQL'),
('Cybersecurity');
INSERT INTO documents (title, content, user_id, category_id)
VALUES
('Introduction to Python', 'Learn Python programming fundamentals.', 1, 1),
('Python Variables', 'Understand variables and data types in Python.', 1, 1),
('Python Functions', 'Learn how to define and use Python functions.', 2, 1),
('Introduction to Java', 'Learn the basics of Java programming.', 2, 1),

('Database Fundamentals', 'Introduction to database concepts.', 3, 2),
('SQL Basics', 'Learn SQL commands and queries.', 3, 2),
('Database Normalization', 'Understand database normalization and 3NF.', 4, 2),
('Introduction to PostgreSQL', 'Learn PostgreSQL database management.', 4, 2),

('Networking Fundamentals', 'Introduction to computer networks.', 5, 3),
('IP Addressing', 'Understand IPv4 and IPv6 addressing.', 1, 3),
('Network Protocols', 'Learn common networking protocols.', 2, 3),
('Network Security Basics', 'Introduction to securing computer networks.', 3, 3),

('Introduction to Cybersecurity', 'Understand cybersecurity fundamentals.', 4, 4),
('Password Security', 'Learn how to create and protect secure passwords.', 5, 4),
('Web Security', 'Introduction to common web security concepts.', 1, 4),
('Encryption Basics', 'Understand encryption and decryption.', 2, 4),

('HTML Fundamentals', 'Learn the structure of HTML documents.', 3, 5),
('CSS Fundamentals', 'Learn how to style web pages using CSS.', 4, 5),
('JavaScript Basics', 'Introduction to JavaScript programming.', 5, 5),
('Introduction to React', 'Learn the fundamentals of React.', 1, 5);
INSERT INTO document_tags (document_id, tag_id)
VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 1),
(3, 2),
(4, 3),
(5, 8),
(5, 9),
(6, 8),
(7, 8),
(8, 9),
(9, 10),
(10, 10),
(11, 10),
(12, 10),
(13, 10),
(14, 10),
(15, 10),
(16, 10),
(17, 6),
(17, 7),
(18, 7),
(19, 4),
(20, 5);