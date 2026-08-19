local remaining = tonumber(redis.call('GET', keys[1]) or '0')
if remaining <= 0 then
    return
end
redis.call('DECR', keys[1])
return 1