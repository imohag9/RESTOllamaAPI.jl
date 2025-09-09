

"""ModelData

    ModelData(;
        name=nothing,
        modified_at=nothing,
        size=nothing,
    )

    - name::String : The name of the model
    - modified_at::ZonedDateTime : The time the model was last modified
    - size::Int64 : The size of the model in bytes
"""
Base.@kwdef mutable struct ModelData <: OpenAPI.APIModel
    name::Union{Nothing, String} = nothing
    modified_at::Union{Nothing, ZonedDateTime} = nothing
    size::Union{Nothing, Int64} = nothing

    function ModelData(name, modified_at, size, )
        o = new(name, modified_at, size, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ModelData

const _property_types_ModelData = Dict{Symbol,String}(Symbol("name")=>"String", Symbol("modified_at")=>"ZonedDateTime", Symbol("size")=>"Int64", )
OpenAPI.property_type(::Type{ ModelData }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ModelData[name]))}

function OpenAPI.check_required(o::ModelData)
    true
end

function OpenAPI.validate_properties(o::ModelData)
    OpenAPI.validate_property(ModelData, Symbol("name"), o.name)
    OpenAPI.validate_property(ModelData, Symbol("modified_at"), o.modified_at)
    OpenAPI.validate_property(ModelData, Symbol("size"), o.size)
end

function OpenAPI.validate_property(::Type{ ModelData }, name::Symbol, val)


    if name === Symbol("modified_at")
        OpenAPI.validate_param(name, "ModelData", :format, val, "date-time")
    end

    if name === Symbol("size")
        OpenAPI.validate_param(name, "ModelData", :format, val, "int64")
    end
end
