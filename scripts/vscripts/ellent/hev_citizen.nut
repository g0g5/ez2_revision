//#IncludeScript("ellent/hev_citizen_filter.nut")

local game_skills = null
local dmg_filter = Entities.FindByName(null, "filter_ar2_ball_dmgmod")
local dmg_filter_kv =
{
    targetname = "filter_ar2_ball_dmgmod"
    script = "ellent/hev_citizen_filter.nut"
}

function OnPostSpawn()
{
    if (!dmg_filter)
    {
        printl("Couldn't find damage filter for HEV Citizen, creating")
        SpawnEntityFromTable("filter_script", dmg_filter_kv)
        Entities.FindByName(dmg_filter, "filter_ar2_ball_dmgmod")
        EntFireByHandle(self, "SetDamageFilter", dmg_filter)
    }
    else
    {
        printl("Found damage filter for HEV Citizen")
        return true
    }

    /*
    Get current game skill level
    FIXME: this may not update if player load a save
    */

    game_skills = Convars.GetInt("skill")
    printl(game_skills)
    switch (game_skills)
    {
        case 1:
        {
            self.SetMaxHealth(100)
            self.SetHealth(100)
            break
        }
        case 2:
        {
            self.SetMaxHealth(150)
            self.SetHealth(150)
            break
        }
        case 3:
        {
            self.SetMaxHealth(180)
            self.SetHealth(180)
            break
        }
        default:
        {
            break
        }
    }
    //Give NPC grenades and ability to use weapon Alt-Fire

    EntFireByHandle( self, "SetGrenadeCapabilities", "3");
    EntFireByHandle( self, "SetGrenadeDropCapabilities", "7");
    EntFireByHandle( self, "SetGrenades", "5");
    self.CapabilitiesAdd (2)
    self.SetMaxHealth(150)
    self.SetHealth(150)
}