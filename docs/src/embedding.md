# Embeddings

The embeddings API allows you to generate vector representations of text, which can be used for semantic search, clustering, and other NLP tasks.

## Examples

### Basic Embedding Generation

```julia
request = EmbeddingRequest(model="qwen3:1.7b", prompt="Julia is a high-performance programming language")
embeddings = generate_embeddings(client, request)
println("Generated embedding of dimension $(length(embeddings))")
```

### Batch Embedding Generation

```julia
request = EmbeddingRequest(
    model="qwen3:1.7b", 
    input=[
        "The quick brown fox jumps over the lazy dog",
        "Julia is fast and elegant",
        "Machine learning models require good data"
    ]
)

# Note: The Ollama API currently only returns embeddings for the first input
# To get embeddings for all inputs, you'll need to make multiple requests
embeddings = []
for text in request.input
    emb_request = EmbeddingRequest(model="qwen3:1.7b", prompt=text)
    push!(embeddings, generate_embeddings(client, emb_request))
end

# Calculate cosine similarity between first and second embedding
function cosine_similarity(a, b)
    dot(a, b) / (norm(a) * norm(b))
end

similarity = cosine_similarity(embeddings[1], embeddings[2])
println("Cosine similarity between first and second text: $similarity")
```

### Using Embeddings for Semantic Search

```julia
# Define some documents
documents = [
    "Julia is a high-level, high-performance programming language",
    "Python is a general-purpose programming language",
    "Rust is a systems programming language focused on safety",
    "JavaScript is used for web development"
]

# Generate embeddings for all documents
doc_embeddings = []
for doc in documents
    emb_request = EmbeddingRequest(model="qwen3:1.7b", prompt=doc)
    push!(doc_embeddings, generate_embeddings(client, emb_request))
end

# Query embedding
query = "What programming language is fast and designed for scientific computing?"
query_emb = generate_embeddings(client, EmbeddingRequest(model="qwen3:1.7b", prompt=query))

# Find most similar document
similarities = [cosine_similarity(query_emb, emb) for emb in doc_embeddings]
most_similar_idx = argmax(similarities)
println("Most relevant document: $(documents[most_similar_idx])")
println("Similarity score: $(similarities[most_similar_idx])")
```

### Verbose Mode Usage

```julia
request = EmbeddingRequest(model="qwen3:1.7b", prompt="Test")
embeddings_response = generate_embeddings(client, request; verbose=true)
println(typeof(embeddings_response))  # EmbeddingResponse
println(length(embeddings_response.embedding))
```