

"""ListModelsResponse

    ListModelsResponse(;
        models=nothing,
    )

    - models::Vector{ModelData}
"""
Base.@kwdef mutable struct ListModelsResponse <: OpenAPI.APIModel
    models::Union{Nothing, Vector} = nothing # spec type: Union{ Nothing, Vector{ModelData} }

    function ListModelsResponse(models, )
        o = new(models, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ListModelsResponse

const _property_types_ListModelsResponse = Dict{Symbol,String}(Symbol("models")=>"Vector{ModelData}", )
OpenAPI.property_type(::Type{ ListModelsResponse }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ListModelsResponse[name]))}

function OpenAPI.check_required(o::ListModelsResponse)
    true
end

function OpenAPI.validate_properties(o::ListModelsResponse)
    OpenAPI.validate_property(ListModelsResponse, Symbol("models"), o.models)
end

function OpenAPI.validate_property(::Type{ ListModelsResponse }, name::Symbol, val)

end
