# Text Generation

The text generation API provides a simpler interface for generating text completions without maintaining conversation history.



## Examples

### Basic Text Generation

```julia
request = GenRequest(model="qwen2.5:0.5b", prompt="Explain the concept of multiple dispatch in Julia:")
response = generate_completion(client, request)
println(response)
```

### Custom Generation Parameters

```julia
request = GenRequest(
    model="qwen2.5:0.5b",
    prompt="Write a poem about the ocean",
    options=Dict(
        "temperature" => 0.7,    # Controls randomness (0-1, higher = more random)
        "num_ctx" => 4096,       # Context window size
        "top_p" => 0.9           # Nucleus sampling
    )
)
response = generate_completion(client, request)
println(response)
```

### System Message Customization

```julia
request = GenRequest(
    model="qwen2.5:0.5b",
    prompt="What is Julia?",
    system="You are a programming language expert. Be concise and technical in your responses."
)
response = generate_completion(client, request)
println(response)
```

### Keeping Model Loaded

```julia
request = GenRequest(
    model="qwen2.5:0.5b",
    prompt="Explain recursion",
    keep_alive="5m"  # Keep model loaded for 5 minutes after request
)
response = generate_completion(client, request)
println(response)
```

### Using Context for Continuation

```julia
# First request
request1 = GenRequest(model="qwen2.5:0.5b", prompt="The theory of relativity states that")
response1 = generate_completion(client, request1; verbose=true)
println(response1.response)

# Continue with the same context
request2 = GenRequest(
    model="qwen2.5:0.5b",
    prompt="",  # Empty prompt continues from previous context
    context=response1.context
)
response2 = generate_completion(client, request2)
println(response2)
```