function OnPostSpawn() 
{
	//skill_level = CGameRules::GetSkillLevel;
	//print(skill_level) //test 

    EntFireByHandle( self, "UnderthrowGrenades", "1", 0, 0, 0);
    EntFireByHandle( self, "SetAlternateCapable", "1", 0, 0, 0);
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