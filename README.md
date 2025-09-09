# RESTOllamaAPI

[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://imohag9.github.io/RESTOllamaAPI.jl/dev/)
[![Build Status](https://github.com/imohag9/RESTOllamaAPI.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/imohag9/RESTOllamaAPI.jl/actions/workflows/CI.yml?query=branch%3Amain)


**RESTOllamaAPI.jl** is a Julia client library for interacting with the [Ollama API](https://ollama.ai/), enabling Julia users to integrate locally running large language models into their workflows. This package provides a clean, type-safe interface for chat completions, text generation, embeddings, and model management.


## Features

- ✅ **Complete Ollama API coverage**: Chat completions, text generation, embeddings, and model management
- 🌊 **Dual operation modes**: Standard responses and real-time streaming
- 🔍 **Strong type system**: Well-defined models with validation for all API objects
- 📦 **Julia-native design**: Follows Julia conventions with intuitive interfaces
- 🛡️ **Robust error handling**: Comprehensive exception handling for API interactions

## Installation

```julia
using Pkg
Pkg.add("RESTOllamaAPI")
```

## Basic Usage

### Setting up the client

```julia
using RESTOllamaAPI

client = OllamaClient("http://localhost:11434")
```

### Getting version information

```julia
# Get the Ollama server version
version = get_version(client)
println("Ollama version: $version")
```

### Listing available models

```julia
# List all locally available models
models = list_local_models(client)
for model in models
    println("Model: $(model.name), Size: $(model.size) bytes, Modified: $(model.modified_at)")
end
```

### Chat completions

```julia
# Create a chat message
msg = ChatMessage(role="user", content="Write a haiku about Julia programming")

# Create a chat request
request = ChatRequest(model="qwen2.5:0.5b", messages=[msg])

# Get the chat completion (returns just the content by default)
response = generate_chat_completion(client, request)
println(response)

# For the complete response object:
full_response = generate_chat_completion(client, request; verbose=true)
```

### Streaming responses

```julia
# Create a streaming request
streaming_request = ChatRequest(model="qwen2.5:0.5b", messages=[msg], stream=true)

# The response will stream directly to stdout
generate_chat_completion(client, streaming_request)

# To capture the streaming response programmatically:
streaming_request = ChatRequest(model="qwen2.5:0.5b", messages=[msg], stream=true, verbose=true)
stream_response = generate_chat_completion(client, streaming_request)
```

### Generating embeddings

```julia
# Generate embeddings for text
embedding_request = EmbeddingRequest(model="qwen3:1.7b", prompt="Julia is a high-level, high-performance programming language")
embeddings = generate_embeddings(client, embedding_request)
```

## Advanced Features

### Model information

```julia
# Get detailed information about a model
model_info = show_model_information(client, ModelInfoReq(name="qwen2.5:0.5b"))
println("Model license: $(model_info.license)")
println("Model parameters: $(model_info.parameters)")
```

### Custom generation parameters

```julia
# Full control over generation parameters
gen_request = GenRequest(
    model="qwen2.5:0.5b",
    prompt="Explain the concept of multiple dispatch in Julia",
    options=Dict("temperature" => 0.7, "num_ctx" => 4096),
    keep_alive="5m"  # Keep model loaded for 5 minutes after request
)
response = generate_completion(client, gen_request)
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgements

This package leverages the powerful [OpenAPI.jl](https://github.com/JuliaComputing/OpenAPI.jl) and [StreamCallbacks.jl](https://github.com/svilupp/StreamCallbacks.jl) packages to provide a robust, type-safe interface for interacting with the Ollama API. Special thanks to their maintainers and contributors for their excellent work.
