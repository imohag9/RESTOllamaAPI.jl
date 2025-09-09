

"""VersionResponse

    VersionResponse(;
        version=nothing,
    )

    - version::String : The version of Ollama
"""
Base.@kwdef mutable struct VersionResponse <: OpenAPI.APIModel
    version::Union{Nothing, String} = nothing

    function VersionResponse(version, )
        o = new(version, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type VersionResponse

const _property_types_VersionResponse = Dict{Symbol,String}(Symbol("version")=>"String", )
OpenAPI.property_type(::Type{ VersionResponse }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_VersionResponse[name]))}

function OpenAPI.check_required(o::VersionResponse)
    true
end

function OpenAPI.validate_properties(o::VersionResponse)
    OpenAPI.validate_property(VersionResponse, Symbol("version"), o.version)
end

function OpenAPI.validate_property(::Type{ VersionResponse }, name::Symbol, val)

end
