

"""GenResponse

    GenResponse(;
        model=nothing,
        created_at=nothing,
        response=nothing,
        done=nothing,
        context=nothing,
        total_duration=nothing,
        load_duration=nothing,
        prompt_eval_count=nothing,
        prompt_eval_duration=nothing,
        eval_count=nothing,
        eval_duration=nothing,
        done_reason=nothing,
    )

    - model::String : The model name
    - created_at::ZonedDateTime : The time the response was created
    - response::String : The response from the model
    - done::Bool : Whether the generation is done
    - context::Vector{Int64} : An encoding of the conversation used in this response, this can be sent in the next request to keep a conversational memory
    - total_duration::Int64 : Time spent generating the response in nanoseconds
    - load_duration::Int64 : Time spent in nanoseconds loading the model
    - prompt_eval_count::Int64 : Number of tokens in the prompt
    - prompt_eval_duration::Int64 : Time spent in nanoseconds evaluating the prompt
    - eval_count::Int64 : Number of tokens in the response
    - eval_duration::Int64 : Time in nanoseconds spent generating the response
    - done_reason::String : The reason the generation is done
"""
Base.@kwdef mutable struct GenResponse <: OpenAPI.APIModel
    model::Union{Nothing, String} = nothing
    created_at::Union{Nothing, ZonedDateTime} = nothing
    response::Union{Nothing, String} = nothing
    done::Union{Nothing, Bool} = nothing
    context::Union{Nothing, Vector{Int64}} = nothing
    total_duration::Union{Nothing, Int64} = nothing
    load_duration::Union{Nothing, Int64} = nothing
    prompt_eval_count::Union{Nothing, Int64} = nothing
    prompt_eval_duration::Union{Nothing, Int64} = nothing
    eval_count::Union{Nothing, Int64} = nothing
    eval_duration::Union{Nothing, Int64} = nothing
    done_reason::Union{Nothing, String} = nothing

    function GenResponse(model, created_at, response, done, context, total_duration, load_duration, prompt_eval_count, prompt_eval_duration, eval_count, eval_duration, done_reason, )
        o = new(model, created_at, response, done, context, total_duration, load_duration, prompt_eval_count, prompt_eval_duration, eval_count, eval_duration, done_reason, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type GenResponse

const _property_types_GenResponse = Dict{Symbol,String}(Symbol("model")=>"String", Symbol("created_at")=>"ZonedDateTime", Symbol("response")=>"String", Symbol("done")=>"Bool", Symbol("context")=>"Vector{Int64}", Symbol("total_duration")=>"Int64", Symbol("load_duration")=>"Int64", Symbol("prompt_eval_count")=>"Int64", Symbol("prompt_eval_duration")=>"Int64", Symbol("eval_count")=>"Int64", Symbol("eval_duration")=>"Int64", Symbol("done_reason")=>"String", )
OpenAPI.property_type(::Type{ GenResponse }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_GenResponse[name]))}

function OpenAPI.check_required(o::GenResponse)
    true
end

function OpenAPI.validate_properties(o::GenResponse)
    OpenAPI.validate_property(GenResponse, Symbol("model"), o.model)
    OpenAPI.validate_property(GenResponse, Symbol("created_at"), o.created_at)
    OpenAPI.validate_property(GenResponse, Symbol("response"), o.response)
    OpenAPI.validate_property(GenResponse, Symbol("done"), o.done)
    OpenAPI.validate_property(GenResponse, Symbol("context"), o.context)
    OpenAPI.validate_property(GenResponse, Symbol("total_duration"), o.total_duration)
    OpenAPI.validate_property(GenResponse, Symbol("load_duration"), o.load_duration)
    OpenAPI.validate_property(GenResponse, Symbol("prompt_eval_count"), o.prompt_eval_count)
    OpenAPI.validate_property(GenResponse, Symbol("prompt_eval_duration"), o.prompt_eval_duration)
    OpenAPI.validate_property(GenResponse, Symbol("eval_count"), o.eval_count)
    OpenAPI.validate_property(GenResponse, Symbol("eval_duration"), o.eval_duration)
    OpenAPI.validate_property(GenResponse, Symbol("done_reason"), o.done_reason)
end

function OpenAPI.validate_property(::Type{ GenResponse }, name::Symbol, val)


    if name === Symbol("created_at")
        OpenAPI.validate_param(name, "GenResponse", :format, val, "date-time")
    end




    if name === Symbol("total_duration")
        OpenAPI.validate_param(name, "GenResponse", :format, val, "int64")
    end

    if name === Symbol("load_duration")
        OpenAPI.validate_param(name, "GenResponse", :format, val, "int64")
    end


    if name === Symbol("prompt_eval_duration")
        OpenAPI.validate_param(name, "GenResponse", :format, val, "int64")
    end


    if name === Symbol("eval_duration")
        OpenAPI.validate_param(name, "GenResponse", :format, val, "int64")
    end

end
