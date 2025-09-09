

"""showModelInformation_request

    ModelInfoReq(;
        name=nothing,
    )

    - name::String : The name of the model
"""
Base.@kwdef mutable struct ModelInfoReq <: OpenAPI.APIModel
    name::Union{Nothing, String} = nothing

    function ModelInfoReq(name, )
        o = new(name, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ModelInfoReq

const _property_types_ModelInfoReq = Dict{Symbol,String}(Symbol("name")=>"String", )
OpenAPI.property_type(::Type{ ModelInfoReq }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ModelInfoReq[name]))}

function OpenAPI.check_required(o::ModelInfoReq)
    o.name === nothing && (return false)
    true
end

function OpenAPI.validate_properties(o::ModelInfoReq)
    OpenAPI.validate_property(ModelInfoReq, Symbol("name"), o.name)
end

function OpenAPI.validate_property(::Type{ ModelInfoReq }, name::Symbol, val)

end
