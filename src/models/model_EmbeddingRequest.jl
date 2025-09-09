

"""EmbeddingRequest

    EmbeddingRequest(;
        model=nothing,
        prompt=nothing,
        input=nothing,
    )

    - model::String : The model name
    - prompt::String : The prompt to generate embeddings for
    - input::Vector{String} : The input texts to generate embeddings for
"""
Base.@kwdef mutable struct EmbeddingRequest <: OpenAPI.APIModel
    model::Union{Nothing, String} = nothing
    prompt::Union{Nothing, String} = nothing
    input::Union{Nothing, Vector{String}} = nothing

    function EmbeddingRequest(model, prompt, input, )
        o = new(model, prompt, input, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type EmbeddingRequest

const _property_types_EmbeddingRequest = Dict{Symbol,String}(Symbol("model")=>"String", Symbol("prompt")=>"String", Symbol("input")=>"Vector{String}", )
OpenAPI.property_type(::Type{ EmbeddingRequest }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_EmbeddingRequest[name]))}

function OpenAPI.check_required(o::EmbeddingRequest)
    true
end

function OpenAPI.validate_properties(o::EmbeddingRequest)
    OpenAPI.validate_property(EmbeddingRequest, Symbol("model"), o.model)
    OpenAPI.validate_property(EmbeddingRequest, Symbol("prompt"), o.prompt)
    OpenAPI.validate_property(EmbeddingRequest, Symbol("input"), o.input)
end

function OpenAPI.validate_property(::Type{ EmbeddingRequest }, name::Symbol, val)



end
