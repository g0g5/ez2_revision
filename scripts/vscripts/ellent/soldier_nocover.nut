function NPC_TranslateSchedule()
{
	local newschedule = -1;

	if (schedule == "SCHED_TAKE_COVER_FROM_ENEMY" || "schedule = SCHED_COMBINE_TAKE_COVER1)")
	newschedule = "SCHED_RANGE_ATTACK1"
	return newschedule
}

function OnPostSpawn() 
{
	EntFireByHandle( self, "UnderthrowGrenades", "1", 0, 0, 0);
    EntFireByHandle( self, "SetAlternateCapable", "1", 0, 0, 0);
    self.CapabilitiesAdd (2)
}