# OLAP
# TPC-H Query Optimization (8 Minutes → 9 Seconds)

This project demonstrates a performance optimization applied to an analytical query on the **TPC-H benchmark dataset**.

During this project, we reduced the execution time of a complex analytical query from **~8 minutes to ~9 seconds** by redesigning the storage format and implementing a scalable data transformation pipeline.

The project highlights how **database storage formats, distributed processing engines, and efficient data pipelines** can dramatically impact query performance.

---

# Project Overview

The objective was to optimize an analytical query that aggregates sales metrics by **nation** and **supplier**.

The optimization focused on three main areas:

1. Storage format optimization  
2. Data transformation pipeline  
3. Distributed query execution  

The pipeline converts row-based data into a **Parquet hybrid columnar format**, which is significantly more efficient for analytical workloads.

---

# Architecture

The system architecture combines:

- **Apache NiFi** → Data transformation pipeline  
- **Apache Spark** → Distributed query execution  
- **Apache Parquet** → Columnar storage format  

## Data Flow
TPC-H Raw Data
│
▼
Apache NiFi (ETL Pipeline)
│
│ Data transformation + bulk processing
▼
Parquet Storage
│
▼
Apache Spark SQL
│
▼
Optimized Analytical Query Execution

---

# Key Optimization Techniques

## 1. Columnar Storage (Parquet)

The original dataset was stored in a **row-based format**, which is inefficient for analytical queries.

The data was converted into **Parquet**, which provides:

- Columnar storage
- Compression
- Efficient column scanning

This significantly reduces disk I/O and improves query performance.

---

## 2. Bulk Inserts

Since the workload is **analytical (OLAP)** and does not require frequent updates, the pipeline relies on **bulk insert operations**.

Benefits include:

- Reduced write overhead
- Faster ingestion
- Optimized storage layout for analytics

---

## 3. Optimized Data Pipeline

The transformation pipeline was built using **Apache NiFi**.

The pipeline processes approximately **6 million records** and was optimized using:

- Parallel processing
- Concurrent task scheduling
- Flow-based architecture
- Efficient data partitioning

This ensures high throughput and scalable data transformation.

---

## 4. Distributed Query Execution

Analytical queries were executed using **Apache Spark**, enabling:

- Distributed computation
- In-memory processing
- Efficient execution of aggregation-heavy queries

## Dataset

The project uses the TPC-H benchmark dataset, a standard benchmark for evaluating decision support systems and analytical databases.

Tables used in the query:

lineitem

orders

customer

nation

supplier

partsupp

## Technologies Used

Apache NiFi

Apache Spark

Apache Parquet

SQL

Linux
