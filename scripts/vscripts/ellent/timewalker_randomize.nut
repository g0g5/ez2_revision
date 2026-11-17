PrecacheModel("models/monster/time/arbeitrebel_walker.mdl")
PrecacheModel("models/monster/time/arbeitmedic_walker.mdl")
PrecacheModel("models/monster/time/brute_walker.mdl")
PrecacheModel("models/monster/time/brute_walker2.mdl")
PrecacheModel("models/monster/time/brute_walker_medic.mdl")
PrecacheModel("models/monster/time/security_walker.mdl")
PrecacheModel("models/monster/time_walker_skeleton.mdl")
PrecacheModel("models/monster/time_walker.mdl")

PrecacheModel("models/weapons/v_pist_usp.mdl")
PrecacheModel("models/weapons/w_pist_usp.mdl")
PrecacheModel("models/weapons/w_pist_usp_silencer.mdl")
PrecacheModel("models/weapons/w_pist_glock18.mdl")

local timewalker_weapon =
[
    "weapon_shotgun"
	"weapon_custommelee"
	"weapon_annabelle"
	"weapon_crowbar"
]

local timewalker_mdl =
[
    "models/monster/time/arbeitrebel_walker.mdl"
    "models/monster/time/arbeitmedic_walker.mdl"
    "models/monster/time/brute_walker.mdl"
    "models/monster/time/brute_walker2.mdl"
    "models/monster/time/brute_walker_medic.mdl"
	"models/monster/time/security_walker.mdl"
	"models/monster/time_walker_skeleton.mdl"
	"models/monster/time_walker.mdl"
]

local timewalker_mdl_selected = RandomInt(0,timewalker_mdl.len()-1)
local timewalker_weapon_selected = RandomInt(0,timewalker_weapon.len()-1)

function OnPostSpawn() 
{

	EntFireByHandle(self, "SetRenderFX", 15)
	EntFireByHandle(self, "SetModel", (timewalker_mdl[timewalker_mdl_selected]) , 0.1)

	EntFireByHandle(self, "ChangeWeapon", (timewalker_weapon[timewalker_mdl_selected]), 0.1)

	if (self.GetModelName() == "models/monster/time/brute_walker.mdl" || self.GetModelName() == "models/monster/time/brute_walker2.mdl" || self.GetModelName() == "models/monster/time/brute_walker_medic.mdl")
	{
		self.SetMaxHealth(110)
		self.SetHealth(110)
	}	
}