-- Keep the thank-you in the player's own log and show it once per Lua session.
local logged = false

Events.OnGameStart.Add(function()
    if logged or isServer() then return end
    logged = true
    print("[BucketCookIt] Thanks for playing Bucket - Cook It and supporting GSVS UK ACM! " ..
        "Visit our GitHub for ways to support the project: https://github.com/xboxnuker-rgb/Bucket-Cook_It#support")
end)
