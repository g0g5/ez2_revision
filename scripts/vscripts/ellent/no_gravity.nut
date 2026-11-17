//local player = Entities.FindByClassname(null, "player")
local player_myaw_default = Convars.GetFloat("m_yaw")
local player_mpitch_default = Convars.GetFloat("m_pitch")
function StartNoGravity()
{
	player.SetMoveType(4)
	Convars.SetInt("sv_gravity", 0)
	Convars.SetBool("sv_cheats", true)
	Convars.SetInt("cl_pitchup", 900)
	Convars.SetInt("cl_pitchdown", 900)

	self.SetThinkFunction("PlayerMouseThink", 0.01)
}

function PlayerMouseThink() 
{
	printl(player.GetAngles())
	printl("m_yaw is " + player_myaw_default)
	printl("m_pitch is " + player_mpitch_default)
	if (player.GetAngles().x >= 90 || player.GetAngles().x <= -90)
	{
		if (player_mpitch_default >= 0 || player_myaw_default >= 0)
		{
			print(player_myaw_default)
			print(player_mpitch_default)
			Convars.SetFloat("m_yaw", player_myaw_default * -1)
			//Convars.SetFloat("m_pitch", player_mpitch_default * -1)
		}
	}	
}

function StopNoGravity()
{
	//AddThinkToEnt(player, null)
	//StartNoGravity(null)
	player.SetMoveType(2)
	Convars.SetInt("sv_gravity", 600)
	Convars.SetInt("cl_pitchup", 89)
	Convars.SetInt("cl_pitchdown", 89)
	Convars.SetBool("sv_cheats", false)
	player_myaw_default = Convars.GetFloat("m_yaw")
	player_mpitch_default =	Convars.GetFloat("m_pitch")
	printl("m_yaw is " + player_myaw_default)
	printl("m_pitch is " + player_mpitch_default)
	if (player_myaw_default < 0.0001)
	{
		Convars.SetFloat("m_yaw", player_myaw_default * -1)
	}

	if (player_mpitch_default < 0.0001)
	{
		Convars.SetFloat("m_pitch", player_mpitch_default * -1)
	}

	self.SetThinkFunction("PlayerMouseThink", -1)
}