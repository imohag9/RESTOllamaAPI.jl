```@meta
CurrentModule = RESTOllamaAPI
```

# RESTOllamaAPI.jl


RESTOllamaAPI.jl is a Julia client library for interacting with the [Ollama API](https://ollama.ai/), enabling Julia users to integrate locally running large language models into their workflows. This package provides a clean, type-safe interface for chat completions, text generation, embeddings, and model management.

Special thanks to the [OpenAPI.jl](https://github.com/JuliaComputing/OpenAPI.jl) and [StreamCallbacks.jl](https://github.com/svilupp/StreamCallbacks.jl) packages, which form the foundation of this client's robust API interaction and streaming capabilities.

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

## Quick Example

```julia
using RESTOllamaAPI

# Create a client connected to the default Ollama server
client = OllamaClient("http://localhost:11434")

# Get version information
version = get_version(client)
println("Ollama version: $version")

# Generate a chat completion
msg = ChatMessage(role="user", content="Write a haiku about Julia programming")
request = ChatRequest(model="qwen2.5:0.5b", messages=[msg])
response = generate_chat_completion(client, request)
println(response)
```