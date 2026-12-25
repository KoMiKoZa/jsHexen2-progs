// A port can pass a pending class from a previous map before the player spawns.
void CheckPlayerEdition(void)
{
	if (self.playerclass != CLASS_SUCCUBUS && self.newclass != CLASS_SUCCUBUS)
		return;
	if (!NoPortals())
		return;

	if (self.newclass == CLASS_SUCCUBUS)
		self.newclass = CLASS_NONE;
	if (self.playerclass == CLASS_SUCCUBUS)
	{
		// During a restore the original player model identifies the class loaded for this map.
		if (self.init_model == "models/crusader.mdl")
			self.playerclass = CLASS_CRUSADER;
		else if (self.init_model == "models/necro.mdl")
			self.playerclass = CLASS_NECROMANCER;
		else if (self.init_model == "models/assassin.mdl")
			self.playerclass = CLASS_ASSASSIN;
		else
			self.playerclass = CLASS_PALADIN;
		setclass(self, self.playerclass);
	}
}
