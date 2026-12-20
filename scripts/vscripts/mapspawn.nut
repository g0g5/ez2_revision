if (GetMapName().find("ez2_revision_") == 0)
{
    IncludeScript("ellent/healthvial_backpack_ellent")

    Entities.EnableEntityListening()
    IsTurretTakeDmg <- false
    Convars.RegisterCommand("sk_turret_take_damage", function(command, value = null) {
        if (value == "0" || value == "1")
            IsTurretTakeDmg = (value == "1")
        else
            printl(command + " <0|1>")
    }, "Allow newly spawned floor and Arbeit turrets to take generic damage", FCVAR_NONE)

    Hooks.Add(this, "OnEntitySpawned", function(ent) {
        if (!IsTurretTakeDmg)
            return

        local classname = ent.GetClassname()
        if (classname != "npc_turret_floor" && classname != "npc_arbeit_turret_floor")
            return

        ent.SetTakeDamage(DAMAGE_YES)
        local scope = ent.GetOrCreatePrivateScriptScope()
        scope.OnDeath <- function(info) {
            EntFireByHandle(self, "SelfDestruct")
        }
    }, "revision_turret_damage")
}
