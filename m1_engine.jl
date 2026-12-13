function parse_route(path)
    slices = split(path,'/')
    
    version,resource,id = slices[3:end]
    res = (version = version,resource = resource,id = id)
    return res
end
table = Dict{String,String}()
function register_route!(table::Dict{String,String},method,path;prefix = "/api")
    key =  "$(uppercase(method)) $prefix$path"  
    table[key] =  "handler_$path"

    return table
    


end

println(register_route!(table,"POST","/v1/users/1"))
temp = copy(table)
temp["wkufwgui"] = "uuqu"
println(temp)
println(table)
println(parse_route("/api/v1/orders/42"))
println(typeof(parse_route("/api/v1/orders/42").version))


rows = ((id = 1,name = "Teja ",active = true),(id= 2,name =" harenDra",active = false),(id = 3,name = "leela",active = false))

function active_usernames(rows)
    #filter the active users first in the rows
    filtered = [row.name for row in rows if row.active == true]
    println("active_users:",typeof(filtered))
    #create the final stripped and uppercase versions of the names 
    final = filtered  .|>strip .|> uppercase
    println(typeof(final))

    return final
end

println(active_usernames(rows))

function with_audit(fn,label)
    println("START $label")
    try
        res = fn()
        return res
   
    finally 
    println("END $label")
    end

end

(;status,body) = with_audit("label007") do 
    return (status = 200,body = "ok")
end

println("$status, $body")

