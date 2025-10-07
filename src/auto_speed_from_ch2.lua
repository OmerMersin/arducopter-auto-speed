-- filepath: /arducopter-auto-speed/arducopter-auto-speed/src/auto_speed_from_ch2.lua
-- auto_speed_from_ch2.lua (ArduCopter)
-- Map an RC input (default CH2) to WPNAV_SPEED while in AUTO mode.
-- Units: WPNAV_SPEED is cm/s. We work in m/s and convert.

local RC_CH = 2 
local MODE_AUTO = 3
local MIN_MPS, MAX_MPS = 0.1, 10.0
local DEADBAND_MPS = 0.3
local WRITE_PERIOD_MS = 300

local last_mps = -1
local last_write = 0

local function clamp(x, lo, hi)
  if x < lo then
    return lo
  end
  if x > hi then
    return hi
  end
  return x
end

local function map(x, in0, in1, out0, out1)
  if x <= in0 then
    return out0
  end
  if x >= in1 then
    return out1
  end
  return out0 + (x - in0) * (out1 - out0) / (in1 - in0)
end

local function now_ms()
  return millis():toint()
end

local function set_wpnv_speed(mps)
  local cms = math.floor(mps * 100 + 0.5)
  local ok = param:set("WPNAV_SPEED", cms)
  if ok then
    gcs:send_text(6, string.format("AUTO speed -> %.1f m/s (%d cm/s)", mps, cms))
  else
    gcs:send_text(3, "Lua: failed to set WPNAV_SPEED")
  end
  return ok
end

local function schedule(delay_ms)
  return update, delay_ms
end

function update()
  if vehicle:get_mode() ~= MODE_AUTO then
    last_mps = -1
    return schedule(500)
  end

  local pwm = rc:get_pwm(RC_CH)
  if pwm == nil or pwm < 900 then
    return schedule(200)
  end

  local target = clamp(map(pwm, 1000, 2000, MAX_MPS, MIN_MPS), MIN_MPS, MAX_MPS)
  local t = now_ms()

  if last_mps < 0 or math.abs(target - last_mps) > DEADBAND_MPS then
    if (t - last_write) >= WRITE_PERIOD_MS then
      if set_wpnv_speed(target) then
        last_mps = target
        last_write = t
      end
    end
  end

  return schedule(100)
end

gcs:send_text(6, string.format("Lua: auto_speed_from_ch%d loaded", RC_CH))
return update, 100