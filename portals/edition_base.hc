// DATA1 build for mission-pack engines without a missing-asset check.
// These precache_model4 and precache_sound4 requests also exist in DATA1.
// Keep their original load order. Check the list against the PAKs with
// tools/check_data.py when adding models or sounds.
float NoPortals(void)
{
	return TRUE;
}

string precache_sound4(string s)
{
	if (s == "ambience/water.wav")
		return precache_sound(s);
	if (s == "eidolon/death.wav")
		return precache_sound(s);
	if (s == "eidolon/pain.wav")
		return precache_sound(s);
	if (s == "eidolon/roar.wav")
		return precache_sound(s);
	if (s == "eidolon/stomp.wav")
		return precache_sound(s);
	return s;
}

string precache_model4(string s)
{
	if (s == "models/assassin.mdl")
		return precache_model(s);
	if (s == "models/axe.mdl")
		return precache_model(s);
	if (s == "models/clshard1.mdl")
		return precache_model(s);
	if (s == "models/clshard2.mdl")
		return precache_model(s);
	if (s == "models/clshard3.mdl")
		return precache_model(s);
	if (s == "models/clshard4.mdl")
		return precache_model(s);
	if (s == "models/crossbow.mdl")
		return precache_model(s);
	if (s == "models/crusader.mdl")
		return precache_model(s);
	if (s == "models/fangel.mdl")
		return precache_model(s);
	if (s == "models/funnal.mdl")
		return precache_model(s);
	if (s == "models/gauntlet.mdl")
		return precache_model(s);
	if (s == "models/golem_b.mdl")
		return precache_model(s);
	if (s == "models/golem_i.mdl")
		return precache_model(s);
	if (s == "models/golem_s.mdl")
		return precache_model(s);
	if (s == "models/h_fangel.mdl")
		return precache_model(s);
	if (s == "models/iceshot2.mdl")
		return precache_model(s);
	if (s == "models/icestaff.mdl")
		return precache_model(s);
	if (s == "models/imp.mdl")
		return precache_model(s);
	if (s == "models/necro.mdl")
		return precache_model(s);
	if (s == "models/paladin.mdl")
		return precache_model(s);
	if (s == "models/punchdgr.mdl")
		return precache_model(s);
	if (s == "models/purifier.mdl")
		return precache_model(s);
	if (s == "models/raven.mdl")
		return precache_model(s);
	if (s == "models/ravenstf.mdl")
		return precache_model(s);
	if (s == "models/scarabst.mdl")
		return precache_model(s);
	if (s == "models/sickle.mdl")
		return precache_model(s);
	if (s == "models/skullwiz.mdl")
		return precache_model(s);
	if (s == "models/tempmetr.mdl")
		return precache_model(s);
	if (s == "models/tornato.mdl")
		return precache_model(s);
	if (s == "models/v_assgr.mdl")
		return precache_model(s);
	if (s == "models/vorpal.mdl")
		return precache_model(s);
	if (s == "models/warhamer.mdl")
		return precache_model(s);
	return s;
}
