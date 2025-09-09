using RESTOllamaAPI
using Documenter

DocMeta.setdocmeta!(RESTOllamaAPI, :DocTestSetup, :(using RESTOllamaAPI); recursive=true)

makedocs(;
    modules=[RESTOllamaAPI],
    checkdocs = :exports,
    authors="imohag9 <souidi.hamza90@gmail.com> and contributors",
    sitename="RESTOllamaAPI.jl",
    format=Documenter.HTML(;
        canonical="https://imohag9.github.io/RESTOllamaAPI.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
        "Getting Started" => "getting-started.md",
        "Client" => "client.md",
        "Generation" => "generation.md",
        "Chat" => "chat.md",
        "Embedding" => "embedding.md",
        "Models" => "api_reference.md",

    ],
)

deploydocs(;
    repo="github.com/imohag9/RESTOllamaAPI.jl",
    devbranch="main",
)
