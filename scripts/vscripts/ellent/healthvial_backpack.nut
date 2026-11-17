TheSkill <- 0;
TheHealVialValue_Current <- 0;
TheHealVialValue <- 0;
ThePlayerProxy <- 0;
TheHealVialRelay <- 0;
TheHealthVialMax <- Convars.SetInt("sk_healthvial_max", 8);
TheHealthVialEnable <- Convars.SetInt("sk_healthvial_backpack", 1); 
EntFireByHandle(self, "CallScriptFunction", "Script_Init", 0.02);

function Script_Init()
{
	ThePlayerProxy = Entities.FindByClassname(null, "logic_playerproxy")
	if( ThePlayerProxy )
	{
		ThePlayerProxy.AddOutput("OnHealthChanged", "relay_healvialvalue", "Trigger", "", 0.0, -1);
	}
	else
	{
		ThePlayerProxy = SpawnEntityFromTable("logic_playerproxy"
		{
			targetname = "playerproxy"
			origin = self.GetOrigin()
			angles = Vector(0, 0, 0)
			OnHealthChanged = "relay_healvialvalue,Trigger,,0.00,-1"
		})
	}
	
	TheHealVialRelay <- Entities.FindByName(null, "relay_healvialvalue")
	if( TheHealVialRelay )
	{
		EntFireByHandle(TheHealVialRelay, "KillHierarchy", "",0.00)
	}
	EntFireByHandle(self, "CallScriptFunction", "Script_Init_Part2",0.02)
}

function Script_Init_Part2()
{
	TheHealVialRelay = SpawnEntityFromTable("logic_relay"
	{
		targetname = "relay_healvialvalue"
		StartDisabled = 0
		spawnflags = 0
		origin = self.GetOrigin()
		angles = Vector(0, 0, 0)
		OnTrigger = "!player,CallScriptFunction,Set_HealVialValue,0.00,-1"
	})
	TheHealVialRelay.AddOutput("OnTrigger", "justdelay", "justdelay", "", 0.05, -1);
}

function Set_HealVialValue()
{
	if( player.GetHealth() > 50)
	{
		TheHealVialValue = 5;
	}
	else
	{
		TheSkill = Convars.GetInt("skill")
		switch(TheSkill)
		{
			case 1:
			{
				TheHealVialValue = 5;
				break;
			}
			case 2:
			{
				TheHealVialValue = 10;
				break;
			}
			case 3:
			{
				TheHealVialValue = 15;
				break;
			}
		}
	}
	TheHealVialValue_Current = Convars.GetInt("sk_healthvial");
	if(TheHealVialValue_Current != TheHealVialValue)
	{
		TheHealVialValue_Current = Convars.SetInt("sk_healthvial", TheHealVialValue);
	}
//	self.EmitSound("npc_barney.ba_laugh02");
}