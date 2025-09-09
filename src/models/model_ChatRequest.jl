

"""ChatRequest

    ChatRequest(;
        model=nothing,
        messages=nothing,
        tools=nothing,
    )

    - model::String : The model name
    - messages::Vector{ChatMessage} : The messages of the chat, this can be used to keep a chat memory
    - tools::Vector{Any} : List of tools in JSON for the model to use if supported
"""
Base.@kwdef mutable struct ChatRequest <: OpenAPI.APIModel
    model::Union{Nothing, String} = nothing
    messages::Union{Nothing,  Vector{ChatMessage}} = nothing # spec type: Union{ Nothing, }
    tools::Union{Nothing, Vector{Any}} = nothing
    stream::Union{Nothing, Bool} = false
    format::Union{Nothing, String} = nothing
    raw::Union{Nothing, Bool} = false

    function ChatRequest(model, messages, tools,stream,format,raw, )
        o = new(model, messages, tools,stream,format,raw, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ChatRequest

const _property_types_ChatRequest = Dict{Symbol,String}(Symbol("model")=>"String", Symbol("messages")=>"Vector{ChatMessage}", Symbol("tools")=>"Vector{Any}",Symbol("format")=>"String",Symbol("raw")=>"String", )
OpenAPI.property_type(::Type{ ChatRequest }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ChatRequest[name]))}

function OpenAPI.check_required(o::ChatRequest)
    true
end

function OpenAPI.validate_properties(o::ChatRequest)
    OpenAPI.validate_property(ChatRequest, Symbol("model"), o.model)
    OpenAPI.validate_property(ChatRequest, Symbol("messages"), o.messages)
    OpenAPI.validate_property(ChatRequest, Symbol("tools"), o.tools)
    OpenAPI.validate_property(ChatRequest, Symbol("stream"), o.stream)
    OpenAPI.validate_property(ChatRequest, Symbol("format"), o.format)
    OpenAPI.validate_property(ChatRequest, Symbol("raw"), o.raw)
end

function OpenAPI.validate_property(::Type{ ChatRequest }, name::Symbol, val)



end
