

"""ChatMessage

    ChatMessage(;
        role=nothing,
        content=nothing,
        images=nothing,
        tool_calls=nothing,
    )

    - role::String : The role of the message
    - content::String : The content of the message
    - images::Vector{String} : A list of images to include in the message (for multimodal models such as llava)
    - tool_calls::Vector{Any} : A list of tools in JSON that the model wants to use
"""
Base.@kwdef mutable struct ChatMessage <: OpenAPI.APIModel
    role::Union{Nothing, String} = nothing
    content::Union{Nothing, String} = nothing
    images::Union{Nothing, Vector{String}} = nothing
    tool_calls::Union{Nothing, Vector{Any}} = nothing

    function ChatMessage(role, content, images, tool_calls, )
        o = new(role, content, images, tool_calls, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type ChatMessage

const _property_types_ChatMessage = Dict{Symbol,String}(Symbol("role")=>"String", Symbol("content")=>"String", Symbol("images")=>"Vector{String}", Symbol("tool_calls")=>"Vector{Any}", )
OpenAPI.property_type(::Type{ ChatMessage }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_ChatMessage[name]))}

function OpenAPI.check_required(o::ChatMessage)
    true
end

function OpenAPI.validate_properties(o::ChatMessage)
    OpenAPI.validate_property(ChatMessage, Symbol("role"), o.role)
    OpenAPI.validate_property(ChatMessage, Symbol("content"), o.content)
    OpenAPI.validate_property(ChatMessage, Symbol("images"), o.images)
    OpenAPI.validate_property(ChatMessage, Symbol("tool_calls"), o.tool_calls)
end

function OpenAPI.validate_property(::Type{ ChatMessage }, name::Symbol, val)

    if name === Symbol("role")
        OpenAPI.validate_param(name, "ChatMessage", :enum, val, ["system", "user", "assistant", "tool"])
    end




end
