# 📄 RAG Pipeline for PDFs using Oracle Cloud Object Storage & Oracle AI Vector Database

> **Enterprise Retrieval-Augmented Generation (RAG) pipeline** that
> ingests PDF documents from Oracle Cloud Infrastructure (OCI) Object
> Storage, generates embeddings, stores chunks and vectors in Oracle
> Database 23ai (AI Vector Search), and enables semantic search for
> LLM-powered applications.

------------------------------------------------------------------------

## Overview

This project demonstrates an end-to-end RAG pipeline for enterprise
document processing.

Key capabilities:

-   Read PDF files directly from OCI Object Storage
-   Extract and clean text
-   Split documents into semantic chunks
-   Generate vector embeddings
-   Store chunks and embeddings in Oracle AI Vector Database
-   Perform semantic similarity search
-   Build context for LLM-based question answering

## Architecture

``` text
OCI Object Storage
      │
      ▼
 PDF Loader (OCI SDK)
      │
      ▼
 Text Extraction
      │
      ▼
 Text Chunking
      │
      ▼
 Embedding Generation
      │
      ▼
 Oracle Database 23ai
 AI Vector Search
      │
      ▼
 Semantic Retrieval
      │
      ▼
      LLM
      │
      ▼
 Context-Aware Response
```

## Features

-   Direct OCI Object Storage integration
-   Automatic PDF ingestion
-   Metadata preservation
-   Configurable chunking
-   Embedding generation
-   Oracle AI Vector Search
-   Enterprise-ready RAG architecture
-   Modular Python implementation

## Technology Stack

  Component       Technology
  --------------- -----------------------------
  Language        Python
  Cloud           Oracle Cloud Infrastructure
  Storage         OCI Object Storage
  Database        Oracle Database 23ai
  Vector Search   Oracle AI Vector Search
  Framework       LangChain
  PDF Parsing     PyMuPDF / pdfplumber
  Embeddings      OCI Generative AI / OpenAI

## Workflow

1.  Connect to OCI Object Storage.
2.  Read all PDF documents.
3.  Extract document text.
4.  Clean and preprocess content.
5.  Split into semantic chunks.
6.  Generate embeddings.
7.  Store chunks, vectors and metadata in Oracle Database 23ai.
8.  Execute semantic similarity search.
9.  Supply retrieved context to the LLM.

## Database Schema

  Column          Description
  --------------- --------------------
  document_name   PDF filename
  chunk_id        Chunk identifier
  chunk_text      Text content
  embedding       Vector embedding
  metadata        Source information

## Use Cases

-   Insurance Claims
-   Banking
-   Healthcare
-   Legal Documents
-   Enterprise Knowledge Management
-   HR Policy Search
-   Technical Documentation

## Future Enhancements

-   Hybrid Search
-   OCR Support
-   Metadata Filtering
-   Streamlit UI
-   REST API
-   Incremental Synchronization
-   Citation Support

## Contributing

Contributions are welcome via pull requests.

## Author

**Malik Tariq Ali**

GitHub: https://github.com/maliktariqali
