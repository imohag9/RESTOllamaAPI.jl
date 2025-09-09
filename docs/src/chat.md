# Chat Completions

The chat API provides a way to have back-and-forth conversations with models, maintaining context between messages.


### Role Validation

The `role` field must be one of the following values:
- `"system"`: For system messages that set the behavior of the assistant
- `"user"`: For messages from the user
- `"assistant"`: For messages from the model
- `"tool"`: For tool responses


## Examples

### Basic Chat Completion

```julia
msg = ChatMessage(role="user", content="What is the capital of France?")
request = ChatRequest(model="qwen2.5:0.5b", messages=[msg])
response = generate_chat_completion(client, request)
println(response)
```

### Multi-turn Conversation

```julia
# First message
msg1 = ChatMessage(role="user", content="What is the capital of France?")
request1 = ChatRequest(model="qwen2.5:0.5b", messages=[msg1])
response1 = generate_chat_completion(client, request1; verbose=true)

# Second message - include the previous response to maintain context
msg2 = ChatMessage(role="assistant", content=response1.message.content)
msg3 = ChatMessage(role="user", content="What is its population?")
request2 = ChatRequest(model="qwen2.5:0.5b", messages=[msg1, msg2, msg3])
response2 = generate_chat_completion(client, request2)
println(response2)
```

### Using JSON Format

```julia
msg = ChatMessage(role="user", content="List 3 programming languages in JSON format")
request = ChatRequest(model="qwen2.5:0.5b", messages=[msg], format="json")
response = generate_chat_completion(client, request)
println(response)
```

### With Images (for multimodal models)

```julia
# For models like llava that support images
# First, encode your image to base64
using Base64
image_data = base64encode(read("path/to/image.jpg"))
msg = ChatMessage(
    role="user", 
    content="Describe this image",
    images=[image_data]
)
request = ChatRequest(model="llava:latest", messages=[msg])
response = generate_chat_completion(client, request)
println(response)
```