-- One atomic operation on the shared Redis clock. Store fractional tokens as ms.
local capacity = tonumber(ARGV[1])
local period = tonumber(ARGV[2])
local full = capacity * period
local clock = redis.call('TIME')
local now = tonumber(clock[1]) * 1000 + math.floor(tonumber(clock[2]) / 1000)
local state = redis.call('HMGET', KEYS[1], 'credit', 'at')
local credit = full
if state[1] then
  credit = math.min(full, tonumber(state[1]) + math.max(0, now - tonumber(state[2])))
end
-- A negative result means denied and encodes the remaining wait in milliseconds.
if credit < period then
  return credit - period
end
credit = credit - period
redis.call('HSET', KEYS[1], 'credit', credit, 'at', now)
redis.call('PEXPIRE', KEYS[1], full)
return math.floor(credit / period)
