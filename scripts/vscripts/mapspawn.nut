if (GetMapName() == "ez2_revision_*")
{
    IncludeScript("ellent/healthvial_backpack_ellent")

Entities.EnableEntityListening()
//Allow Turrets take damage
printl("Testing turrets take damage")
IsTurretTakeDmg <- false
Convars.RegisterCommand("sk_turret_take_damage", function (param) {
    if (param == 1)
    {
        IsTurretTakeDmg == true
    }
    else
    {
        return false
    }
}, "Allow Turret/Arbeit Turret take generic damage", FCVAR_NONE)

Hooks.Add(this, "OnEntitySpawned", function (ent) {
    if (IsTurretTakeDmg == true)
    {
        if (ent.GetClassname() == "npc_turret_floor" || ent.GetClassname() == "npc_arbeit_turret_floor")
        {
        ent.SetTakeDamage(DAMAGE_YES)
        local scope = ent.GetOrCreatePrivateScriptScope()
        scope.OnDeath <- function()
            {
                EntFireByHandle( self, "SelfDestruct", "", 0 )
            }
        }
        return false
    }
})
}