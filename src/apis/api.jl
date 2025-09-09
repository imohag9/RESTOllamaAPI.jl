include("streams.jl")
const STATUS_SUCCESS = 200


const _returntypes_generate_chat_completion = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => ChatResponse,
)

function _oacinternal_generate_chat_completion(client::OllamaClient, chat_request::ChatRequest)
    _ctx = OpenAPI.Clients.Ctx(client._api, "POST", _returntypes_generate_chat_completion, "/api/chat", [], chat_request)
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, ["application/json",])
    return _ctx
end

"""Generate a chat completion

Params:
- chat_request::ChatRequest (required)

Return: ChatResponse, OpenAPI.Clients.ApiResponse
"""
function generate_chat_completion(client::OllamaClient, chat_request::ChatRequest; verbose::Bool=false)
    if chat_request.stream
        url = client._api.root * "/api/chat"
        headers = [
            "Content-Type" => "application/x-ndjson",]

        # Create a StreamCallback object
        cb = StreamCallback(out=stdout, flavor=OllamaStream())
        response = streamed_request!(cb, url, headers, chat_request)
        if verbose
            return response
        else
            return nothing
        end
    else
        _ctx = _oacinternal_generate_chat_completion(client, chat_request)
        try
            result = OpenAPI.Clients.exec(_ctx)
            if result[2].status ≠ STATUS_SUCCESS
                "Error : $(result[2].message)"
            else
                response = verbose ? result[1] : result[1].message.content
                return response
            end

        catch e
            if e isa OpenAPI.Clients.ApiException
                error(e.error.message)
            else
                rethrow()
            end
        end
    end

end


const _returntypes_generate_completion = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => GenResponse,
)

function _oacinternal_generate_completion(client::OllamaClient, gen_request::GenRequest)
    _ctx = OpenAPI.Clients.Ctx(client._api, "POST", _returntypes_generate_completion, "/api/generate", [], gen_request)
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, ["application/json",])
    return _ctx
end

"""Generate a completion

Params:
- gen_request::GenRequest (required)

Return: GenResponse, OpenAPI.Clients.ApiResponse
"""
function generate_completion(client::OllamaClient, gen_request::GenRequest)
    _ctx = _oacinternal_generate_completion(client, gen_request)
    try
        result = OpenAPI.Clients.exec(_ctx)
        if result[2].status ≠ STATUS_SUCCESS
            "Error : $(result[2].message)"
        else

            return result[1].response
        end

    catch e
        if e isa OpenAPI.Clients.ApiException
            error(e.error.message)
        else
            rethrow()
        end
    end
end



const _returntypes_generate_embeddings = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => EmbeddingResponse,
)

function _oacinternal_generate_embeddings(client::OllamaClient, embedding_request::EmbeddingRequest)
    _ctx = OpenAPI.Clients.Ctx(client._api, "POST", _returntypes_generate_embeddings, "/api/embeddings", [], embedding_request)
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, ["application/json",])
    return _ctx
end

"""Generate Embeddings

Params:
- embedding_request::EmbeddingRequest (required)

Return: EmbeddingResponse, OpenAPI.Clients.ApiResponse
"""
function generate_embeddings(client::OllamaClient, embedding_request::EmbeddingRequest; verbose::Bool=false)
    _ctx = _oacinternal_generate_embeddings(client, embedding_request)
    try
        result = OpenAPI.Clients.exec(_ctx)
        if result[2].status ≠ STATUS_SUCCESS
            "Error : $(result[2].message)"
        else
            response = verbose ? result[1] : result[1].embedding
            return response
        end

    catch e
        if e isa OpenAPI.Clients.ApiException
            error(e.error.message)
        else
            rethrow()
        end
    end
end


const _returntypes_get_version = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => VersionResponse,
)

function _oacinternal_get_version(client::OllamaClient)
    _ctx = OpenAPI.Clients.Ctx(client._api, "GET", _returntypes_get_version, "/api/version", [])
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, [])
    return _ctx
end

"""Version

Params:

Return: VersionResponse, OpenAPI.Clients.ApiResponse
"""
function get_version(client::OllamaClient; verbose::Bool=false)
    _ctx = _oacinternal_get_version(client)
    try
        result = OpenAPI.Clients.exec(_ctx)
        if result[2].status ≠ STATUS_SUCCESS
            "Error : $(result[2].message)"
        else
            response = verbose ? result[1] : result[1].version
            return response
        end

    catch e
        if e isa OpenAPI.Clients.ApiException
            error(e.error.message)
        else
            rethrow()
        end
    end
end



const _returntypes_list_local_models = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => ListModelsResponse,
)

function _oacinternal_list_local_models(client::OllamaClient)
    _ctx = OpenAPI.Clients.Ctx(client._api, "GET", _returntypes_list_local_models, "/api/tags", [])
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, [])
    return _ctx
end

"""List Local Models

Params:

Return: ListModelsResponse, OpenAPI.Clients.ApiResponse
"""
function list_local_models(client::OllamaClient; verbose::Bool=false)
    _ctx = _oacinternal_list_local_models(client)
    try
        result = OpenAPI.Clients.exec(_ctx)
        if result[2].status ≠ STATUS_SUCCESS
            "Error : $(result[2].message)"
        else
            response = verbose ? result[1] : result[1].models
            return response
        end

    catch e
        if e isa OpenAPI.Clients.ApiException
            error(e.error.message)
        else
            rethrow()
        end
    end
end



const _returntypes_show_model_information = Dict{Regex,Type}(
    Regex("^" * replace("200", "x" => ".") * "\$") => ModelInfoResponse,
)

function _oacinternal_show_model_information(client::OllamaClient, show_model_information_request::ModelInfoReq)
    _ctx = OpenAPI.Clients.Ctx(client._api, "POST", _returntypes_show_model_information, "/api/show", [], show_model_information_request)
    OpenAPI.Clients.set_header_accept(_ctx, ["application/json",])
    OpenAPI.Clients.set_header_content_type(_ctx, ["application/json",])
    return _ctx
end

"""Show Model Information

Params:
- show_model_information_request::ModelInfoReq (required)

Return: ModelInfoResponse, OpenAPI.Clients.ApiResponse
"""
function show_model_information(client::OllamaClient, show_model_information_request::ModelInfoReq)
    _ctx = _oacinternal_show_model_information(client, show_model_information_request)
    try
        result = OpenAPI.Clients.exec(_ctx)
        if result[2].status ≠ STATUS_SUCCESS
            "Error : $(result[2].message)"
        else

            return result[1]
        end

    catch e
        if e isa OpenAPI.Clients.ApiException
            error(e.error.message)
        else
            rethrow()
        end
    end
end



export generate_chat_completion
export generate_completion
export generate_embeddings
export get_version
export list_local_models
export show_model_information
