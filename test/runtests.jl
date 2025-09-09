using RESTOllamaAPI
using Test
using Aqua
using HTTP
using Dates
using TimeZones
using Random
using OpenAPI

OLLAMA_DEFAULT_URL = "http://localhost:11434"
# Helper function to check if Ollama server is running
function is_ollama_running()
    client = OllamaClient(OLLAMA_DEFAULT_URL)
    try
        result = get_version(client)
        return isa(result,String)
    catch
        return false
    end
end

# Helper to get a valid model name or skip tests
function get_test_model(client)
    models = try
        list_local_models(client)
    catch
        []
    end
    
    if isempty(models)
        return nothing
    end
    
    # Prioritize smaller models for testing
    sort!(models, by=m -> m.size)
    return models[1].name
end

# Helper to get an embedding-capable model
function get_embedding_model(client)
    models = try
        list_local_models(client)
    catch
        []
    end
    
    if isempty(models)
        return nothing
    end
    
    # Look for known embedding-capable models
    embedding_models = filter(m -> occursin("nomic-embed", m.name) || 
                                   occursin("qwen3", m.name) || 
                                   occursin("all-minilm", m.name), models)
    
    return isempty(embedding_models) ? nothing : embedding_models[1].name
end


@testset "RESTOllamaAPI.jl" begin
    @testset "Code quality (Aqua.jl)" begin
        Aqua.test_all(RESTOllamaAPI;
            ambiguities=true,
            project_extras=true,
            deps_compat=true,
            stale_deps=true,
            piracies=true,
            unbound_args=true
        )
    end
    @testset "Model validation" begin
        @testset "ChatMessage" begin
            # Valid ChatMessage
            msg = ChatMessage(role="user", content="Hello, world!")
            @test msg.role == "user"
            @test msg.content == "Hello, world!"
            @test msg.images === nothing
            @test msg.tool_calls === nothing

            # Valid roles
            @test ChatMessage(role="system", content="System message").role == "system"
            @test ChatMessage(role="assistant", content="Response").role == "assistant"
            @test ChatMessage(role="tool", content="Tool response").role == "tool"

            # Invalid role should throw an error
            @test_throws OpenAPI.ValidationException ChatMessage(role="invalid", content="Hello")


            # Valid with optional fields
            msg = ChatMessage(
                role="user",
                content="Hello",
                images=["base64:image1", "base64:image2"],
                tool_calls=[Dict("id" => "123", "function" => Dict("name" => "test", "arguments" => "{}"))]
            )
            @test msg.images == ["base64:image1", "base64:image2"]
            @test msg.tool_calls[1]["id"] == "123"
        end

        @testset "ChatRequest" begin
            # Valid ChatRequest
            msg = ChatMessage(role="user", content="Hello")
            req = ChatRequest(model="qwen2.5:0.5b", messages=[msg])
            @test req.model == "qwen2.5:0.5b"
            @test req.messages == [msg]
            @test req.stream == false
            @test req.format === nothing
            @test req.raw == false

            # With optional parameters
            req = ChatRequest(
                model="qwen2.5:0.5b",
                messages=[msg],
                stream=true,
                format="json",
                raw=true
            )
            @test req.stream == true
            @test req.format == "json"
            @test req.raw == true


            # Invalid stream type
            @test_throws MethodError ChatRequest(model="qwen2.5:0.5b", messages=[msg], stream="not_bool")
        end

        @testset "ChatResponse" begin
            # Create a valid response
            now = TimeZones.now(tz"UTC")
            msg = ChatMessage(role="assistant", content="Response content")
            response = ChatResponse(
                model="qwen2.5:0.5b",
                created_at=now,
                message=msg,
                done=true,
                done_reason="stop",
                total_duration=123456789,
                load_duration=123456,
                prompt_eval_count=10,
                prompt_eval_duration=12345,
                eval_count=5,
                eval_duration=54321
            )

            @test response.model == "qwen2.5:0.5b"
            @test response.created_at == now
            @test response.message.content == "Response content"
            @test response.done == true
            @test response.done_reason == "stop"

            # Test numeric fields
            @test response.total_duration == 123456789
            @test response.load_duration == 123456
            @test response.prompt_eval_count == 10
            @test response.prompt_eval_duration == 12345
            @test response.eval_count == 5
            @test response.eval_duration == 54321
        end

        @testset "EmbeddingRequest" begin
            # Valid with prompt
            req = EmbeddingRequest(model="qwen3:1.7b", prompt="Test text")
            @test req.model == "qwen3:1.7b"
            @test req.prompt == "Test text"
            @test req.input === nothing

            # Valid with input array
            req = EmbeddingRequest(model="qwen3:1.7b", input=["Text 1", "Text 2"])
            @test req.model == "qwen3:1.7b"
            @test req.input == ["Text 1", "Text 2"]
            @test req.prompt === nothing


        end

        @testset "EmbeddingResponse" begin
            # Create a valid response
            embedding = rand(Float32, 384)  # Typical embedding dimension
            response = EmbeddingResponse(embedding=embedding)
            @test response.embedding == embedding
            @test length(response.embedding) == 384
        end

        @testset "GenRequest" begin
            # Basic valid request
            req = GenRequest(model="qwen2.5:0.5b", prompt="Hello")
            @test req.model == "qwen2.5:0.5b"
            @test req.prompt == "Hello"
            @test req.stream == false

            # With optional parameters
            req = GenRequest(
                model="qwen2.5:0.5b",
                prompt="Hello",
                suffix="Goodbye",
                format="json",
                options=Dict("temperature" => 0.7, "num_ctx" => 4096),
                system="You are a helpful assistant",
                template="{{.System}}{{.Prompt}}",
                stream=true,
                raw=true,
                keep_alive="5m",
                context=[1, 2, 3, 4, 5]
            )

            @test req.suffix == "Goodbye"
            @test req.format == "json"
            @test req.options["temperature"] == 0.7
            @test req.system == "You are a helpful assistant"
            @test req.template == "{{.System}}{{.Prompt}}"
            @test req.stream == true
            @test req.raw == true
            @test req.keep_alive == "5m"
            @test req.context == [1, 2, 3, 4, 5]

            
        end

        @testset "GenResponse" begin
            # Create a valid response
            now = TimeZones.now(tz"UTC")
            response = GenResponse(
                model="qwen2.5:0.5b",
                created_at=now,
                response="Generated text",
                done=true,
                context=[1, 2, 3],
                total_duration=123456789,
                load_duration=123456,
                prompt_eval_count=10,
                prompt_eval_duration=12345,
                eval_count=5,
                eval_duration=54321,
                done_reason="stop"
            )

            @test response.model == "qwen2.5:0.5b"
            @test response.created_at == now
            @test response.response == "Generated text"
            @test response.done == true
            @test response.context == [1, 2, 3]
            @test response.done_reason == "stop"

            # Test numeric fields
            @test response.total_duration == 123456789
            @test response.load_duration == 123456
            @test response.prompt_eval_count == 10
            @test response.prompt_eval_duration == 12345
            @test response.eval_count == 5
            @test response.eval_duration == 54321
        end

        @testset "ModelData" begin
            # Create a valid model data
            modified_at = ZonedDateTime(2024, 5, 20, 12, 34, 56, tz"UTC")
            model = ModelData(
                name="qwen2.5:0.5b",
                modified_at=modified_at,
                size=123456789
            )

            @test model.name == "qwen2.5:0.5b"
            @test model.modified_at == modified_at
            @test model.size == 123456789
        end

        @testset "ModelInfoReq" begin
            # Valid request
            req = ModelInfoReq(name="qwen2.5:0.5b")
            @test req.name == "qwen2.5:0.5b"


        end

        @testset "ModelInfoResponse" begin
            # Create a valid response
            response = ModelInfoResponse(
                license="MIT",
                modelfile="FROM qwen2.5:0.5b",
                parameters="num_ctx: 4096",
                template="{{.System}}{{.Prompt}}",
                details=Dict("family" => "qwen", "parameter_size" => "0.5B")
            )

            @test response.license == "MIT"
            @test response.modelfile == "FROM qwen2.5:0.5b"
            @test response.parameters == "num_ctx: 4096"
            @test response.template == "{{.System}}{{.Prompt}}"
            @test response.details["family"] == "qwen"
        end

        @testset "VersionResponse" begin
            # Create a valid response
            response = VersionResponse(version="0.1.36")
            @test response.version == "0.1.36"
        end
    end

    @testset "Client initialization" begin


        # Default URL
        client_default = OllamaClient(OLLAMA_DEFAULT_URL)
        @test client_default.base_url == OLLAMA_DEFAULT_URL

        # Invalid URL format
        @test_throws ArgumentError OllamaClient("invalid-url")
 
        # Test show method
        io = IOBuffer()
        show(io, client_default)
        output = String(take!(io))
        @test occursin("OllamaClient(Local connection)", output)
        @test occursin("URL: http://localhost:11434", output)
    end

    if is_ollama_running()


        @info "Ollama server detected at http://localhost:11434. Running API integration tests..."
        client = OllamaClient(OLLAMA_DEFAULT_URL)

        @testset "API endpoints" begin
            @testset "Version endpoint" begin
                version = get_version(client)
                @test isa(version, String)
                @test !isempty(version)
                @info "Ollama version: $version"

                # Verbose mode
                version_verbose = get_version(client; verbose=true)
                @test isa(version_verbose, VersionResponse)
                @test !isnothing(version_verbose.version)
                @test version_verbose.version == version
            end

            @testset "Model listing" begin
                models = list_local_models(client)
                @test isa(models, Vector)
                @test all(m -> isa(m, ModelData), models)

                if !isempty(models)
                    @info "Found $(length(models)) models. Using $(models[1].name) for testing."
                    @test !isnothing(models[1].name)
                    @test !isnothing(models[1].size)
                    @test !isnothing(models[1].modified_at)

                    # Verbose mode
                    models_verbose = list_local_models(client; verbose=true)
                    @test isa(models_verbose, ListModelsResponse)
                    @test isa(models_verbose.models, Vector)
                    @test length(models_verbose.models) == length(models)
                else
                    @warn "No models found. Some tests will be skipped."
                end
            end

            # Only run model-specific tests if there's at least one model available
            test_model = get_test_model(client)
            #test_model = "qwen2.5:0.5b"
            if test_model !== nothing
                @testset "Model information" begin
                    model_info = show_model_information(client, ModelInfoReq(name=test_model))
                    @test isa(model_info, ModelInfoResponse)

                    # Not all models have a license, but they should have at least some info
                    @test !isnothing(model_info.modelfile) ||
                          !isnothing(model_info.parameters) ||
                          !isnothing(model_info.template)
                end

                @testset "Chat completions" begin
                    # Test standard response
                    msg = ChatMessage(role="user", content="What is Julia programming language in one sentence?")
                    req = ChatRequest(model=test_model, messages=[msg])

                    # Standard response
                    response = generate_chat_completion(client, req)
                    @test isa(response, String)
                    @test !isempty(response)

                   
                end

                @testset "Text generation" begin
                    gen_req = GenRequest(
                        model=test_model,
                        prompt="What is Julia programming language in one sentence?",
                        options=Dict("temperature" => 0.3)
                    )
                    response = generate_completion(client, gen_req)
                    @test isa(response, String)
                    @test !isempty(response)
                    @info "Text generation response: $response"
                end
            else
                @info "No models available for testing. Skipping model-specific tests."
            end

            # Test embeddings if we have an embedding-capable model
            embedding_model = get_embedding_model(client)
            if embedding_model !== nothing
                @testset "Embeddings" begin
                    embed_req = EmbeddingRequest(
                        model=embedding_model,
                        prompt="Julia is a high-level, high-performance programming language."
                    )
                    embeddings = generate_embeddings(client, embed_req)
                    @test isa(embeddings, Vector{Float32})
                    @test !isempty(embeddings)
                    @info "Generated embedding of dimension $(length(embeddings))"

                    # Verbose mode
                    embeddings_verbose = generate_embeddings(client, embed_req; verbose=true)
                    @test isa(embeddings_verbose, EmbeddingResponse)
                    @test embeddings_verbose.embedding == embeddings
                end
            else
                @info "No embedding-capable model found, skipping embeddings test"
            end
        end
    else
        @info "Skipping tests that require a running Ollama instance"
    end

end
