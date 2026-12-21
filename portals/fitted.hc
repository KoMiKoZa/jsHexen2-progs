// [2026-12-21] Komi - [JSH2 REDESIGN] These markers opt in only the golems that can walk in a fitted box with a player hull fallback.
void jsh2_fit_monster_golem_iron(void) {}
void jsh2_fit_monster_golem_stone(void) {}
void jsh2_fit_monster_golem_crystal(void) {}

// [2026-11-15] jsH2+ [JSH2 REDESIGN] never called: the engine lists the option only when the loaded progs defines this
string jsp_golembox (void)
{
	return "Iron Golem Size|Iron golems use a box that fits their body when space allows. Older engines use the player box. Off restores Raven's larger box when it fits.";
}
