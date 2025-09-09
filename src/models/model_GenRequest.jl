

"""GenRequest

    GenRequest(;
        model=nothing,
        prompt=nothing,
        suffix=nothing,
        images=nothing,
        format=nothing,
        options=nothing,
        system=nothing,
        template=nothing,
        stream=nothing,
        raw=nothing,
        keep_alive=nothing,
        context=nothing,
    )

    - model::String : The model name
    - prompt::String : The prompt to generate a response for
    - suffix::String : The text after the model response
    - images::Vector{String} : A list of base64-encoded images (for multimodal models such as llava)
    - format::String : The format to return a response in. Format can be json or a JSON schema
    - options::Any : Additional model parameters listed in the documentation for the Modelfile such as temperature
    - system::String : System message to (overrides what is defined in the Modelfile)
    - template::String : The prompt template to use (overrides what is defined in the Modelfile)
    - stream::Bool : If false the response will be returned as a single response object, rather than a stream of objects
    - raw::Bool : If true no formatting will be applied to the prompt. You may choose to use the raw parameter if you are specifying a full templated prompt in your request to the API
    - keep_alive::String : Controls how long the model will stay loaded into memory following the request
    - context::Vector{Int64} : The context parameter returned from a previous request to /generate, this can be used to keep a short conversational memory
"""
Base.@kwdef mutable struct GenRequest <: OpenAPI.APIModel
    model::Union{Nothing, String} = nothing
    prompt::Union{Nothing, String} = nothing
    suffix::Union{Nothing, String} = nothing
    images::Union{Nothing, Vector{String}} = nothing
    format::Union{Nothing, String} = nothing
    options::Union{Nothing, Any} = nothing
    system::Union{Nothing, String} = nothing
    template::Union{Nothing, String} = nothing
    stream::Union{Nothing, Bool} = false
    raw::Union{Nothing, Bool} = nothing
    keep_alive::Union{Nothing, String} = nothing
    context::Union{Nothing, Vector{Int64}} = nothing

    function GenRequest(model, prompt, suffix, images, format, options, system, template, stream, raw, keep_alive, context, )
        o = new(model, prompt, suffix, images, format, options, system, template, stream, raw, keep_alive, context, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type GenRequest

const _property_types_GenRequest = Dict{Symbol,String}(Symbol("model")=>"String", Symbol("prompt")=>"String", Symbol("suffix")=>"String", Symbol("images")=>"Vector{String}", Symbol("format")=>"String", Symbol("options")=>"Any", Symbol("system")=>"String", Symbol("template")=>"String", Symbol("stream")=>"Bool", Symbol("raw")=>"Bool", Symbol("keep_alive")=>"String", Symbol("context")=>"Vector{Int64}", )
OpenAPI.property_type(::Type{ GenRequest }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_GenRequest[name]))}

function OpenAPI.check_required(o::GenRequest)
    true
end

function OpenAPI.validate_properties(o::GenRequest)
    OpenAPI.validate_property(GenRequest, Symbol("model"), o.model)
    OpenAPI.validate_property(GenRequest, Symbol("prompt"), o.prompt)
    OpenAPI.validate_property(GenRequest, Symbol("suffix"), o.suffix)
    OpenAPI.validate_property(GenRequest, Symbol("images"), o.images)
    OpenAPI.validate_property(GenRequest, Symbol("format"), o.format)
    OpenAPI.validate_property(GenRequest, Symbol("options"), o.options)
    OpenAPI.validate_property(GenRequest, Symbol("system"), o.system)
    OpenAPI.validate_property(GenRequest, Symbol("template"), o.template)
    OpenAPI.validate_property(GenRequest, Symbol("stream"), o.stream)
    OpenAPI.validate_property(GenRequest, Symbol("raw"), o.raw)
    OpenAPI.validate_property(GenRequest, Symbol("keep_alive"), o.keep_alive)
    OpenAPI.validate_property(GenRequest, Symbol("context"), o.context)
end

function OpenAPI.validate_property(::Type{ GenRequest }, name::Symbol, val)












end
