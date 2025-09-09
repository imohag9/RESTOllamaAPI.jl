
using URIs
struct OllamaClient

    base_url::String
    _api::OpenAPI.Clients.Client
    function OllamaClient(base_url::String)

        url = URI(base_url);
        URIs.isvalid(url);
        _api = OpenAPI.Clients.Client(base_url)
        new(base_url, _api)
    end 
end

function Base.show(io::IO, client::OllamaClient)

    
    
    print(io, "OllamaClient(Local connection)")

    print(io, "\n├─ URL: ", client.base_url)


end

export OllamaClient