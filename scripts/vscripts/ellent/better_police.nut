function OnPostSpawn() 
{
    EntFireByHandle( self, "SetGrenadeCapabilities", "3");
    EntFireByHandle( self, "SetGrenadeDropCapabilities", "7");
    EntFireByHandle( self, "SetGrenades", "5");
    self.CapabilitiesAdd (2)
}

/*function NPC_TranslateSchedule()
{
	local newschedule = -1;

	if (schedule == "SCHED_TAKE_COVER_FROM_ENEMY" || schedule == "SCHED_COMBINE_TAKE_COVER1)" || schedule == "SCHED_COMBINE_HIDE_AND_RELOAD)")
	newschedule = "SCHED_RANGE_ATTACK1"
	return newschedule
}
*/