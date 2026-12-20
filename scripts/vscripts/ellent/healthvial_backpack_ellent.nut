// Keep the current session's values separate from any restored savegame.
local settingsKey = "revision_healthvial_settings"
SaveTable(settingsKey, {
	sk_healthvial_backpack = Convars.GetStr("sk_healthvial_backpack"),
	sk_healthvial_max = Convars.GetStr("sk_healthvial_max"),
	sk_healthvial = Convars.GetStr("sk_healthvial")
})

// Mapbase clears worldspawn before it shuts down the server script VM.
Hooks.Add(this, "OnEntityDeleted", function(ent)
{
	if (ent.GetClassname() != "worldspawn")
		return

	local settings = {}
	RestoreTable(settingsKey, settings)
	foreach (name, value in settings)
		Convars.SetStr(name, value)
	ClearSavedTable(settingsKey)
}, "revision_healthvial_restore_settings")

Convars.SetBool("sk_healthvial_backpack", true)
Convars.SetInt("sk_healthvial_max", 6)

local EnableHealthvial_Backpack = function(ent)
{
	local game_skills = Convars.GetInt("skill")
	if (ent.GetHealth() <= 50)
	{
		if ( game_skills == 1 )
		{
			Convars.SetInt("sk_healthvial", 10)
		}
		if ( game_skills == 2 )
		{
			Convars.SetInt("sk_healthvial", 15)
		}
		if ( game_skills == 3 )
		{
			Convars.SetInt("sk_healthvial", 20)
		}
	}
	else
	{
		Convars.SetInt("sk_healthvial", 10)
	}

	return 0
}

local ScriptInit = function(ent)
{
	player.GetOrCreatePrivateScriptScope()
	printl("Enabling Healthvial Backpack")
	player.SetContextThink( "helathvial_backpack", EnableHealthvial_Backpack, 0 )
}

ListenToGameEvent("player_spawn", ScriptInit, "")

Hooks.Add( this, "OnRestore", function()
{
	player.GetOrCreatePrivateScriptScope()
	printl("Enabling Healthvial Backpack")
	player.SetContextThink( "helathvial_backpack", EnableHealthvial_Backpack, 0 )
}, "helathvial_backpack_RESTORE" );
