//Filter the Dissolve damage type and AR2 Ball as inflictor
local inflictor = null
local inflictor_classname = null
local inflictor_dmgtype = null
local game_skills = null
local dmg_scale = 0

function PassesFinalDamageFilter(handle, info)
{
    //Get current game skill level
    //FIXME: This may not update if player load a save
    game_skills = Convars.GetInt("skill")
    switch (game_skills)
    {
        case 1:
        {
            dmg_scale = 1
            break
        }
        case 2:
        {
            dmg_scale = 0.5
            break
        }
        case 3:
        {
            dmg_scale = 0.65
            break
        }
        default:
        {
            break
        }
    }

    inflictor = info.GetInflictor()
    if (inflictor)
    {
        inflictor_classname = inflictor.GetClassname()
        inflictor_dmgtype = inflictor.GetDamageType()
        if (inflictor_dmgtype == DMG_DISSOLVE) //DMG_DISSOLVE
        {
            inflictor.SetDamageType(0) //Reset the damage type to DMG_GENERIC, AKA remove the dissolve effect
        }
        else if (inflictor_classname == "prop_combine_ball")
        {
            inflictor.SetDamageType(0)
            EntFireByHandle(inflictor, "Explode")
        }
    }
    inflictor.SetDamage(inflictor.GetDamage /= dmg_scale) //divide the damage by 0.5
    return true;
}