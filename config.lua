--[[
    KD-Tackle · Koma Development
    https://komadev.dk · discord.gg/komadev
]]

Config = {}

Config.Locale = 'da'      -- 'da' or 'en'
Config.Notify = 'auto'    -- 'auto' | 'ox' | 'native'

-- Default key. Players can change it in ESC → Settings → Key Bindings → FiveM.
Config.Key = 'G'

Config.Range       = 2.2     -- metres in front of you
Config.MustSprint  = true    -- you have to be sprinting
Config.Cooldown    = 10      -- seconds between tackles
Config.MissChance  = 0.20    -- chance to miss and fall on your own (0.0 = never)
Config.TargetDown  = 4500    -- ms the target stays on the ground
Config.TackerDown  = 1800    -- ms the tackler needs to get up again

-- Only these jobs may tackle. Empty = everyone. Needs ESX, QBCore or Qbox to read the job.
Config.Jobs = {}             -- e.g. { police = true, sheriff = true }

-- Animations (well-known GTA tackle anims)
Config.Anim = {
    dict    = 'missmic2ig_11',
    tackler = 'mic_2_ig_11_intro_goon',
    target  = 'mic_2_ig_11_intro_p_one',
}
