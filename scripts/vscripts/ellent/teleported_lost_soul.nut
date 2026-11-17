PrecacheParticleSystem("ashland_spawn")
Entities.First().PrecacheSoundScript("k_lab.teleport_sound")
function OnPostSpawn() 
{
	EmitSoundOn("k_lab.teleport_sound", self)
	DispatchParticleEffect("ashland_spawn", self.GetOrigin(), self.GetAngles(), self)
}