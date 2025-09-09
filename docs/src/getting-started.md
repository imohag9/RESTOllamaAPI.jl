# Getting Started

This guide will help you set up and start using RESTOllamaAPI.jl to interact with the Ollama API.

## Prerequisites

Before using this package, you'll need:

1. **Ollama installed**: Make sure you have [Ollama](https://ollama.ai/) installed and running on your machine.
2. **At least one model downloaded**: You'll need to have at least one model available. For example:
   ```bash
   ollama pull qwen2.5:0.5b
   ```

## Creating a Client

The first step is to create a client connection to your Ollama server:

```julia
using RESTOllamaAPI


client = OllamaClient("http://localhost:11434")
```

## Checking Server Status

Verify that your connection is working by getting the Ollama version:

```julia
version = get_version(client)
println("Connected to Ollama version: $version")
```

## Understanding Response Modes

RESTOllamaAPI.jl offers two response modes for most API calls:

1. **Standard mode** (default): Returns just the essential content
2. **Verbose mode**: Returns the complete response object with all metadata

```julia
# Standard mode - returns just the message content
response = generate_chat_completion(client, request)
println(response)

# Verbose mode - returns the complete ChatResponse object
full_response = generate_chat_completion(client, request; verbose=true)
println(full_response.message.content)
println("Generation took $(full_response.eval_duration) nanoseconds")
```

## Error Handling

The package provides robust error handling. When API calls fail, they throw descriptive `ErrorException` objects:

```julia
try
    # Attempt to use a model that doesn't exist
    request = ChatRequest(model="nonexistent-model", messages=[ChatMessage(role="user", content="Hello")])
    generate_chat_completion(client, request)
catch e
    println("API call failed: $e")
end
```