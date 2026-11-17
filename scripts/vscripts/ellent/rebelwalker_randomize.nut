PrecacheModel("models/monster/time/arbeitrebel_walker.mdl")
PrecacheModel("models/monster/time/arbeitmedic_walker.mdl")
PrecacheModel("models/monster/time/brute_walker.mdl")
PrecacheModel("models/monster/time/brute_walker2.mdl")
PrecacheModel("models/monster/time/brute_walker_medic.mdl")
PrecacheModel("models/monster/time/security_walker.mdl")
PrecacheModel("models/monster/time_walker_skeleton.mdl")
PrecacheModel("models/monster/time_walker.mdl")
PrecacheModel("models/monster/time/jumpteam_walker.mdl")
PrecacheModel("models/monster/time/jumpteam_walker2.mdl")
PrecacheModel("models/monster/time/worker_walker.mdl")

PrecacheOther("weapon_css_ump45")
PrecacheOther("weapon_css_mp5navy")

local dev_mode = Convars.GetInt("developer")

local rebelwalker_weapon =
[
    "weapon_pistol"
    "weapon_shotgun"
	"weapon_smg1"
	"weapon_css_mp5navy"
	"weapon_css_ump45"
	"weapon_smg2"
	"weapon_ar2"
]

local rebelwalker_mdl =
[
    "models/monster/time/arbeitrebel_walker.mdl"
	"models/monster/time/security_walker.mdl"
	"models/monster/time_walker.mdl"
	"models/monster/time/worker_walker.mdl"
]

local rebelwalker_mdl_brute =
[
	"models/monster/time/brute_walker.mdl"
    "models/monster/time/brute_walker2.mdl"
]

local rebelwalker_mdl_longfall =
[
	"models/monster/time/jumpteam_walker.mdl"
	"models/monster/time/jumpteam_walker2.mdl"
]

local rebelwalker_mdl_selected = RandomInt(0,rebelwalker_mdl.len()-1)
local rebelwalker_weapon_selected = RandomInt(0,rebelwalker_weapon.len()-1)
local rebelwalker_type = NetProps.GetPropInt(self, "m_Type")

function OnPostSpawn()
{
	EntFireByHandle(self, "SetRenderFX", 15)
	if (NetProps.GetPropString(self, "m_spawnEquipment") == 0)
	{
		EntFireByHandle(self, "ChangeWeapon", (rebelwalker_weapon[rebelwalker_mdl_selected]), 0.1)
		EntFireByHandle(self, "UnholsterWeapon", null, 0.2)
		return
	}

	switch (rebelwalker_type) 
	{
		case 5:
		{
			//Replace model if I'm a brute rebel
			if (self.HasSpawnFlags(131072) == true)
			{
				EntFireByHandle(self, "SetModel", "models/monster/time/brute_walker_medic.mdl" , 0.1)
				//Only print debug message when developer is enabled
				if (dev_mode >= 1)
				{
					printl("I'm a Brute Medic!")
				}
				break;
			}
			else
			rebelwalker_mdl_selected = RandomInt(0,rebelwalker_mdl_brute.len()-1)
			EntFireByHandle(self, "SetModel", (rebelwalker_mdl_brute[rebelwalker_mdl_selected]) , 0.1)
			if (dev_mode >= 1)
			{
				printl("I'm a Brute Rebel!")
			}
			break;
		}
		//Replace model if I'm a longfall rebel
		case 6:
		{
			rebelwalker_mdl_selected = RandomInt(0,rebelwalker_mdl_longfall.len()-1)
			EntFireByHandle(self, "SetModel", (rebelwalker_mdl_longfall[rebelwalker_mdl_selected]) , 0.1)
			if (dev_mode >= 1)
			{
				printl("I'm a Longfall Rebel!")
			}
			break;
		}
		//Replace model if I'm a arctic rebel
		case 7:
		{
			if (self.HasSpawnFlags(131072) == true)
			{
				EntFireByHandle(self, "SetModel", "models/monster/time/arbeitmedic_walker.mdl" , 0.1)
				if (dev_mode >= 1)
				{
					printl("I'm a Arbeit Medic!")
				}
			}
			else
			rebelwalker_mdl_selected = RandomInt(0,rebelwalker_mdl.len()-1)
			EntFireByHandle(self, "SetModel", (rebelwalker_mdl[rebelwalker_mdl_selected]) , 0.1)
			if (dev_mode >= 1)
			{
				printl("I'm a Arbeit Rebel!")
			}
			break
		}

		default:
		{
			if (self.HasSpawnFlags(131072) == true)
			{
				EntFireByHandle(self, "SetModel", "models/monster/time/arbeitmedic_walker.mdl" , 0.1)
				if (dev_mode >= 1)
				{
					printl("I'm a Arbeit Medic!")
				}
			}
			else
			rebelwalker_mdl_selected = RandomInt(0,rebelwalker_mdl.len()-1)
			EntFireByHandle(self, "SetModel", (rebelwalker_mdl[rebelwalker_mdl_selected]) , 0.1)
			if (dev_mode >= 1)
			{
				printl("I'm a Arbeit Rebel!")	
			}
			break
		}
	}

	//EntFireByHandle(self, "ChangeWeapon", (rebelwalker_weapon[rebelwalker_mdl_selected]), 0.1)
	//EntFireByHandle(self, "UnholsterWeapon", null, 0.2)
	//Save/Load will cause citizen model to be error, so we need to change their type back to 4 (unique) to fix it
	NetProps.SetPropInt(self, "m_Type", 4)
}