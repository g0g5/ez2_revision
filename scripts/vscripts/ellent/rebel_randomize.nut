local game_skills = Convars.GetInt("skill")
local rebel_weapon = null

rebel_weapon_table_easy <-
[
    "weapon_smg1"
    "weapon_ar2"
    "weapon_shotgun"
    "weapon_smg2"
    "weapon_pistol"

    "weapon_css_mp5navy"
    "weapon_css_tmp"
    "weapon_css_glock"
    "weapon_css_usp"
]

rebel_weapon_table_normal <-
[
    "weapon_smg1"
    "weapon_ar2"
    "weapon_ar2"
    "weapon_shotgun"
    "weapon_shotgun"
    "weapon_smg2"
    "weapon_357"

    "weapon_css_ump45"
    "weapon_css_p90"
    "weapon_css_mp5navy"
    "weapon_css_tmp"
    "weapon_css_p228"
    "weapon_css_fiveseven"
]

rebel_weapon_table_hard <-
[
    "weapon_smg1"
    "weapon_ar2"
    "weapon_shotgun"
    "weapon_smg2"
    "weapon_357"

    "weapon_css_ak47"
    "weapon_css_m4a1"
    "weapon_css_famas"
    "weapon_css_sg552"
]

function OnPostSpawn() 
{
    switch (game_skills) 
    {
        case 1:
        {
            rebel_weapon = RandomInt(0,rebel_weapon_table_easy.len()-1)
            EntFireByHandle(self, "ChangeWeapon", (rebel_weapon_table_easy[rebel_weapon]))
            break; 
        }

        case 2:
        {
            rebel_weapon = RandomInt(0,rebel_weapon_table_normal.len()-1)
            EntFireByHandle(self, "ChangeWeapon", (rebel_weapon_table_normal[rebel_weapon]))
            break;
        }
        case 3:
        {
            rebel_weapon = RandomInt(0,rebel_weapon_table_hard.len()-1)
            EntFireByHandle(self, "ChangeWeapon", (rebel_weapon_table_hard[rebel_weapon]))
            break;
        }

        default:
        {
            break;
        }
    }
}