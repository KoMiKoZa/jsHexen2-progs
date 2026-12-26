float movetogoal(float step) : 67;

float centerprint_ex_builtin(entity client, string s, float seconds, float logcopy) : 412;

// [2026-12-26] Komi - Short messages release the bag list early, while the client protects longer ones without saving a long timer.
float centerprint_ex(entity client, string s, float seconds, float logcopy)
{
	if ((seconds > 0 || logcopy) && cvar("pr_centerprint_ex"))
	{
		seconds = centerprint_ex_builtin(client, s, seconds, logcopy);
		if (client.flags & FL_CLIENT)
		{
			if (seconds > 0 && seconds < 3)
				client.walkframe = time + seconds;
			else
				client.walkframe = time + 3;
		}
		return seconds;
	}
	centerprint(client, s);
	return 0;
}

// [2026-12-17] Komi - Pass world to finish a detour without tracking an enemy hidden behind cover.
float pursue_enemy(float step, entity pursuit_target) : 67;
// [2026-12-17] Komi - Only engines reporting pr_flymovement accept a flight destination as the third argument.
float fly_toward(float step, entity opponent, vector destination) : 67;

// [2026-12-17] Komi - A surface query returns travel direction, crouch position, supporting normal and estimated time. A jump has no normal and returns launch velocity in trace_endpos.
vector SpiderPathQuery (float mode, float stride, vector start, vector surface, vector along) : 411;

// [2026-12-25] Komi - A port can support ground pursuit without implementing spider queries.
vector spider_path (float mode, float stride, vector start, vector surface, vector along)
{
	if (!cvar("pr_spiderpath"))
		return '0 0 0';
	return SpiderPathQuery(mode, stride, start, surface, along);
}

void matchAngleToSlope(vector slope, entity who) : 99;

void updateInfoPlaque(float text_id, float mode) : 100;

// Model and sound requests depend on the target in edition.hc.
string precache_file4(string s) : 103;

void doWhiteFlash(void) : 104;

void updateSoundPos(entity e, float chan) : 105;
void stopSound(entity e, float chan) : 106;

float PrecacheAllPlayers(void)
{
	return deathmatch || coop || (cl_playerclass == CLASS_SUCCUBUS && NoPortals());
}

float CameraAngleMessage(void)
{
	return SVC_SETANGLESINTER;
}

void AnnounceKing(entity leader)
{
	WriteByte(MSG_ALL, SVC_UPDATE_KINGOFHILL);
	WriteEntity(MSG_ALL, leader);
}

float ClientSideChunks = 1;

void MultiplayerChunks(vector org, float material, vector dir, float amount)
{
	starteffect(CE_CHUNK, org, material, dir, amount);
}

void spawnshockball(vector org)
{
	starteffect(CE_LSHOCK, org);
}

void StopPolymorphSounds(entity monster)
{
	stopSound(monster, 0);
}
