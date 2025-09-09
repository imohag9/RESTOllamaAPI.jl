
using StreamCallbacks
using HTTP

@inline function handle_error_message(
        chunk::StreamChunk; throw_on_error::Bool = false, kwargs...)
    if chunk.event == :error ||
       (isnothing(chunk.event) && !isnothing(chunk.json) &&
        haskey(chunk.json, :error))
        has_error_dict = !isnothing(chunk.json) &&
                         get(chunk.json, :error, nothing) isa AbstractDict
        ## Build the error message
        error_str = if has_error_dict
            join(
                ["$(titlecase(string(k))): $(v)"
                 for (k, v) in pairs(chunk.json.error)],
                ", ")
        else
            string(chunk.data)
        end
        ## Define whether to throw an error
        error_msg = "Error detected in the streaming response: $(error_str)"
        if throw_on_error
            throw(error_msg)
        else
            @warn error_msg
        end
    end
    return nothing
end

function streamed_request!(cb::StreamCallback, url::String, headers,req; kwargs...)

    resp = HTTP.open("POST", url, headers; kwargs...) do stream
        write(stream, OpenAPI.to_json(req))
        HTTP.closewrite(stream)
        isdone = false

        ## messages might be incomplete, so we need to keep track of the spillover
        spillover = ""
        while !eof(stream) || !isdone
            masterchunk = String(readavailable(stream))
            chunks, spillover = StreamCallbacks.extract_chunks(
                cb.flavor, masterchunk; spillover, cb.kwargs...)

            for chunk in chunks
                ## look for errors
                handle_error_message(chunk; throw_on_error=true)
                ## look for termination signal, but process all remaining chunks first
                StreamCallbacks.is_done(cb.flavor, chunk) && (isdone = true)
                ## trigger callback
                StreamCallbacks.callback(cb, chunk)
                ## Write into our CB chunks (for later processing)
                push!(cb, chunk)
            end
        end
        HTTP.closeread(stream)

    end
    ## For estetic reasons, if printing to stdout, we send a newline and flush
    cb.out == stdout && (println(); flush(stdout))

    body = StreamCallbacks.build_response_body(cb.flavor, cb)
    resp.body = OpenAPI.to_json(body)

    return String(resp.body)
end