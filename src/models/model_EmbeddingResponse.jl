

"""EmbeddingResponse

    EmbeddingResponse(;
        embedding=nothing,
    )

    - embedding::Vector{Float32} : The generated embeddings
"""
Base.@kwdef mutable struct EmbeddingResponse <: OpenAPI.APIModel
    embedding::Union{Nothing, Vector{Float32}} = nothing

    function EmbeddingResponse(embedding, )
        o = new(embedding, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type EmbeddingResponse

const _property_types_EmbeddingResponse = Dict{Symbol,String}(Symbol("embedding")=>"Vector{Float32}", )
OpenAPI.property_type(::Type{ EmbeddingResponse }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_EmbeddingResponse[name]))}

function OpenAPI.check_required(o::EmbeddingResponse)
    true
end

function OpenAPI.validate_properties(o::EmbeddingResponse)
    OpenAPI.validate_property(EmbeddingResponse, Symbol("embedding"), o.embedding)
end

function OpenAPI.validate_property(::Type{ EmbeddingResponse }, name::Symbol, val)

end
