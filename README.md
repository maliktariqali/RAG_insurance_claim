RAG Pipeline for PDFs Stored in Oracle Cloud Object Storage using Oracle AI Vector Search

GitHub Repository: RAG_insurance_claim

Overview

This project demonstrates an end-to-end Retrieval-Augmented Generation (RAG) pipeline that processes PDF documents stored in Oracle Cloud Infrastructure (OCI) Object Storage, extracts their contents, generates semantic embeddings, and stores both document chunks and vector embeddings inside Oracle AI Vector Database for high-performance semantic retrieval.

The solution eliminates manual document processing by creating a scalable AI-powered knowledge base capable of answering questions over enterprise documents with high accuracy.

Architecture
Oracle Cloud Object Storage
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
(OpenAI / OCI GenAI Embeddings)
            │
            ▼
 Oracle AI Vector Database
  • Document Chunks
  • Vector Embeddings
  • Metadata
            │
            ▼
 Semantic Similarity Search
            │
            ▼
      Large Language Model
            │
            ▼
     Context-Aware Response
Key Features
📂 Reads PDF files directly from Oracle Cloud Object Storage
📑 Automatically extracts document text
✂️ Splits documents into optimized semantic chunks
🧠 Generates vector embeddings for every chunk
🗄️ Stores chunks and embeddings inside Oracle AI Vector Database
🔍 Performs semantic similarity search using Oracle Vector Search
🤖 Supports Retrieval-Augmented Generation (RAG) for enterprise question answering
⚡ Designed for scalable processing of thousands of documents
Technology Stack
Python
Oracle Cloud Infrastructure (OCI)
OCI Object Storage
Oracle AI Vector Database
Oracle AI Vector Search
LangChain
Oracle Database 23ai
PDF Processing Libraries (PyMuPDF / pdfplumber)
Embedding Models (OCI Generative AI or OpenAI)
SQL & Vector Indexing
Workflow
Connect to Oracle Cloud Object Storage.
Read all PDF documents from the configured bucket.
Extract text from each document.
Clean and preprocess the extracted text.
Split documents into semantic chunks.
Generate embeddings for every chunk.
Store:
Document metadata
Chunk text
Vector embeddings
Create a vector index for efficient similarity search.
Retrieve the most relevant chunks based on user queries.
Provide contextual responses using an LLM.
Database Schema

Each processed chunk stores:

Field	Description
Document Name	Original PDF filename
Chunk ID	Unique identifier
Chunk Text	Extracted text segment
Embedding	Vector representation
Metadata	Page number, source document, etc.
Project Benefits
Eliminates manual document search
Enables enterprise semantic search
Supports scalable AI-powered knowledge retrieval
Optimized for Oracle Cloud infrastructure
Production-ready architecture for insurance, banking, healthcare, and legal document management
Potential Use Cases
Insurance Claim Processing
Policy Document Search
Legal Document Analysis
Banking Knowledge Base
HR Policy Assistant
Technical Documentation Search
Enterprise Knowledge Management
Future Enhancements
Hybrid Search (Vector + Keyword)
Metadata Filtering
OCR support for scanned PDFs
Multi-document conversational memory
Citation-based responses
RAG evaluation with automated metrics
Streamlit or React-based chatbot interface
Incremental document synchronization from OCI Object Storage
Learning Outcomes

This project demonstrates practical implementation of:

Retrieval-Augmented Generation (RAG)
Oracle AI Vector Search
Oracle Database 23ai Vector Features
OCI Object Storage Integration
Embedding Generation
Semantic Search
Enterprise AI Architecture
Production-ready Document Intelligence pipelines
