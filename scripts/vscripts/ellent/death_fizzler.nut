function PassesFilter()
{
	local classname = activator.GetClassname()

	switch (classname)
	{
		case "npc_greande_frag":
		{
			EntFireByHandle(activator, "SetTimer", "0")
			break;
		}
		case "npc_satchel" :
		{
			EntFireByHandle(activator, "Explode", 0)
			EntFireByHandle(activator, "SetHealth", 0)
			break;
		}
		case "prop_combine_ball":
		{
			EntFireByHandle(activator, "Explode", 0)
			return false
			break;
		}
	}

    return true;
}
