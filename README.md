# UE23CS351A : Database Management System Laboratory

This repository contains code, documentation, SQL scripts, and detailed problem statements for the laboratory exercises conducted during the fifth semester as part of the **Database Management System (DBMS)** course.

## Repository Overview

The repository is structured into weekly folders, each dedicated to the laboratory exercises for a specific week, along with a mini-project folder for the course project.

### Folders

- **Lab1**: Introduction to DBMS - Setup and basic database operations.
- **Lab2**: ER Diagrams and Relational Modeling - Entity-Relationship diagram design and conversion to relational schemas.
- **Lab3**: DDL Commands - Database creation with CREATE, ALTER, DROP statements and constraint management for University Fest Management System.
- **Lab4**: DML Commands - INSERT, UPDATE, DELETE operations and data manipulation queries.
- **Lab5**: SQL Queries - SELECT statements with WHERE, GROUP BY, HAVING, ORDER BY clauses and complex queries.
- **Lab6**: Advanced SQL - Joins, subqueries, nested queries, and aggregate functions for comprehensive data retrieval.
- **Lab7**: Transactions and Concurrency Control - ACID properties, transaction management, and isolation levels.
- **Lab8**: Graph Databases (Neo4j) - Introduction to graph data modeling, Cypher query language, and graph traversal algorithms.
- **Lab9**: Vector Databases and Similarity Search - PostgreSQL with pgvector extension for vector embeddings and semantic search using Python.
- **Lab10**: Redis and Vector Search - In-memory data structures, Redis commands, and vector similarity search with sentence transformers.
- **Miniproject**: Course project with ER diagrams, relational schemas, and complete database implementation.

### Hands-On Code Practice

- **MySQL/**: Practice notes and commands from lecture sessions (August-September) covering fundamental SQL operations, queries, and database management.
- **Redis/**: Docker setup and practice notes for Redis operations, including in-memory data structure operations.
- **comd.sql**: Common SQL commands reference file for quick lookup.
- **start_server_on_mac.txt**: Quick reference guide for starting MySQL server on macOS and loading SQL files.

## About the Course

The course, _UE23CS351A : Database Management System_, focuses on hands-on learning of fundamental database concepts, SQL programming, and modern database technologies. Topics include relational database design, normalization, SQL queries, transactions, NoSQL databases (Redis, Neo4j), and vector databases for AI applications.

## Installation Instructions for macOS

To work on the exercises in this repository, you will need MySQL, PostgreSQL, Redis, Neo4j, and Python 3.x. Here's how to set up your environment:

### Prerequisites

```bash
# Install Homebrew (if not already installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install MySQL
brew install mysql
brew services start mysql

# Install PostgreSQL
brew install postgresql@15
brew services start postgresql@15

# Install Redis
brew install redis
brew services start redis

# Install Neo4j Desktop (Download from https://neo4j.com/download/)
# Or use Homebrew:
brew install --cask neo4j

# Install Python 3 (if not already installed)
brew install python3

# Install Python packages for labs
pip3 install psycopg2-binary  # PostgreSQL adapter
pip3 install redis  # Redis client
pip3 install sentence-transformers  # For vector embeddings
pip3 install numpy  # Numerical operations
pip3 install neo4j  # Neo4j driver (if using Python)
```

### MySQL Setup

```bash
# Add MySQL to PATH
export PATH="/usr/local/mysql/bin:$PATH"

# Connect to MySQL with root privileges
mysql -u root --system-command="on" -p

# Connect without root privileges
mysql -u root -p

# Load a SQL file
SOURCE /path/to/your/file.sql;
```

### PostgreSQL Setup with pgvector

```bash
# Connect to PostgreSQL
psql -U postgres

# Create database for Lab9
CREATE DATABASE job_recommendation;

# Install pgvector extension
# Download and install from: https://github.com/pgvector/pgvector
# Or use Homebrew:
brew install pgvector

# Enable pgvector in your database
\c job_recommendation
CREATE EXTENSION vector;
```

### Redis Setup

```bash
# Start Redis server
redis-server

# Connect to Redis CLI
redis-cli

# Test connection
PING  # Should return PONG
```

## Running Lab Exercises

Each lab folder contains specific SQL scripts and Python files. Generally:

### MySQL Labs (Lab3-Lab7)

```bash
# Navigate to lab directory
cd Lab3

# Connect to MySQL
mysql -u root -p

# Load and execute SQL file
SOURCE /Users/pranavhemanth/Code/Academics/DBMS-S5/Lab3/PES1UG23CS433_PranavHemanth-DBMS_Lab3.sql;

# Or execute commands interactively
mysql -u root -p < Lab3/commands.txt
```

### Neo4j Lab (Lab8)

```bash
# Start Neo4j Desktop application
# Or if using community edition:
neo4j start

# Access Neo4j Browser at: http://localhost:7474
# Execute Cypher queries from lab PDF files
```

### PostgreSQL Vector Search (Lab9)

```bash
cd Lab9

# Restore database from backup (if needed)
psql -U postgres job_recommendation < jobs_backup.sql

# Run Python vector search script
python3 job_vector_search.py
```

### Redis Vector Search (Lab10)

```bash
cd Lab10

# Start Redis server (if not running)
redis-server

# Run Jupyter notebook
jupyter notebook "Redis_Vector_Search_Lab12 (1).ipynb"

# Or use the Docker setup
cd Redis
docker build -t redis-server .
docker run -p 6379:6379 redis-server
```

## Key Concepts Covered

### SQL Topics

- **DDL**: CREATE, ALTER, DROP, TRUNCATE
- **DML**: INSERT, UPDATE, DELETE
- **DQL**: SELECT with complex queries
- **Constraints**: PRIMARY KEY, FOREIGN KEY, CHECK, UNIQUE, NOT NULL
- **Joins**: INNER, LEFT, RIGHT, FULL OUTER, CROSS
- **Subqueries**: Nested queries, correlated subqueries
- **Aggregate Functions**: COUNT, SUM, AVG, MIN, MAX
- **Transactions**: COMMIT, ROLLBACK, SAVEPOINT
- **Isolation Levels**: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE

### NoSQL Topics

- **Neo4j**: Graph database modeling, Cypher queries, node and relationship operations
- **Redis**: In-memory data structures, key-value store, vector search with embeddings
- **PostgreSQL pgvector**: Vector similarity search, embeddings, semantic search

### Vector Search and AI

- **Sentence Transformers**: Generating embeddings for text data
- **Cosine Similarity**: Measuring vector similarity for semantic search
- **Use Cases**: Job recommendation, document retrieval, semantic search

## Project Structure

```
DBMS-S5/
├── Lab1/                          # Introduction to DBMS
├── Lab2/                          # ER Diagrams and Relational Modeling
│   ├── ER Diagrams (drawio, PDF, images)
│   └── Case study documentation
├── Lab3/                          # DDL Commands
│   ├── SQL scripts and solutions
│   └── University Fest Management case study
├── Lab4/                          # DML Commands
│   ├── INSERT, UPDATE, DELETE operations
│   └── Data manipulation queries
├── Lab5/                          # Triggers, Procedures, Functions
│   ├── SQL scripts for stored procedures
│   └── Trigger implementations
├── Lab6/                          # Advanced SQL
│   ├── Complex queries and joins
│   └── Subqueries and aggregate functions
├── Lab7/                          # Transactions and Isolation Levels
│   └── Transaction management PDFs
├── Lab8/                          # Neo4j Graph Database
│   ├── Cypher queries
│   └── Graph visualizations
├── Lab9/                          # PostgreSQL Vector Search
│   ├── job_vector_search.py
│   ├── jobs_backup.sql
│   └── Jupyter notebooks
├── Lab10/                         # Redis Vector Search
│   ├── Redis database dump
│   └── Vector search notebooks
├── Miniproject/                   # Course Project
│   ├── ER Diagrams
│   ├── Relational Schemas
│   └── Complete documentation
├── MySQL/                         # Hands-on MySQL Practice
│   ├── MySQL_25th_Aug.txt         # Introduction and basic queries
│   ├── MySQL_26th_Aug.txt         # SELECT, WHERE, operators
│   ├── MySQL_28th_Aug.txt         # Joins and aggregate functions
│   ├── MySQL_28th_Aug_Assignment.txt
│   ├── MySQL_1st_Sept.txt         # Advanced queries
│   ├── MySQL_4th_Sept.txt         # Subqueries and views
│   └── MySQL_8th_Sept.txt         # Final concepts
├── Redis/                         # Hands-on Redis Practice
│   ├── Dockerfile                 # Redis Docker configuration
│   └── Redis_16th_Oct.txt         # Redis commands and operations
├── comd.sql                       # Common SQL commands reference
├── start_server_on_mac.txt        # MySQL server setup guide for macOS
├── LICENSE                        # MIT License
└── README.md                      # This file
```

## Contributions

We welcome contributions to improve this repository! Here's how you can contribute:

1. **Bug Reports**: If you find any issues in the SQL scripts, Python code, or documentation, feel free to open an issue in the repository.
2. **Enhancements**: Submit pull requests to add new features, optimize queries, or update documentation.
3. **Suggestions**: Share your ideas by creating a discussion thread.

### Guidelines for Contributors

- Ensure your SQL code follows best practices and is properly formatted.
- Test all queries before submitting to ensure they execute correctly.
- Provide detailed commit messages and explanations for your changes.
- Include appropriate comments in SQL scripts and Python code.
- Follow PEP 8 style guidelines for Python code.

Thank you for your contributions!

## License

This repository is licensed under the MIT License. See the [LICENSE](LICENSE) file for more details.

## Acknowledgments

Special thanks to the faculty and teaching assistants of UE23CS351A for their guidance and support throughout the course. Thanks to the open-source communities behind MySQL, PostgreSQL, Redis, Neo4j, and the various Python libraries that made these labs possible.

## Resources

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [pgvector GitHub](https://github.com/pgvector/pgvector)
- [Redis Documentation](https://redis.io/docs/)
- [Neo4j Documentation](https://neo4j.com/docs/)
- [Sentence Transformers](https://www.sbert.net/)
