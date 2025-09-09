

"""ModelInfoResponse

    ModelInfoResponse(;
        license=nothing,
        modelfile=nothing,
        parameters=nothing,
        template=nothing,
        details=nothing,
    )

    - license::String : The license of the model
    - modelfile::String : The content of the Modelfile
    - parameters::String : The parameters of the model
    - template::String : The template of the model
    - details::Any : Additional details about the model
"""
Base.@kwdef mutable struct ModelInfoResponse <: OpenAPI.APIModel
    license::Union{Nothing, String} = nothing
    modelfile::Union{Nothing, String} = nothing
    parameters::Union{Nothing, String} = nothing
    template::Union{Nothing, String} = nothing
    details::Union{Nothing, Any} = nothing

    function ModelInfoResponse(license, modelfile, parameters, template, details, )
        o = new(license, modelfile, parameters, template, details, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ModelInfoResponse

const _property_types_ModelInfoResponse = Dict{Symbol,String}(Symbol("license")=>"String", Symbol("modelfile")=>"String", Symbol("parameters")=>"String", Symbol("template")=>"String", Symbol("details")=>"Any", )
OpenAPI.property_type(::Type{ ModelInfoResponse }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ModelInfoResponse[name]))}

function OpenAPI.check_required(o::ModelInfoResponse)
    true
end

function OpenAPI.validate_properties(o::ModelInfoResponse)
    OpenAPI.validate_property(ModelInfoResponse, Symbol("license"), o.license)
    OpenAPI.validate_property(ModelInfoResponse, Symbol("modelfile"), o.modelfile)
    OpenAPI.validate_property(ModelInfoResponse, Symbol("parameters"), o.parameters)
    OpenAPI.validate_property(ModelInfoResponse, Symbol("template"), o.template)
    OpenAPI.validate_property(ModelInfoResponse, Symbol("details"), o.details)
end

function OpenAPI.validate_property(::Type{ ModelInfoResponse }, name::Symbol, val)





end
