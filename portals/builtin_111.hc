// Before v1.12 the host supplied no player class at worldspawn.
// Cache all four classes and fall back to Paladin for a rejected selection.
float cl_playerclass = 1;

// [2026-12-26] Komi - Keep v1.11 programs free of newer builtin numbers even when a map specifies display options.
float centerprint_ex(entity client, string s, float seconds, float logcopy)
{
	centerprint(client, s);
	return 0;
}

float PrecacheAllPlayers(void)
{
	return TRUE;
}

// Raven declared builtin 67 void in v1.11. Only use the displacement it produced.
void MoveToGoal111(float step) : 67;

float movetogoal(float step)
{
	local vector previousOrigin;

	previousOrigin = self.origin;
	MoveToGoal111(step);
	return self.origin != previousOrigin;
}

float pursue_enemy(float step, entity pursuit_target)
{
	return movetogoal(step);
}

float fly_toward(float step, entity opponent, vector destination)
{
	return movetogoal(step);
}

// No surface navigation query exists in v1.11. A zero direction selects the old approach.
vector spider_path(float mode, float stride, vector start, vector surface, vector along)
{
	return '0 0 0';
}

// Raven's original HexenC slope calculation from mg_ai.hc.
void matchAngleToSlope(vector slope, entity who)
{
	local vector forward, right, slopeAngles;
	local float pitch, dot, side;

	makevectors(who.angles);
	forward = v_forward;
	right = v_right;
	slopeAngles = vectoangles(slope);
	pitch = slopeAngles_x - 90;
	slopeAngles_x = 0;
	slopeAngles_z = 0;
	makevectors(slopeAngles);
	dot = v_forward * forward;
	if (v_forward * right < 0)
		side = 1;
	else
		side = -1;
	who.angles_x = dot * pitch;
	who.angles_z = (1 - fabs(dot)) * pitch * side;
}

// v1.11 stops a numbered channel by replacing its sample with silence.
// Channel zero allocates a fresh channel, so it cannot stop an earlier sound.
void stopSound(entity e, float chan)
{
	if (chan)
		sound(e, chan, "misc/null.wav", 1, ATTN_NORM);
}

// Sounds stay at their emission point on the original protocol.
void updateSoundPos(entity e, float chan)
{
}

// Only the expansion uses these file requests, objectives and boss flashes.
string precache_file4(string s)
{
	return s;
}

void updateInfoPlaque(float text_id, float mode)
{
}

void doWhiteFlash(void)
{
}

// The original camera sends the same three angles without interpolation.
float CameraAngleMessage(void)
{
	return SVC_SETVIEWANGLES;
}

// v1.11 announces the leader in chat and has no separate scoreboard message.
void AnnounceKing(entity leader)
{
}

float ClientSideChunks = 0;

// Keep multiplayer debris cosmetic. Spawning the single-player meteors here
// would let their impacts damage players a second time.
void MultiplayerChunks(vector org, float material, vector dir, float amount)
{
	local float tint;

	if (material == THINGTYPE_FLESH)
		tint = 152;
	else if (material == THINGTYPE_GREENFLESH)
		tint = 184;
	else if (material == THINGTYPE_ICE)
		tint = 14;
	else
		tint = 10;
	particleexplosion(org, tint, 48, 4 * amount);
}

// Raven's original lightning hit uses a shrinking model.
void shock_think()
{
	if (self.skin ==0)
		self.skin = 1;
	else
		self.skin = 0;
	self.scale-=0.1;

	thinktime self : 0.05;
	if(time>self.lifetime||self.scale<=0.1)
		remove(self);
}

void spawnshockball (vector org)
{
	local entity shock;

	shock=spawn_temp();
	shock.drawflags(+)MLS_TORCH;
	setmodel (shock, "models/vorpshok.mdl");
	setorigin(shock, org);
	shock.lifetime=time+1;
	shock.angles_z=90;
	shock.think=shock_think;
	thinktime shock : 0;
	shock.scale=2.5;
}

void StopPolymorphSounds(entity monster)
{
	// Stop wing and attack loops on the monster before its entity is removed.
	stopSound(monster, CHAN_BODY);
	stopSound(monster, CHAN_WEAPON);
}
