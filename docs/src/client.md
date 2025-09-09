# Client Management

The `OllamaClient` struct is your main interface for connecting to and interacting with the Ollama API.



## Client Methods

### Base URL

 You can verify the connection URL:

```julia
client = OllamaClient("http://localhost:11434")
println(client)  # Will display the connection URL
```

## Examples


### Creating a client with a custom URL

```julia
# If Ollama is running on a different machine or port
client = OllamaClient("http://192.168.1.100:11434")
```

### Verifying the client connection

```julia
client = OllamaClient("http://localhost:11434")
println(client)
# Output:
# OllamaClient(Local connection)
# ├─ URL: http://localhost:11434
```