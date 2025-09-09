module RESTOllamaAPI
using Dates, TimeZones
using OpenAPI
using OpenAPI.Clients
using StreamCallbacks



include("models.jl")
include("client.jl")
include("apis/api.jl")


end
