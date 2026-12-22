
//**************************************************************************
//**
//** spider.hc
//** bgokey
//**
//** $Header: /H2 Mission Pack/HCode/spider.hc 11    3/22/98 6:27p Jmonroe $
//**
//**************************************************************************

// FRAMES ------------------------------------------------------------------

// Scuttle
$frame swalk1 swalk2 swalk3 swalk4 swalk5
$frame swalk6 swalk7 swalk8 swalk9 swalk10
$frame swalk11 swalk12 swalk13 swalk14 swalk15
$frame swalk16

// Resting
$frame swait1 swait2 swait3 swait4 swait5
$frame swait6 swait7 swait8 swait9 swait10
$frame swait11 swait12 swait13 swait14 swait15
$frame swait16 swait17 swait18 swait19 swait20
$frame swait21 swait22 swait23 swait24 swait25
$frame swait26

// Transition from scuttle/resting to attack pose
$frame sattak1 sattak2 sattak3 sattak4 sattak5
$frame sattak6 sattak7 sattak8 sattak9 sattak10
$frame sattak11 sattak12

// Bite attack (from attack pose)
$frame sbite1 sbite2 sbite3 sbite4 sbite5
$frame sbite6 sbite7 sbite8 sbite9 sbite10

// Jump (from scuttle/resting)
$frame sjump1 sjump2 sjump3 sjump4 sjump5
$frame sjump6 sjump7 sjump8 sjump9 sjump10
$frame sjump11 sjump12 sjump13 sjump14 sjump15
$frame sjump16

// Pain (from scuttle/resting)
$frame sdpain1 sdpain2 sdpain3 sdpain4 sdpain5
$frame sdpain6 sdpain7 sdpain8 sdpain9 sdpain10

// Pain (from attack pose)
$frame supain1 supain2 supain3 supain4 supain5
$frame supain6 supain7 supain8

// Death
$frame sdeath1 sdeath2 sdeath3 sdeath4 sdeath5
$frame sdeath6 sdeath7 sdeath8 sdeath9 sdeath10
$frame sdeath11 sdeath12 sdeath13 sdeath14 sdeath15
$frame sdeath16 sdeath17 sdeath18 sdeath19 sdeath20

// CONSTANTS ---------------------------------------------------------------

float SPIDER_RED_LARGE = 0;
float SPIDER_RED_SMALL = 1;
float SPIDER_YELLOW_LARGE = 2;
float SPIDER_YELLOW_SMALL = 3;
float ONWALL = 32;
float SPIDER_FRAME_TIME = 0.025;
float SPIDER_NAVIGATE = -13;
float SPIDER_INVESTIGATE = -14;
float SPIDER_SHORE = -15;

// PRIVATE FUNCTION PROTOTYPES ---------------------------------------------

void SpiderInit(float type);
void SpiderStand(void);
void SpiderWalk(void);
void SpiderRun(void);
void SpiderMeleeBegin(void);
void SpiderJumpBegin(void);
void SpiderMelee(void);
void SpiderMeleeEnd(void);
void SpiderPause(void);
void SpiderPain(entity attacker, float total_damage);
void SpiderPainLow(void);
void SpiderPainHigh(void);
void SpiderDie(void);
void SpiderGone(void);
void SpiderJumpOffWall();
// PRIVATE DATA DEFINITIONS ------------------------------------------------

float SpiderHealth[4] =
{
	175,		// SPIDER_RED_LARGE
	50,			// SPIDER_RED_SMALL
	75,			// SPIDER_YELLOW_LARGE
	30			// SPIDER_YELLOW_SMALL
};

float SpiderExp[4] =
{
	225,	// SPIDER_RED_LARGE
	50,		// SPIDER_RED_SMALL
	100,	// SPIDER_YELLOW_LARGE
	25		// SPIDER_YELLOW_SMALL
};

// CODE --------------------------------------------------------------------

//void monster_spider(void) {}

//==========================================================================
//
// monster_spider_red_large
//
//==========================================================================
/*QUAKED monster_spider_red_large (1 0.3 0) (-16 -16 0) (16 16 26) AMBUSH STUCK JUMP x DORMANT ONWALL
Large red spider.

------- key / value ----------------------------------
health = 100
experience_value = 800
------- spawnflags -----------------------------------
AMBUSH
ONWALL = Spider can wait on a wall or ceiling and jump down then it finds an enemy or is triggered.  Put the spider next to a wall or cieling and face him away from the surface you want it to hang from.
IMPORTANT!  Put ONWALL spiders 8 pixels away from the wall you want them to be on, or they'll be all screwed up!
*/

void monster_spider_red_large(void)
{
	if(!self.th_init)
	{
		self.th_init=monster_spider_red_large;
		self.init_org=self.origin;
	}
	SpiderInit(SPIDER_RED_LARGE);
}

//==========================================================================
//
// monster_spider_red_small
//
//==========================================================================
/*QUAKED monster_spider_red_small (1 0.3 0) (-12 -12 0) (12 12 16) AMBUSH STUCK JUMP x DORMANT ONWALL
Small red spider.

------- key / value ----------------------------------
health = 100
experience_value = 800
------- spawnflags -----------------------------------
AMBUSH
ONWALL = Spider can wait on a wall or ceiling and jump down then it finds an enemy or is triggered.  Put the spider next to a wall or cieling and face him away from the surface you want it to hang from.
IMPORTANT!  Put ONWALL spiders 8 pixels away from the wall you want them to be on, or they'll be all screwed up!
*/

void monster_spider_red_small(void)
{
	if(!self.th_init)
	{
		self.th_init=monster_spider_red_small;
		self.init_org=self.origin;
	}
	SpiderInit(SPIDER_RED_SMALL);
}

//==========================================================================
//
// monster_spider_yellow_large
//
//==========================================================================
/*QUAKED monster_spider_yellow_large (1 0.3 0) (-16 -16 0) (16 16 26) AMBUSH STUCK JUMP x DORMANT ONWALL
Large yellow spider.

------- key / value ----------------------------------
health = 100
experience_value = 800
------- spawnflags -----------------------------------
AMBUSH
ONWALL = Spider can wait on a wall or ceiling and jump down then it finds an enemy or is triggered.  Put the spider next to a wall or cieling and face him away from the surface you want it to hang from.
IMPORTANT!  Put ONWALL spiders 8 pixels away from the wall you want them to be on, or they'll be all screwed up!
*/

void monster_spider_yellow_large(void)
{
	if(!self.th_init)
	{
		self.th_init=monster_spider_yellow_large;
		self.init_org=self.origin;
	}
	SpiderInit(SPIDER_YELLOW_LARGE);
}

//==========================================================================
//
// monster_spider_yellow_small
//
//==========================================================================
/*QUAKED monster_spider_yellow_small (1 0.3 0) (-12 -12 0) (12 12 16) AMBUSH STUCK JUMP x DORMANT ONWALL
Small yellow spider.
------- key / value ----------------------------------
health = 100
experience_value = 800
------- spawnflags -----------------------------------
AMBUSH
ONWALL = Spider can wait on a wall or ceiling and jump down then it finds an enemy or is triggered.  Put the spider next to a wall or cieling and face him away from the surface you want it to hang from.
IMPORTANT!  Put ONWALL spiders 8 pixels away from the wall you want them to be on, or they'll be all screwed up!
*/

void monster_spider_yellow_small(void)
{
	if(!self.th_init)
	{
		self.th_init=monster_spider_yellow_small;
		self.init_org=self.origin;
	}
	SpiderInit(SPIDER_YELLOW_SMALL);
}
//==========================================================================
//
// SpiderInit
//
//==========================================================================

void spider_noise ()
{
float r;
	r=random();
	if(r<0.33)
		self.noise="spider/step1.wav";
	else if(r<0.66)
		self.noise="spider/step2.wav";
	else
		self.noise="spider/step3.wav";
	sound(self, CHAN_BODY, self.noise, random(0.7, 1), ATTN_NORM);
}

// [2026-12-17] Komi - [JSH2 REDESIGN] Let spiders climb to a ledge or close in along an ambush perch.
string jsp_spiderclimbing (void)
{
	return "Spider Climbing|Spiders can climb walls and objects, escape water, crawl along ceilings and pounce from above. Checking routes can use extra CPU time.";
}

// [2026-12-17] Komi - The model's feet rest on the surface, but the crouch hull needs a clear 32 by 32 by 28 space to launch.
vector spider_launch_origin (vector feet, vector normal)
{
float gap;
	if (normal_z < -0.99)
		return feet - '0 0 28';
	gap = fabs(normal_x);
	gap += fabs(normal_y);
	if (normal_z > 0 && normal_z < 0.7)
		return feet + normal * (16 * gap + 14 * normal_z) - '0 0 14';
	return feet + normal * (16 * gap) - '0 0 14';
}

void spider_detach (void)
{
vector start;
	// [2026-12-17] Komi - Killed clears movedir before SpiderDie. The center of the attached hit box still points out from the wall.
	start = spider_launch_origin(self.origin, normalize(self.mins + self.maxs));
	if (self.spiderType & 1)
		setsize(self, '-12 -12 0', '12 12 16');
	else
		setsize(self, '-16 -16 0', '16 16 26');
	setorigin(self, start);
	self.spiderGoPause = 35;
	self.view_ofs = '0 0 22';
	self.flags(-)FL_FLY;
	self.flags(-)FL_ONGROUND;
}

float spider_prey (void);

// [2026-12-18] Komi - A ledge can hide the player during a fall. Keep only a recent sighting belonging to this chase.
// [2026-12-21] Komi - [JSH2 REDESIGN] Leave the existing climb and waypoint behavior intact on older engines.
float SpiderNavigation ()
{
	if (!cvar("pr_spidernav"))
		return FALSE;
	if (!cvar("pr_monstermovement"))
		return FALSE;
	return cvar("jsp_spiderclimbing");
}

float SpiderRecall ()
{
	return self.path_last == self.enemy && self.enemy.classname == "player" && self.enemy.health > 0 &&
		(self.enemy.flags2 & FL_ALIVE) && !(self.enemy.artifact_active & ARTFLAG_STONED) && !hidden_player(self.enemy) &&
		self.search_time > 0 && (self.search_time + 1 > time || (cvar("pr_spidernav") && self.search_time + 15 > time)) && self.monster_last_seen != '0 0 0' &&
		cvar("jsp_spiderclimbing") && cvar("pr_spidercrossing") && cvar("pr_monstermovement");
}

// [2026-12-17] Komi - Once the player disappears, drop away from the surface without steering toward their hidden position.
void spider_release (float pounce)
{
vector delta;
float flight;
	if (self.monster_stage == SPIDER_NAVIGATE)
		self.monster_stage = 0;
	if (!pounce && !spider_prey() && !SpiderRecall())
		self.goalentity = self.enemy = world;
	spider_detach();
	self.spiderActiveCount = -1;
	self.velocity = self.movedir * 70;
	if (pounce)
	{
		delta = self.enemy.origin - self.origin;
		flight = vlen(delta) / 360;
		if (flight < 0.3)
			flight = 0.3;
		if (flight > 0.65)
			flight = 0.65;
		self.velocity = delta * (1 / flight);
		self.velocity_z += cvar("sv_gravity") * flight * 0.5;
		if (self.movedir_z < -0.99 && self.velocity_z > -60)
			self.velocity_z = -60;
		if (vlen(self.velocity) > 400)
			self.velocity = normalize(self.velocity) * 400;
	}
	self.movetype = MOVETYPE_TOSS;
	self.last_attack = time;
	self.think = SpiderJumpOffWall;
	thinktime self : 0.05;
}

float spider_prey (void)
{
	if (self.enemy.classname != "player" || self.enemy.health <= 0 || hidden_player(self.enemy))
		return FALSE;
	if (!(self.enemy.flags2 & FL_ALIVE) || (self.enemy.artifact_active & ARTFLAG_STONED))
		return FALSE;
	return visible(self.enemy);
}

// [2026-12-17] Komi - [JSH2 REDESIGN] Small spiders can make a short, dodgeable leap at the player's face.
string jsp_spiderlatch (void)
{
	return "Spider Latch|Small spiders can leap at your face or land on your head and grab on for up to three seconds. Use a Disc, teleport, dive underwater or land hard to escape.";
}


void SpiderSurfaceAim ();
float spider_turn (float current, float wantedAngle);
void SpiderLatchFlight ();
void SpiderLatchWindup ();
void SpiderLatchRecover ();
void SpiderJumpTouch ();

float SpiderHolding (entity bug)
{
	if (bug.think == SpiderLatchHold)
		return TRUE;
	return bug.movetype == MOVETYPE_NONE && bug.abslight &&
		(bug.think == SpiderMeleeBegin || bug.think == SpiderMelee || bug.think == SpiderMeleeEnd);
}

// [2026-12-17] Komi - Keep Raven's save layout. Players have no patrol route, so path_last links the spider and monster_duration times immunity.
float SpiderLatched (entity host)
{
	return host.path_last != world && host.path_last.owner == host && SpiderHolding(host.path_last);
}

// [2026-12-17] Komi - Raven's chase camera clears the eye offset and positions its camera from the projectile origin instead.
vector SpiderFace (entity host)
{
	if (host.viewentity.classname == "chasecam")
		return host.origin + host.proj_ofs + '0 0 6';
	return host.origin + host.view_ofs;
}

float SpiderProtected (entity host)
{
	if (host.classname != "player" || host.health <= 0 || !(host.flags2 & FL_ALIVE) || host.deadflag)
		return TRUE;
	if ((host.flags & FL_GODMODE) || host.invincible_time > time || host.teleport_time > time ||
		host.sheep_time > time || host.camera_time > time || (host.artifact_active & ARTFLAG_STONED))
		return TRUE;
	return host.waterlevel == 3 || (host.waterlevel && host.watertype == CONTENT_LAVA);
}

// [2026-12-17] Komi - The owner exemption lets the spider clear the victim's hull without blocking movement or making it immune to teammates.
void SpiderLatchRecover ()
{
vector delta;
	if (self.owner != world)
	{
		delta = self.origin - self.owner.origin;
		if (fabs(delta_x) > 30 || fabs(delta_y) > 30 || delta_z > self.owner.maxs_z + 1 ||
			delta_z < self.owner.mins_z - 17 || self.owner.health <= 0 || time >= self.monster_duration)
			self.owner = world;
	}
	self.angles_x = self.angles_x * 0.5;
	self.angles_z *= 0.5;
	self.frame = $sjump10;
	if (self.owner == world && (self.flags & FL_ONGROUND))
	{
		self.angles_x = self.angles_z = 0;
		self.movetype = MOVETYPE_STEP;
		self.think = SpiderRun;
	}
	thinktime self : 0.05;
}

void SpiderReleasePlayer (entity host, float force)
{
entity bug;
vector dir, start, end, yaw;
	if (!SpiderLatched(host))
		return;
	bug = host.path_last;
	host.path_last = world;
	host.monster_duration = time + 3;
	bug.abslight = 0;
	bug.monster_stage = 0;
	bug.monster_duration = time + 0.55;
	bug.flags(-)FL_ONGROUND;
	bug.movetype = MOVETYPE_TOSS;
	bug.touch = obj_push;
	bug.think = SpiderLatchRecover;
	thinktime bug : 0.03;
	bug.frame = $sjump9;
	bug.jump_flag = time + 4;
	bug.attack_state = AS_STRAIGHT;
	yaw = '0 0 0';
	yaw_y = host.v_angle_y;
	makevectors(yaw);
	dir = v_forward;
	// [2026-12-17] Komi - The eye anchor can be inside a wall or a low ceiling. Start the throw inside the player's clear space.
	start = host.origin;
	if (host.maxs_z > 29)
		start_z += host.maxs_z - 29;
	end = start + dir * 36;
	tracearea(start, end, '-16 -16 0', '16 16 28', FALSE, bug);
	if (trace_fraction < 1 || trace_startsolid || trace_allsolid)
	{
		dir = dir * -1;
		end = start + dir * 36;
		tracearea(start, end, '-16 -16 0', '16 16 28', FALSE, bug);
	}
	if (trace_fraction == 1 && !trace_startsolid && !trace_allsolid)
	{
		start = end;
		bug.owner = world;
	}
	setorigin(bug, start);
	bug.velocity = dir * force;
	bug.velocity_z = force * 0.55;
}

void SpiderLatchBurn (entity host, entity flame, float amount)
{
entity bug;
	if (!SpiderLatched(host))
		return;
	bug = host.path_last;
	SpiderReleasePlayer(host, 240);
	T_Damage(bug, flame, flame, amount);
}

// [2026-12-17] Komi - Keep the grip moving with the victim even when the ordinary bite sequence chains several attacks.
float SpiderLatchAnchor ()
{
entity host;
float elapsed, reach;
vector yaw;
	host = self.owner;
	if (host == world || host.path_last != self)
	{
		self.owner = world;
		self.abslight = 0;
		self.movetype = MOVETYPE_TOSS;
		self.think = SpiderLatchRecover;
		thinktime self : 0.03;
		return FALSE;
	}
	if (!cvar("jsp_spiderlatch") || SpiderProtected(host) || time >= self.monster_duration ||
		self.health <= 0 || self.frozen > 0)
	{
		SpiderReleasePlayer(host, 200);
		return FALSE;
	}
	elapsed = time + 3 - self.monster_duration;
	yaw = '0 0 0';
	yaw_y = host.v_angle_y;
	makevectors(yaw);
	self.angles = yaw;
	self.angles_x = -90;
	self.velocity = '0 0 0';
	reach = 8;
	if (elapsed < 0.16)
		reach = 28 - elapsed * 125;
	setorigin(self, SpiderFace(host) + v_forward * reach + '0 0 2');
	return TRUE;
}

void SpiderLatchHold ()
{
	if (!SpiderLatchAnchor())
		return;
	// [2026-12-17] Komi - Rest at the end of the pull before handing the animation to the same melee functions as a ground spider.
	if (time < self.monster_duration - 2.8)
		self.frame = $swait26;
	else
	{
		if (self.frame < $swait1 || self.frame >= $swait25)
		{
			self.frame = $swait1;
			self.last_attack = time;
		}
		else if (time >= self.last_attack + 0.1)
		{
			self.frame += 1;
			self.last_attack = time;
			self.think = SpiderMeleeBegin;
		}
	}
	thinktime self : SPIDER_FRAME_TIME;
}

float SpiderGrabFace (entity host)
{
entity slot;
float index;
	if (!(self.spiderType & 1) || self.maxs_z > 16 || self.owner != world || self.abslight ||
		self.controller != world || self.drawflags != SCALE_ORIGIN_BOTTOM || self.frozen > 0 ||
		self.health <= 0 || !(self.flags2 & FL_ALIVE) || host != self.enemy || !cvar("jsp_spiderlatch"))
		return FALSE;
	if (host.frozen > 0 || host.monster_duration > time || hidden_player(host))
		return FALSE;
	if (SpiderProtected(host))
		return FALSE;
	if (SpiderLatched(host))
		return FALSE;
	// [2026-12-17] Komi - The unused light byte on normally lit spiders identifies the victim for the existing entity protocol.
	slot = world;
	index = 0;
	do
	{
		slot = nextent(slot);
		index += 1;
	} while (slot != host && slot != world && index < 32);
	if (slot != host)
		return FALSE;
	self.abslight = (160.5 + index) / 255;
	self.owner = host;
	host.path_last = self;
	self.monster_duration = time + 3;
	self.monster_stage = 0;
	self.movetype = MOVETYPE_NONE;
	self.flags(-)FL_ONGROUND;
	self.velocity = self.avelocity = '0 0 0';
	self.touch = SUB_Null;
	self.angles_x = -90;
	self.angles_y = host.v_angle_y;
	self.angles_z = 0;
	self.think = SpiderLatchHold;
	self.frame = $swait26;
	thinktime self : 0;
	self.spiderActiveCount = 0;
	self.groundentity = world;
	SpiderStopWeapon(host);
	// [2026-12-18] Komi - Play the thump and skitter once on contact, independently of the later bite sounds.
	sound(self, CHAN_ITEM, "fx/thngland.wav", 0.8, ATTN_NORM);
	sound(self, CHAN_BODY, "spider/step3.wav", 1, ATTN_NORM);
	return TRUE;
}

// [2026-12-18] Komi - Only a descending hit on the top of the player's hull can turn an ordinary jump into a grab.
float SpiderHeadContact ()
{
vector delta;
	if (other.classname != "player" || other != self.enemy || self.velocity_z >= 0 ||
		(self.flags & (FL_ONGROUND | FL_FLY)) || self.think == SpiderLatchRecover ||
		(self.movetype != MOVETYPE_STEP && self.movetype != MOVETYPE_TOSS))
		return FALSE;
	delta = self.origin - other.origin;
	if (fabs(delta_z - other.maxs_z) > 1 || fabs(delta_x) > other.maxs_x || fabs(delta_y) > other.maxs_y)
		return FALSE;
	return SpiderGrabFace(other);
}

void SpiderLatchTouch ()
{
vector delta, yaw;
	if (self.think != SpiderLatchFlight || self.health <= 0)
		return;
	if (other == self.enemy)
	{
		delta = self.origin - SpiderFace(other);
		yaw = '0 0 0';
		yaw_y = other.v_angle_y;
		makevectors(yaw);
		if (delta * v_forward > 0 && fabs(delta * v_right) <= 15 && delta_z <= 0 && delta_z >= -16)
			if (SpiderGrabFace(other))
				return;
	}
	SpiderJumpTouch();
}

void SpiderLatchFlight ()
{
	// [2026-12-18] Komi - Roll away from the support over several jump poses while the actual flight remains ballistic.
	if (self.angles_x || self.angles_z)
	{
		self.angles_x *= 0.65;
		self.angles_z *= 0.65;
		self.angles_y = spider_turn(self.angles_y, self.ideal_yaw);
	}
	if ((self.flags & FL_ONGROUND) || time >= self.monster_duration || self.enemy.health <= 0 ||
		(self.touch != SpiderJumpTouch && (self.touch != SpiderLatchTouch || !cvar("jsp_spiderlatch"))))
	{
		self.touch = obj_push;
		self.think = SpiderLatchRecover;
	}
	else if (self.frame < $sjump10)
		self.frame += 1;
	thinktime self : 0.05;
}

void SpiderLatchWindup ()
{
vector delta;
float distance, flight, eyeRise;
	delta = SpiderFace(self.enemy) - self.origin;
	eyeRise = delta_z - 8;
	delta_z = 0;
	distance = vlen(delta);
	if (!cvar("jsp_spiderlatch") || !spider_prey() || SpiderProtected(self.enemy) ||
		self.enemy.monster_duration > time || SpiderLatched(self.enemy) || distance < 64 || distance > 185 ||
		fabs(eyeRise) > 78 || !(self.flags & FL_ONGROUND))
	{
		self.think = SpiderRun;
		thinktime self : 0.05;
		return;
	}
	self.angles_y = vectoyaw(delta);
	if (time < self.monster_duration)
	{
		if (self.frame < $sjump4)
			self.frame += 1;
		thinktime self : 0.05;
		return;
	}
	// [2026-12-17] Komi - Aim at hull contact, then commit to the arc so a sidestep or repulsion can defeat it.
	flight = 0.2 + distance * 0.0005;
	// [2026-12-17] Komi - Contact is earlier along a diagonal because both collision boxes stay axis-aligned.
	delta = normalize(delta);
	if (delta_x * delta_x > delta_y * delta_y)
		distance -= 28 / fabs(delta_x);
	else
		distance -= 28 / fabs(delta_y);
	self.velocity = delta * (distance / flight);
	self.velocity_z = eyeRise / flight + cvar("sv_gravity") * (flight + frametime) * 0.5;
	self.flags(-)FL_ONGROUND;
	self.touch = SpiderLatchTouch;
	self.frame = $sjump5;
	self.monster_duration = time + flight + 0.12;
	self.think = SpiderLatchFlight;
	thinktime self : 0.05;
}

float SpiderTryLatch ()
{
vector delta;
float distance;
	if (!(self.spiderType & 1) || self.maxs_z > 16 || !(self.flags & FL_ONGROUND) || self.jump_flag > time ||
		self.owner != world || self.enemy.classname != "player" || !cvar("jsp_spiderlatch"))
		return FALSE;
	if (self.enemy.monster_duration > time || SpiderLatched(self.enemy) || SpiderProtected(self.enemy) ||
		self.enemy.frozen > 0 || self.controller != world || self.abslight || self.drawflags != SCALE_ORIGIN_BOTTOM)
		return FALSE;
	delta = self.enemy.origin - self.origin;
	if (fabs(delta_z) > 30)
		return FALSE;
	delta_z = 0;
	distance = vlen(delta);
	if (distance < 85 || distance > 165 || !spider_prey())
		return FALSE;
	self.attack_state = AS_STRAIGHT;
	self.jump_flag = time + 7;
	self.last_attack = time;
	self.frame = $sjump1;
	self.monster_stage = 0;
	self.think = SpiderLatchWindup;
	self.monster_duration = time + 0.45;
	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	thinktime self : 0.05;
	return TRUE;
}

// [2026-12-17] Komi - Retargeting must not skip the think that restores a released spider's ordinary movement.
float SpiderBusy (entity bug)
{
	return SpiderHolding(bug) || bug.think == SpiderLatchRecover ||
		bug.think == SpiderLatchWindup || bug.think == SpiderLatchFlight || bug.think == SpiderSurfaceAim;
}

// [2026-12-17] Komi - Transformations can replace a spider's think or remove it without calling its death function.
void SpiderInterrupt (entity actor)
{
	if (SpiderHolding(actor))
		SpiderReleasePlayer(actor.owner, 160);
	else if (actor.flags & FL_CLIENT)
		SpiderReleasePlayer(actor, 200);
	if (actor.think == SpiderLatchRecover)
		actor.owner = world;
}

// [2026-12-17] Komi - A Disc cancels the telegraphed attack as well as deflecting the airborne spider.
void SpiderRepelled (entity bug)
{
entity saved;
	if (bug.think == SpiderLatchFlight || bug.think == SpiderLatchWindup || bug.think == SpiderSurfaceAim)
	{
		if (bug.think == SpiderSurfaceAim)
		{
			saved = self;
			self = bug;
			spider_detach();
			self.angles_x = self.angles_z = 0;
			self = saved;
		}
		bug.think = SpiderLatchRecover;
		bug.touch = obj_push;
		thinktime bug : 0.05;
	}
}

void spider_attach (vector feet, vector normal)
{
vector extent, center;
	self.movedir = normal;
	self.use = monster_use;
	self.goalentity = self.enemy;
	self.velocity = '0 0 0';
	self.view_ofs = normal * 12;
	extent = '16 16 16';
	if (self.spiderType & 1)
		extent = '12 12 12';
	// [2026-12-21] Komi - Center the attached hit box inside the checked hull even where a bank touches its lower corner.
	if (self.monster_stage <= -9)
		center = spider_launch_origin('0 0 14', normal);
	else
		center = normal * extent_x;
	if ((normal_z == 0 || self.monster_stage <= -9) && extent_z > 14)
		extent_z = 14;
	setsize(self, center - extent, center + extent);
	setorigin(self, feet);
}

// [2026-12-17] Komi - A surface query returns travel direction, crouch position, supporting normal and estimated time. A jump has no normal and returns launch velocity in trace_endpos.
vector spider_path (float mode, float stride, vector start, vector surface, vector along) : 411;

// [2026-12-17] Komi - Some ambushes start partly inside the wall. Find the actual face from Raven's outward sight point first.
void SpiderSurfaceRun ();
float spider_grip (void)
{
vector normal, feet, start;
	if (!cvar("jsp_spiderclimbing") || !spider_prey())
		return FALSE;
	traceline(self.origin + self.view_ofs, self.origin - self.movedir * 12, TRUE, self);
	if (trace_fraction == 1 || trace_startsolid || trace_ent != world)
		return FALSE;
	normal = trace_plane_normal;
	if (normal * self.movedir < 0.99 || (normal_z != 0 && normal_z != -1))
		return FALSE;
	feet = trace_endpos + normal;
	start = spider_launch_origin(feet, normal);
	tracearea(start, start, '-16 -16 0', '16 16 28', FALSE, self);
	if (trace_startsolid || trace_allsolid || trace_fraction != 1)
		return FALSE;

	if (cvar("pr_spidersteer"))
		if (spider_path(16, self.speed, start, normal, '0 0 0') == '0 0 0')
			return FALSE;
	spider_attach(feet, normal);
	// [2026-12-17] Komi - The ground pause threshold is always positive. Its negative value stores the crawl deadline across saves.
	self.spiderGoPause = 0 - (time + 1.6);
	self.think = SpiderRun;
	if (cvar("pr_spidersteer"))
	{
		self.pos2 = start;
		self.pos1 = '0 0 0';
		self.monster_stage = 0;
		self.monster_check = 0;
		self.think = SpiderSurfaceRun;
	}
	thinktime self : SPIDER_FRAME_TIME;
	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	return TRUE;
}

// [2026-12-17] Komi - Sweep the same crouch hull the engine uses when the spider resumes walking or falls.
float SpiderClear (vector start, vector end)
{
	tracearea(start, end, '-16 -16 0', '16 16 28', FALSE, self);
	return !trace_startsolid && !trace_allsolid && trace_fraction == 1;
}

// [2026-12-17] Komi - The rim itself can hide the player mid-climb, so finish the tested route without tracking through the wall.
float SpiderRouteValid ()
{
	vector normal;
	normal = self.pos1 - self.pos2;
	normal_z = 0;
	if (self.teleport_time > time || vlen(normal - self.movedir * 19) > 0.1)
		return FALSE;
	if (!cvar("jsp_spiderclimbing") || self.enemy.classname != "player" || self.enemy.health <= 0 ||
		hidden_player(self.enemy) || !(self.enemy.flags2 & FL_ALIVE) || (self.enemy.artifact_active & ARTFLAG_STONED))
		return FALSE;
	if (vlen(self.enemy.origin - self.monster_last_seen) > 96)
		if (visible(self.enemy))
			return FALSE;
	return TRUE;
}


void SpiderClimbUp () [++ $swalk1..$swalk16]
{
vector next, start, end;
	// [2026-12-17] Komi - A teleporter can move a climber without imparting velocity, so keep its destination and discard the old landing.
	if (self.teleport_time > time || vhlen(self.origin - self.pos1) > 1 || self.origin_z > self.pos2_z + 14)
	{
		next = self.origin;
		spider_detach();
		setorigin(self, next);
		self.angles_x = self.angles_z = 0;
		self.spiderActiveCount = 0;
		self.think = SpiderRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	if (!SpiderRouteValid() || time >= 0 - self.spiderGoPause || vlen(self.velocity) > 1)
	{
		spider_release(FALSE);
		return;
	}
	start = spider_launch_origin(self.origin, self.movedir);
	next = self.origin;
	next_z += 2 + self.speed * 0.25;
	if (next_z >= self.pos2_z + 14)
		next_z = self.pos2_z + 14;
	end = spider_launch_origin(next, self.movedir);
	if (!SpiderClear(start, end))
	{
		spider_release(FALSE);
		return;
	}
	if (next_z >= self.pos2_z + 14)
	{
		if (!SpiderClear(end, self.pos2))
		{
			spider_release(FALSE);
			return;
		}
		spider_detach();
		self.angles_x = self.angles_z = 0;
		self.spiderActiveCount = 0;
		self.think = SpiderRun;
		self.monster_duration = 0;
		setorigin(self, self.pos2);
		self.flags(+)FL_ONGROUND;
		thinktime self : SPIDER_FRAME_TIME;
		walkmove(0, 0, FALSE);
		return;
	}
	if (next_z < self.pos2_z)
	{
		self.angles_x = spider_turn(self.angles_x, 90);
		traceline(next + self.movedir * 3, next - self.movedir * 3, TRUE, self);
		if (trace_fraction == 1 || trace_startsolid || trace_ent != world || trace_plane_normal * self.movedir < 0.999)
		{
			spider_release(FALSE);
			return;
		}
	}
	else
		self.angles_x = (self.pos2_z + 14 - next_z) * 6;
	setorigin(self, next);
	if (self.frame == $swalk1 || self.frame == $swalk9)
		spider_noise();
	thinktime self : SPIDER_FRAME_TIME;
	walkmove(0, 0, FALSE);
}

void SpiderApproachWall () [++ $swalk1..$swalk16]
{
vector start, delta;
float distance;
	self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
	// [2026-12-18] Komi - A push parallel to the wall normal leaves movedir unchanged, but must still interrupt the approach.
	if (vlen(self.velocity) > 1)
	{
		self.monster_stage = 0;
		self.monster_duration = time + 0.2;
		return;
	}
	if (!SpiderRouteValid() || time > self.monster_duration)
		return;
	MonsterCheckContents();
	if (!(self.flags & FL_ONGROUND))
	{
		self.think = SpiderApproachWall;
		return;
	}
	start = spider_launch_origin(self.pos1, self.movedir);
	delta = start - self.origin;
	if (fabs(delta_z) > 2)
		return;
	delta_z = 0;
	distance = vlen(delta);
	if (distance > self.speed)
	{
		self.ideal_yaw = vectoyaw(delta);
		ChangeYaw();
		self.think = SpiderApproachWall;
		if (!walkmove(vectoyaw(delta), self.speed, FALSE) && self.think == SpiderApproachWall)
		{
			// [2026-12-17] Komi - Let ordinary pursuit jump a gap and briefly remember the route if the landing is below the rim.
			self.think = SpiderRun;
			if (!self.monster_stage)
				self.monster_stage = -1;
		}
		return;
	}
	if (!SpiderClear(self.origin, start))
		return;
	self.flags(-)FL_ONGROUND;
	self.flags(-)FL_PARTIALGROUND;
	self.flags(+)FL_FLY;
	spider_attach(self.pos1, self.movedir);
	self.angles_x = spider_turn(self.angles_x, 90);
	self.angles_z = 0;
	self.angles_y = vectoyaw(self.movedir * -1);
	self.spiderGoPause = 0 - (time + 3);
	self.think = SpiderClimbUp;
	thinktime self : SPIDER_FRAME_TIME;
}

// [2026-12-17] Komi - Check floor support on both legs so a gap on the way to the corner cannot veto a safe climb.
float SpiderWalkLeg (vector start, vector end)
{
vector delta;
float steps;
	delta = end - start;
	delta_z = 0;
	steps = ceil(vlen(delta) / 20);
	if (steps > 0)
		delta = delta * (1 / steps);
	while (steps > 0)
	{
		start += delta;
		tracearea(start + '0 0 18', start - '0 0 18', '-16 -16 0', '16 16 28', TRUE, self);
		if (trace_fraction == 1 || trace_startsolid || trace_plane_normal_z < 0.7)
			return FALSE;
		start = trace_endpos;
		steps -= 1;
	}
	return fabs(start_z - end_z) <= 18;
}

float SpiderFasterWalk (vector foot, vector side, float wallTime)
{
vector corner;
float walkTime;
	corner = foot + side;
	walkTime = vlen(corner - self.origin);
	walkTime += vlen(self.enemy.origin - corner);
	walkTime = walkTime * SPIDER_FRAME_TIME / self.speed;
	if (walkTime >= wallTime)
		return FALSE;
	if (!SpiderClear(self.origin, corner))
		return FALSE;
	if (!SpiderWalkLeg(self.origin, corner))
		return FALSE;
	return SpiderWalkLeg(corner, self.enemy.origin);
}

float SpiderWallRoute (vector face, vector normal, vector side)
{
vector feet, foot, ledge, above;
float rise, wallTime, run;
	feet = face + normal + '0 0 14';
	foot = spider_launch_origin(feet, normal);
	ledge = feet - normal * 19;
	above = ledge;
	above_z = self.enemy.origin_z + 12;
	traceline(above, ledge, TRUE, self);
	if (trace_fraction == 1 || trace_startsolid || trace_ent != world || trace_plane_normal_z != 1)
		return FALSE;
	ledge = trace_endpos;
	rise = ledge_z - foot_z;
	if (rise < 30 || rise > 256)
		return FALSE;
	above = foot;
	above_z = ledge_z;
	traceline(feet + normal * 3, feet - normal * 3, TRUE, self);
	if (trace_startsolid || trace_fraction == 1 || trace_ent != world || trace_plane_normal * normal < 0.999)
		return FALSE;
	if (!SpiderClear(self.origin, foot))
		return FALSE;
	if (!SpiderClear(foot, above))
		return FALSE;
	if (!SpiderClear(above, ledge))
		return FALSE;
	run = vlen(foot - self.origin);
	wallTime = vlen(self.enemy.origin - ledge);
	wallTime = (run + wallTime) * SPIDER_FRAME_TIME / self.speed + rise * SPIDER_FRAME_TIME / (2 + self.speed * 0.25);
	if (SpiderFasterWalk(foot, side * 64, wallTime))
		return -1;
	if (SpiderFasterWalk(foot, side * -64, wallTime))
		return -1;
	self.velocity = '0 0 0';
	self.spiderActiveCount = 0;
	self.pos1 = feet;
	self.pos2 = ledge;
	self.movedir = normal;
	self.monster_last_seen = self.enemy.origin;
	self.monster_duration = time + 0.5 + run * 0.05 / self.speed;
	self.think = SpiderApproachWall;
	thinktime self : SPIDER_FRAME_TIME;
	return TRUE;
}

// [2026-12-17] Komi - A spider can fit under an overhang that blocks its jump. Check the floor below before stepping off the lip.
float SpiderDropFloor (vector start)
{
	tracearea(start, start - '0 0 257', '-16 -16 0', '16 16 28', FALSE, self);
	if (trace_startsolid || trace_fraction == 1 || trace_ent != world || trace_plane_normal_z < 0.7)
		return FALSE;
	if (self.origin_z - trace_endpos_z <= 18 || fabs(trace_endpos_z - self.enemy.origin_z) > 18)
		return FALSE;
	if (trace_inwater || pointcontents(trace_endpos + '0 0 1') != CONTENT_EMPTY)
		return FALSE;
	traceline(trace_endpos + '0 0 1', trace_endpos - '0 0 18', TRUE, self);
	return !trace_startsolid && trace_fraction < 1 && trace_ent == world && trace_plane_normal_z >= 0.7;
}

float SpiderStepDown (vector delta)
{
vector facing, next, probe;
float moved, distance;
	if (self.flags & FL_PARTIALGROUND || self.groundentity != world || self.waterlevel > 0)
		return FALSE;
	distance = vlen(delta);
	if (distance < 70 || distance > 384)
		return FALSE;
	if (!spider_prey())
		return FALSE;
	// [2026-12-17] Komi - Use walkmove's whole-degree heading for both checks so they agree at the edge of the floor.
	facing = '0 0 0';
	facing_y = vectoyaw(delta);
	makevectors(facing);
	next = self.origin + v_forward * self.speed;
	probe = self.origin + v_forward * 40;
	if (!SpiderClear(self.origin, probe))
		return FALSE;
	if (!SpiderDropFloor(probe))
		return FALSE;
	// [2026-12-17] Komi - Check the actual first unsupported step as well, since the landing beyond a gap may be safe.
	tracearea(next, next - '0 0 18', '-16 -16 0', '16 16 28', FALSE, self);
	if (trace_startsolid || trace_allsolid)
		return FALSE;
	if (trace_fraction == 1)
		if (!SpiderDropFloor(next))
			return FALSE;

	self.ideal_yaw = facing_y;
	ChangeYaw();
	// [2026-12-17] Komi - Relax edge avoidance for one checked step and let gravity and normal trigger touches handle the descent.
	self.flags(+)FL_PARTIALGROUND;
	moved = walkmove(facing_y, self.speed, FALSE);
	self.flags(-)FL_PARTIALGROUND;
	if (moved && self.think == SpiderRun)
		thinktime self : SPIDER_FRAME_TIME;
	return moved;
}

void SpiderSurfaceApproach ();
void SpiderRimWalk ();
float SpiderSurfacePlan (float retry, vector destination, float remembered, float resuming);

// [2026-12-17] Komi - Keep the walking animation and turn the original model onto the new face over several frames.
void SpiderSurfaceTurn (vector normal, vector along)
{
float pitch, yaw, roll;
vector side, wallHeading;
	pitch = roll = 0;
	if (normal_z == 0)
	{
		// [2026-12-18] Komi - Rotate in the wall plane so the feet stay on the same side during a diagonal turn.
		side_x = 0 - normal_y;
		side_y = normal_x;
		side_z = 0;
		wallHeading_x = along * side;
		wallHeading_y = along_z;
		wallHeading_z = 0;
		yaw = vectoyaw(side);
		pitch = vectoyaw(wallHeading);
		roll = -90;
	}
	else if (normal_z > 0 && normal_z < 0.7)
	{
		yaw = vectoyaw(along);
		wallHeading_x = vhlen(along);
		wallHeading_y = along_z;
		wallHeading_z = 0;
		pitch = vectoyaw(wallHeading);
	}
	else if (normal_z < 0)
	{
		pitch = 180;
		yaw = vectoyaw(along * -1);
	}
	else
		yaw = vectoyaw(along);
	self.angles_x = spider_turn(self.angles_x, pitch);
	self.angles_y = spider_turn(self.angles_y, yaw);
	self.angles_z = spider_turn(self.angles_z, roll);
}

void SpiderSurfaceGrip (vector start, vector normal, vector along)
{
	spider_attach(start + '0 0 14' - spider_launch_origin('0 0 14', normal), normal);
	self.pos1 = along;
	self.pos2 = start;
	SpiderSurfaceTurn(normal, along);
	self.think = SpiderSurfaceRun;
	thinktime self : SPIDER_FRAME_TIME;
	walkmove(0, 0, FALSE);
}

void SpiderSurfaceSettle () [++ $swalk1..$swalk16]
{
float crossed;
	SpiderSurfaceTurn('0 0 1', self.pos1);
	thinktime self : SPIDER_FRAME_TIME;
	if (self.angles_x || self.angles_z)
		return;
	self.think = SpiderRun;
	if (self.monster_stage == SPIDER_SHORE)
	{
		self.monster_stage = 0;
		if (!spider_prey() && !SpiderRecall())
		{
			self.enemy = world;
			ai_lost_enemy();
		}
		return;
	}
	// [2026-12-18] Komi - An intermediate ledge can still hide the upper floor after the spider has climbed past an obstacle.
	crossed = self.monster_stage == -6;
	if (!crossed && self.monster_stage != -7)
		return;
	// [2026-12-18] Komi - Resume once from the actual landing, keeping the original destination while the next wall hides the player.
	self.monster_stage = 0;
	if (self.path_last != self.enemy || self.enemy.classname != "player" || self.enemy.health <= 0 ||
		hidden_player(self.enemy) || (self.enemy.artifact_active & ARTFLAG_STONED) || !(self.flags & FL_ONGROUND) ||
		self.teleport_time > time || vlen(self.velocity) > 1 || !cvar("jsp_spiderclimbing") || !cvar("pr_spidercrossing"))
		return;
	if (self.goalentity != self.enemy && !PursuitWaypoint())
		return;
	if (!crossed)
	{
		if (!cvar("pr_monstermovement") || spider_prey())
			return;
	}
	else if (spider_prey())
		self.monster_last_seen = self.enemy.origin;
	SpiderSurfacePlan(FALSE, self.monster_last_seen, TRUE, crossed);
}

// [2026-12-18] Komi - Keep following the surface out of sight without asking the engine for a pounce at the player's current position.
float SpiderAdvanceMode (float seen)
{
	if (!seen && cvar("pr_pursuitroutes"))
		return 4;
	return 2;
}

// [2026-12-18] Komi - A surface attack needs a clear flight to the player both before the warning and at takeoff.
vector SpiderSurfaceShot (float latch)
{
vector strikeAim;
	if (latch)
	{
		if (!cvar("jsp_spiderlatch") || !(self.spiderType & 1) || self.enemy.monster_duration > time ||
			SpiderLatched(self.enemy) || self.enemy.frozen > 0 || self.abslight || self.drawflags != SCALE_ORIGIN_BOTTOM)
			return '0 0 0';
		strikeAim = SpiderFace(self.enemy);
	}
	else
	{
		strikeAim = (self.enemy.absmin + self.enemy.absmax) * 0.5;
	}
	return spider_path(14, self.speed, self.pos2, self.movedir, strikeAim);
}

void SpiderSurfaceAim ()
{
vector shotVelocity, normal, oldSpot, facing;
float flight;
	normal = normalize(self.mins + self.maxs);
	oldSpot = self.origin;
	if (self.teleport_time > time || vlen(spider_launch_origin(oldSpot, normal) - self.pos2) > 2)
	{
		spider_detach();
		setorigin(self, oldSpot);
		self.angles_x = self.angles_z = 0;
		self.think = SpiderRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	if (vlen(self.velocity) > 1 || normal * self.movedir < 0.999)
	{
		SpiderRepelled(self);
		return;
	}
	if (!cvar("jsp_spiderclimbing") || !cvar("pr_spidersteer") || self.path_last != self.enemy ||
		!spider_prey() || SpiderProtected(self.enemy))
	{
		spider_release(FALSE);
		return;
	}
	if (spider_path(16, self.speed, self.pos2, self.movedir, self.pos1) == '0 0 0')
	{
		spider_release(FALSE);
		return;
	}
	if (time < self.monster_duration)
	{
		if (self.frame < $sjump4)
			self.frame += 1;
		facing = SpiderFace(self.enemy) - self.pos2;
		facing -= self.movedir * (self.movedir * facing);
		if (vlen(facing) > 1)
			SpiderSurfaceTurn(self.movedir, normalize(facing));
		thinktime self : 0.05;
		return;
	}
	shotVelocity = SpiderSurfaceShot(self.spiderActiveCount);
	if (shotVelocity == '0 0 0')
	{
		self.spiderActiveCount = 0;
		self.think = SpiderSurfaceRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	flight = trace_plane_dist;
	spider_detach();
	self.ideal_yaw = vectoyaw(shotVelocity);
	self.velocity = shotVelocity;
	self.touch = SpiderJumpTouch;
	if (self.spiderActiveCount)
		self.touch = SpiderLatchTouch;
	self.spiderActiveCount = 0;
	self.monster_stage = 0;
	self.monster_duration = time + flight + 0.12;
	self.frame = $sjump5;
	self.think = SpiderLatchFlight;
	thinktime self : 0.05;
}

float SpiderSurfaceAttack ()
{
float latch;
	if (self.jump_flag > time || self.monster_check > time || self.owner != world ||
		self.controller != world || SpiderProtected(self.enemy))
		return FALSE;
	self.monster_check = time + 0.15;
	latch = SpiderSurfaceShot(TRUE) != '0 0 0';
	if (!latch)
		if (SpiderSurfaceShot(FALSE) == '0 0 0')
			return FALSE;
	// [2026-12-18] Komi - Keep the route and heading through the warning so a canceled attack can resume the same climb.
	self.spiderActiveCount = latch;
	self.jump_flag = time + 7;
	self.last_attack = time;
	self.path_last = self.enemy;
	self.monster_duration = time + 0.45;
	self.frame = $sjump1;
	self.think = SpiderSurfaceAim;
	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	thinktime self : 0.05;
	return TRUE;
}

// [2026-12-21] Komi - A pool can have sheer walls without a shore, so wait above the water until a visible target comes within reach.
void SpiderWaterWait () [++ $swait1..$swait25]
{
vector normal;
	normal = normalize(self.mins + self.maxs);
	if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderwater") || self.teleport_time > time ||
		vlen(spider_launch_origin(self.origin, normal) - self.pos2) > 2 || vlen(self.velocity) > 1 || normal * self.movedir < 0.999)
	{
		self.think = SpiderSurfaceRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	tracearea(self.pos2, self.pos2 - normal * 3, '-16 -16 0', '16 16 28', FALSE, self);
	if (trace_fraction == 1 || trace_startsolid || trace_ent != world || trace_plane_normal * normal < 0.999 ||
		pointcontents(self.pos2) != CONTENT_EMPTY)
	{
		spider_release(FALSE);
		return;
	}
	self.spiderGoPause = 0 - (time + 1);
	self.air_finished = time + 12;
	thinktime self : 0.1;
	if (!spider_prey())
	{
		self.enemy = world;
		LocateTarget();
		if (self.think != SpiderWaterWait)
			return;
	}
	if (spider_prey() && self.enemy.waterlevel < 3)
		if (SpiderSurfaceAttack())
			return;
	// [2026-12-21] Komi - Breathing room is a safe place to look for dry ground even after losing sight of the player.
	if (self.monster_duration <= time && SpiderNavigation() && cvar("pr_spiderprogress"))
	{
		self.finaldest = self.pos2 + '0 0 256';
		if (self.enemy == world && self.path_last.classname == "player")
			self.enemy = self.path_last;
		if (spider_prey())
		{
			self.path_last = self.enemy;
			self.monster_last_seen = self.enemy.origin;
			self.search_time = time + 5;
		}
		if (SpiderRecall())
		{
			if (self.monster_last_seen_z > self.pos2_z)
				self.finaldest = self.monster_last_seen;
		}
		else
			self.enemy = world;
		self.spiderGoPause = 0 - (time + 8);
		self.monster_stage = SPIDER_SHORE;
		self.think = SpiderSurfaceRun;
		thinktime self : SPIDER_FRAME_TIME;
	}
}

void SpiderSurfaceRun () [++ $swalk1..$swalk16]
{
vector along, next, normal, delta;
float seen, reach, steer, escaping, shore;
	// [2026-12-17] Komi - Push triggers overwrite movedir, so reconstruct the attached face from the hit box before testing displacement.
	normal = normalize(self.mins + self.maxs);
	if (self.teleport_time > time || (vlen(self.velocity) <= 1 && vlen(spider_launch_origin(self.origin, normal) - self.pos2) > 2))
	{
		next = self.origin;
		spider_detach();
		setorigin(self, next);
		self.angles_x = self.angles_z = 0;
		self.think = SpiderRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	if (vlen(self.velocity) > 1 || normal * self.movedir < 0.999)
	{
		spider_detach();
		self.angles_x = self.angles_z = 0;
		self.spiderActiveCount = -1;
		self.think = SpiderJumpOffWall;
		self.movetype = MOVETYPE_TOSS;
		thinktime self : 0.05;
		return;
	}
	escaping = self.monster_stage == -12;
	shore = self.monster_stage == SPIDER_SHORE;
	if (shore)
	{
		if (!SpiderNavigation() || !cvar("pr_spiderprogress") || time >= 0 - self.spiderGoPause)
		{
			spider_release(FALSE);
			return;
		}
	}
	else if (escaping)
	{
		if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderwater") || time >= 0 - self.spiderGoPause)
		{
			spider_release(FALSE);
			return;
		}
		// [2026-12-21] Komi - Check for drowning at the normal patrol interval independently of the faster climbing animation.
		if (time >= self.monster_check)
		{
			MonsterCheckContents();
			self.monster_check = time + 0.1;
		}
		if (self.pos2_z + 0.01 >= self.finaldest_z && pointcontents(self.pos2) == CONTENT_EMPTY)
		{
			self.spiderGoPause = 0 - (time + 1);
			self.think = SpiderWaterWait;
			thinktime self : 0.1;
			return;
		}
	}
	else if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderpath") || time >= 0 - self.spiderGoPause ||
		(self.monster_stage <= -10 && (self.path_last != self.enemy || !cvar("pr_spidertraildown") || !cvar("pr_monstermovement"))) ||
		(self.monster_stage == -9 && (self.path_last != self.enemy || !cvar("pr_spiderdetour"))) ||
		(self.monster_stage == -6 && (self.path_last != self.enemy || !cvar("pr_spidercrossing"))) ||
		self.enemy.classname != "player" || self.enemy.health <= 0 ||
		hidden_player(self.enemy) || !(self.enemy.flags2 & FL_ALIVE) || (self.enemy.artifact_active & ARTFLAG_STONED))
	{
		spider_release(FALSE);
		return;
	}
	seen = spider_prey();
	// [2026-12-21] Komi - A swimmer can surface while the spider is still climbing toward a dry landing.
	if (shore && !seen && self.monster_check <= time)
	{
		self.monster_check = time + 0.1;
		LocateTarget();
		if (spider_prey())
		{
			seen = TRUE;
			self.path_last = self.enemy;
			self.monster_check = 0;
		}
		else if (!SpiderRecall())
			self.enemy = world;
	}
	steer = cvar("pr_spidersteer");
	if (seen && !escaping)
	{
		if (steer)
			if (SpiderSurfaceAttack())
				return;
		delta = self.enemy.origin - self.pos2;
		reach = 72;
		if (self.monster_stage == -5)
			reach = 40;
		if (!steer && self.movedir_z < 0 && delta_z <= -48 && delta_z >= -208 && vhlen(delta) <= reach)
		{
			spider_release(TRUE);
			return;
		}
		// [2026-12-18] Komi - Finish a supported climb when the player moves, then resume pursuit from the new floor.
		if (steer || self.monster_stage != -5)
		{
			self.monster_last_seen = self.enemy.origin;
			self.search_time = time + 5;
			if (self.mintel && self.path_last == self.enemy && cvar("pr_monstermovement"))
				self.wallspot = (self.enemy.absmin + self.enemy.absmax) * 0.5;
		}
		else if (vlen(self.enemy.origin - self.monster_last_seen) > 96)
		{
			spider_release(FALSE);
			return;
		}
	}
	// [2026-12-18] Komi - Keep the approach to a hidden ledge or a planned gap until the spider can pursue on the exposed side.
	// [2026-12-21] Komi - Reacquiring the player restores normal steering and attacks while keeping the checked hit box through the turn.
	if (escaping)
		along = spider_path(23, self.speed, self.pos2, self.movedir, self.pos1);
	else if (shore)
	{
		along = spider_path(25, self.speed, self.finaldest, self.pos2, self.movedir);
		if (trace_plane_dist < 0)
		{
			thinktime self : SPIDER_FRAME_TIME;
			return;
		}
		if (along == '0 0 0')
		{
			self.monster_stage = -12;
			self.monster_duration = time + 3;
			self.think = SpiderWaterWait;
			thinktime self : 0.1;
			return;
		}
	}
	else if (self.monster_stage == SPIDER_NAVIGATE)
	{
		if (!cvar("pr_spidernav"))
		{
			spider_release(FALSE);
			return;
		}
		along = spider_path(24, self.speed, self.monster_last_seen, self.pos2, self.movedir);
		if (trace_plane_dist < 0)
		{
			thinktime self : SPIDER_FRAME_TIME;
			return;
		}
		if (trace_plane_dist == 2 || along == '0 0 0')
		{
			spider_release(FALSE);
			return;
		}
	}
	else if (self.monster_stage == -11)
		along = spider_path(4, self.speed, self.pos2, self.movedir, self.pos1);
	else if (self.monster_stage == -10 && !seen)
		along = spider_path(21, self.speed, self.pos2, self.movedir, self.pos1);
	else if (self.monster_stage == -9)
		along = spider_path(19, self.speed, self.pos2, self.movedir, self.pos1);
	else if (steer && seen && self.monster_stage != -6 && (self.movedir_z < 0 ||
		(delta * self.movedir > 16 && (self.monster_stage != -5 || delta_z > 32 || self.pos1_z < 1))))
		along = spider_path(15, self.speed, self.pos2, self.movedir, self.pos1);
	else if ((self.monster_stage == -4 || self.monster_stage == -6 || self.monster_stage == -10) && cvar("pr_spiderdescent"))
		along = spider_path(8, self.speed, self.pos2, self.movedir, self.pos1);
	else
		along = spider_path(SpiderAdvanceMode(seen), self.speed, self.pos2, self.movedir, self.pos1);
	if (along == '0 0 0')
	{
		// [2026-12-21] Komi - A blocked landing is a reason to retrace the rim while the spider can still hold on.
		if (!escaping && self.monster_stage <= -10 && spider_path(16, self.speed, self.pos2, self.movedir, self.pos1) != '0 0 0')
		{
			if (self.monster_stage == -10)
			{
				self.monster_stage = -11;
				self.pos1 = self.pos1 * -1;
				self.spiderGoPause = 0 - (time + 3.5);
			}
			thinktime self : 0.1;
			return;
		}
		spider_release(FALSE);
		return;
	}
	next = trace_endpos;
	normal = trace_plane_normal;
	if (normal == '0 0 0')
	{
		if (!spider_prey())
		{
			spider_release(FALSE);
			return;
		}
		spider_release(TRUE);
		setorigin(self, next);
		return;
	}
	if (normal_z > 0.7)
	{
		spider_detach();
		self.pos1 = along;
		SpiderSurfaceTurn(normal, along);
		self.spiderActiveCount = 0;
		self.think = SpiderSurfaceSettle;
		if (!self.monster_stage && self.path_last == self.enemy && self.monster_last_seen_z - next_z >= 32)
			self.monster_stage = -7;
		else if (!shore && self.monster_stage != -6 && self.monster_stage != SPIDER_NAVIGATE)
			self.monster_stage = 0;
		self.monster_duration = 0;
		self.monster_check = 0;
		setorigin(self, next);
		tracearea(next, next - '0 0 2', '-16 -16 0', '16 16 28', FALSE, self);
		if (trace_fraction < 1 && !trace_startsolid && trace_plane_normal_z > 0.7)
		{
			self.groundentity = trace_ent;
			self.flags(+)FL_ONGROUND;
		}
		thinktime self : SPIDER_FRAME_TIME;
		walkmove(0, 0, FALSE);
		return;
	}
	// [2026-12-18] Komi - Turn across the ceiling toward the planned spot, even when the approach was along a side wall.
	if (!steer && self.monster_stage == -5 && normal_z < 0)
	{
		delta = self.monster_last_seen - next;
		delta_z = 0;
		if (vlen(delta) > 1)
			along = normalize(delta);
	}
	if (self.frame == $swalk1 || self.frame == $swalk9)
		spider_noise();
	SpiderSurfaceGrip(next, normal, along);
}

// [2026-12-18] Komi - A small drop onto a slope can leave one foot beyond the step limit even though the entire landing is dry and close.
float SpiderLowFloor (vector spot)
{
	traceline(spot + '0 0 1', spot - '0 0 36', FALSE, self);
	return !trace_startsolid && !trace_allsolid && !trace_inwater && trace_fraction < 1 &&
		trace_ent == world && trace_plane_normal_z > 0.7 && pointcontents(trace_endpos + '0 0 1') == CONTENT_EMPTY;
}

float SpiderLipStep (vector delta)
{
vector facing, next, lipEnd, corner;
float moved;
	if (self.groundentity != world || self.waterlevel > 0 || self.flags & FL_PARTIALGROUND ||
		vlen(self.velocity) > 1 || vlen(delta) < 40)
		return FALSE;
	facing = '0 0 0';
	facing_y = vectoyaw(delta);
	makevectors(facing);
	next = self.origin + v_forward * self.speed;
	lipEnd = self.origin + v_forward * 40;
	if (!SpiderClear(self.origin, lipEnd) || !SpiderLowFloor(lipEnd) || !SpiderLowFloor(next))
		return FALSE;
	corner = self.maxs;
	corner_z = 0;
	if (!SpiderLowFloor(next + corner) || !SpiderLowFloor(next - corner))
		return FALSE;
	corner_x = 0 - corner_x;
	if (!SpiderLowFloor(next + corner) || !SpiderLowFloor(next - corner))
		return FALSE;

	// [2026-12-18] Komi - Keep normal collision and trigger handling while crossing this one checked edge.
	self.flags(+)FL_PARTIALGROUND;
	moved = walkmove(facing_y, self.speed, FALSE);
	self.flags(-)FL_PARTIALGROUND;
	return moved;
}

// [2026-12-18] Komi - If a drop interrupts the walk to a climbable wall, follow its face down to a checked foothold.
float SpiderCrossLip ()
{
vector along;
	if (self.monster_stage == -5 || self.path_last != self.enemy || !cvar("pr_spidercrossing") ||
		self.waterlevel > 0 || !(self.flags & FL_ONGROUND) || (self.flags & FL_PARTIALGROUND) ||
		self.groundentity.velocity != '0 0 0' || self.groundentity.avelocity != '0 0 0')
		return FALSE;
	along = spider_path(10, self.speed, self.pos2, '0 0 0', '0 0 0');
	if (along == '0 0 0')
		return FALSE;
	self.pos1 = along;
	self.pos2 = self.origin;
	self.movedir = '0 0 1';
	self.monster_stage = -6;
	self.monster_duration = time + 1;
	self.think = SpiderRimWalk;
	return TRUE;
}

void SpiderSurfaceApproach () [++ $swalk1..$swalk16]
{
vector delta, face;
float moved, escaping;
	escaping = self.monster_stage == -12;
	self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
	if (escaping)
	{
		if (!cvar("pr_spiderwater") || vlen(self.velocity) > 1)
			return;
		// [2026-12-21] Komi - A blocked approach needs a few ordinary steps before probing the same wall again.
		self.monster_check = time + 0.2;
	}
	if (self.monster_stage == -9 && (self.path_last != self.enemy || !cvar("pr_spiderdetour")))
		return;
	if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderpath") || time > self.monster_duration ||
		self.teleport_time > time)
		return;
	if (!escaping && ((self.enemy != self.goalentity && !PursuitWaypoint()) || self.enemy.classname != "player" ||
		self.enemy.health <= 0 || hidden_player(self.enemy)))
		return;
	MonsterCheckContents();
	if (!(self.flags & FL_ONGROUND))
		return;
	delta = self.pos2 - self.origin;
	// [2026-12-18] Komi - Follow a shallow descent to the chosen wall even if the lip hides the player on the way.
	if (delta_z < -2 || delta_z > 36)
		return;
	delta_z = 0;
	if (vlen(delta) > self.speed)
	{
		self.ideal_yaw = vectoyaw(delta);
		ChangeYaw();
		self.think = SpiderSurfaceApproach;
		face = self.movedir;
		moved = walkmove(vectoyaw(delta), self.speed, FALSE);
		if (!escaping && !moved && self.think == SpiderSurfaceApproach)
			moved = SpiderLipStep(delta);
		if ((!moved || self.movedir != face || vlen(self.velocity) > 1) && self.think == SpiderSurfaceApproach)
		{
			if (!escaping && !moved && self.movedir == face && vlen(self.velocity) <= 1)
				if (SpiderCrossLip())
					return;
			self.think = SpiderRun;
			self.monster_stage = -3;
			self.monster_duration = time + 0.2;
		}
		return;
	}
	if (self.movedir_z == 1)
	{
		self.monster_duration = 0;
		return;
	}
	// [2026-12-18] Komi - Test the actual height of the foothold before attaching, so a change of floor cannot lift the spider.
	self.pos2_z = self.origin_z;
	if (vlen(self.velocity) > 1 || !SpiderClear(self.origin, self.pos2))
		return;
	if (escaping)
	{
		if (spider_path(23, self.speed, self.pos2, self.movedir, self.pos1) == '0 0 0')
			return;
	}
	else if (self.monster_stage == -9)
	{
		if (spider_path(19, self.speed, self.pos2, self.movedir, self.pos1) == '0 0 0')
			return;
	}
	else if (spider_path(SpiderAdvanceMode(spider_prey()), self.speed, self.pos2, self.movedir, self.pos1) == '0 0 0')
		return;
	self.flags(-)FL_ONGROUND;
	self.flags(-)FL_PARTIALGROUND;
	self.flags(+)FL_FLY;
	self.spiderGoPause = 0 - (time + 3.5);
	if (escaping)
		self.spiderGoPause = 0 - (time + 1 + (self.finaldest_z - self.pos2_z) * SPIDER_FRAME_TIME / (2 + self.speed * 0.25));
	SpiderSurfaceGrip(self.pos2, self.movedir, self.pos1);
}

float SpiderSurfacePlan (float retry, vector destination, float remembered, float resuming)
{
vector along, next, normal, side, delta;
float cost, jump;
vector exitDir;
	if (self.groundentity != world && (self.groundentity.velocity != '0 0 0' || self.groundentity.avelocity != '0 0 0'))
		return FALSE;
	if (self.waterlevel > 0 || (self.flags & FL_PARTIALGROUND))
		return FALSE;
	jump = self.jump_flag <= time;
	if (remembered)
		jump = 3;
	// [2026-12-18] Komi - A canopy can require a climb away from the player followed by a jump from a nearby ledge.
	along = '0 0 0';
	if (jump == 1 && (destination_z - self.origin_z > 96 || vhlen(destination - self.origin) > 256) && cvar("pr_spiderfoothold"))
		along = spider_path(12, self.speed, destination, '0 0 0', '0 0 0');
	if (along == '0 0 0')
	{
		// [2026-12-18] Komi - A failed approach costs extra on the next search only, so a clear alternative can win.
		if (retry)
			along = spider_path(jump, self.speed, destination, '0 0 -1', self.pos2);
		else
			along = spider_path(jump, self.speed, destination, '0 0 1', '0 0 0');
	}
	// [2026-12-21] Komi - Only search around the sides when the regular climb and leap have no safe finish.
	exitDir = '0 0 0';
	if (along == '0 0 0' && cvar("pr_spiderdetour") && !SpiderNavigation())
	{
		exitDir = spider_path(18, self.speed, destination, '0 0 0', '0 0 0');
		if (exitDir != '0 0 0')
			along = '0 0 1';
		else if (trace_plane_dist < 0 && !resuming)
		{
			// [2026-12-21] Komi - Retry a crowded search from the next walk pose, with fresh checks for the target and the ground.
			self.monster_duration = time;
			self.think = SpiderRun;
			thinktime self : SPIDER_FRAME_TIME;
			return TRUE;
		}
	}
	if (along == '0 0 0')
		return FALSE;
	next = trace_endpos;
	normal = trace_plane_normal;
	cost = trace_plane_dist;
	delta = destination - self.origin;
	delta_z = 0;
	if (vlen(delta) * SPIDER_FRAME_TIME < cost * self.speed)
	{
		if (SpiderWalkLeg(self.origin, destination))
			return -1;
		// [2026-12-18] Komi - After crossing a drop, keep the direct walk check but skip a second grid search for a detour.
		if (!resuming && cvar("pr_monstermovement"))
		if (cvar("pr_pursuitroutes"))
		{
			delta = spider_path(5, self.speed, destination, '1 0 0' * cost, '0 0 0');
			if (delta_x > 0)
				return -1;
		}
	}
	if (normal == '0 0 0')
	{
		self.jump_flag = time + 7;
		self.last_attack = time;
		self.angles_y = self.ideal_yaw = vectoyaw(next);
		self.flags(-)FL_ONGROUND;
		self.velocity = next;
		self.frame = $sjump1;
		self.spiderActiveCount = -1;
		self.think = SpiderJumpOffWall;
		thinktime self : 0.05;
		return TRUE;
	}
	side_x = 0 - normal_y;
	side_y = normal_x;
	side_z = 0;
	if (!remembered)
	{
		if (SpiderFasterWalk(next, side * 64, cost))
			return -1;
		if (SpiderFasterWalk(next, side * -64, cost))
			return -1;
	}
	// [2026-12-18] Komi - Grounded walkers retain landing velocity. Start a fresh approach at rest so new pushes still interrupt it.
	self.velocity = '0 0 0';
	self.spiderActiveCount = 0;
	self.pos1 = along;
	self.pos2 = next;
	self.movedir = normal;
	self.monster_stage = 0;
	self.monster_last_seen = destination;
	// [2026-12-18] Komi - Tie the saved approach to this player so a target change cancels the crossing.
	if (exitDir != '0 0 0')
	{
		// [2026-12-21] Komi - Save the exit heading so a reload under the ledge can finish the same turn.
		self.finaldest = exitDir;
		self.monster_stage = -9;
		self.path_last = self.enemy;
	}
	else if (resuming)
		self.path_last = world;
	else
		self.path_last = self.enemy;
	self.monster_duration = time + 0.5 + vlen(next - self.origin) * 0.05 / self.speed;
	self.think = SpiderSurfaceApproach;
	thinktime self : SPIDER_FRAME_TIME;
	return TRUE;
}

// [2026-12-18] Komi - Walk over the rim a stride at a time, checking the supporting surface again before turning down the wall.
void SpiderRimWalk () [++ $swalk1..$swalk16]
{
vector along, next, normal;
	self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
	if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderdescent") || time > self.monster_duration ||
		self.teleport_time > time || !(self.flags & FL_ONGROUND) || vlen(self.velocity) > 1 ||
		vlen(self.origin - self.pos2) > 1)
		return;
	if (self.monster_stage == -10)
	{
		if (self.path_last != self.enemy || !cvar("pr_spidertraildown") || !PursuitWaypoint() || hidden_player(self.enemy) ||
			(self.enemy.artifact_active & ARTFLAG_STONED) || vlen(self.goalentity.origin - (self.monster_last_seen + '0 0 28')) > 1)
			return;
	}
	else if (self.monster_stage == -6)
	{
		if (!cvar("pr_spidercrossing") || self.path_last != self.enemy || self.enemy.health <= 0 ||
			hidden_player(self.enemy) || (self.enemy.artifact_active & ARTFLAG_STONED) ||
			(self.goalentity != self.enemy && !PursuitWaypoint()))
			return;
	}
	else if (self.enemy != self.goalentity || !spider_prey())
		return;
	along = spider_path(8, self.speed, self.origin, '0 0 1', self.pos1);
	if (along == '0 0 0')
		return;
	next = trace_endpos;
	normal = trace_plane_normal;
	if (normal_z == 1)
	{
		self.pos2 = next;
		self.think = SpiderRimWalk;
		SpiderSurfaceTurn(normal, along);
		setorigin(self, next);
		walkmove(0, 0, FALSE);
		return;
	}
	self.flags(-)FL_ONGROUND;
	self.flags(-)FL_PARTIALGROUND;
	self.flags(+)FL_FLY;
	self.spiderGoPause = 0 - (time + 3.5);
	if (self.monster_stage != -6 && self.monster_stage != -10)
		self.monster_stage = -4;
	SpiderSurfaceGrip(next, normal, along);
}

// [2026-12-18] Komi - Walk sideways with the normal body before testing the larger climbing hull again at the edge.
void SpiderSideStep () [++ $swalk1..$swalk16]
{
vector delta;
float stride;
	self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
	if (!cvar("jsp_spiderclimbing") || !cvar("pr_spiderfoothold") || self.monster_stage != -6 ||
		self.path_last != self.enemy || self.enemy != self.goalentity || !spider_prey() ||
		self.teleport_time > time || time > self.monster_duration || !(self.flags & FL_ONGROUND) ||
		self.flags & FL_PARTIALGROUND || vlen(self.velocity) > 1 || self.waterlevel > 0)
		return;
	delta = self.pos2 - self.origin;
	if (fabs(delta_z) > 1 || vlen(delta) > 25)
		return;
	delta_z = 0;
	stride = vlen(delta);
	if (stride <= 1)
	{
		self.think = SpiderRimWalk;
		return;
	}
	if (stride > self.speed)
		stride = self.speed;
	self.ideal_yaw = vectoyaw(delta);
	ChangeYaw();
	self.think = SpiderSideStep;
	if (!walkmove(self.ideal_yaw, stride, FALSE) && self.think == SpiderSideStep)
		self.think = SpiderRun;
}

float SpiderTrySurface (float mode)
{
vector along, next, normal, walking;
	if (self.flags & FL_PARTIALGROUND || self.waterlevel > 0 || !cvar("pr_spiderdescent"))
		return FALSE;
	if (self.groundentity.velocity != '0 0 0' || self.groundentity.avelocity != '0 0 0')
		return FALSE;
	if (!spider_prey())
		return FALSE;
	along = spider_path(mode, self.speed, self.origin, '0 0 0', '0 0 0');
	if (along == '0 0 0')
		return FALSE;
	next = trace_endpos;
	normal = trace_plane_normal;
	if (mode == 13 || mode == 17)
		mode = 11;
	if (mode == 11 && (normal_z == 1 || cvar("pr_spidersteer")) && cvar("pr_monstermovement"))
	{
		walking = spider_path(5, self.speed, self.enemy.origin, '1 0 0' * trace_plane_dist, '0 0 0');
		if (walking_x > 0)
			return FALSE;
	}
	self.velocity = '0 0 0';
	self.spiderActiveCount = 0;
	self.monster_stage = 0;
	self.monster_last_seen = self.enemy.origin;
	self.monster_duration = time + 1;
	self.pos1 = along;
	self.pos2 = next;
	self.movedir = normal;
	if (normal_z == 1)
	{
		// [2026-12-18] Komi - Resume the crossing from the lower floor even if the ledge hides the player on the way down.
		if (mode == 11)
		{
			self.monster_stage = -6;
			self.path_last = self.enemy;
		}
		self.think = SpiderRimWalk;
		if (vlen(self.origin - next) > 1)
			self.think = SpiderSideStep;
	}
	else
	{
		self.monster_stage = -5;
		self.monster_check = 0;
		self.think = SpiderSurfaceApproach;
	}
	thinktime self : SPIDER_FRAME_TIME;
	return TRUE;
}

// [2026-12-18] Komi - Only extend uphill searches on engines that can cross a drop on the way to the next wall.
float SpiderClimbRange (float distance)
{
	if (distance <= 384)
		return TRUE;
	return distance <= 480 && cvar("pr_spidercrossing");
}

void SpiderForget ()
{
	self.monster_stage = 0;
	self.monster_duration = 0;
	self.path_last = self.enemy = world;
	self.monster_last_seen = self.wallspot = self.lastwaypointspot = '0 0 0';
	self.search_time = 0;
	self.attack_state = AS_STRAIGHT;
	ai_lost_enemy();
}

// [2026-12-21] Komi - Look around the last sighting from different directions without turning toward an unseen player.
void SpiderInvestigate ()
{
vector delta;
float bearing;
	if (self.monster_stage != SPIDER_INVESTIGATE)
	{
		self.monster_stage = SPIDER_INVESTIGATE;
		self.monster_duration = time + 2.5;
		self.finaldest = self.origin;
		self.ideal_yaw = vectoyaw(self.monster_last_seen - self.origin);
	}
	if (time >= self.monster_duration)
	{
		SpiderForget();
		return;
	}
	delta = self.monster_last_seen - self.origin;
	// [2026-12-21] Komi - On steps and slopes the walking hull can reach a foothold that the larger climbing hull cannot use yet.
	if (vlen(delta) > 70 && vlen(self.origin - self.finaldest) > 32)
	{
		self.monster_stage = 0;
		self.monster_duration = 0;
		return;
	}
	if (PursuitWaypoint())
	if (vhlen(delta) > 48)
	if (vlen(self.goalentity.origin - (self.monster_last_seen + '0 0 28')) <= 1)
	{
		pursue_enemy(self.speed, self.goalentity);
		return;
	}
	bearing = self.ideal_yaw;
	ChangeYaw();
	if (!walkmove(bearing, self.speed, FALSE))
	{
		if (self.think == SpiderRun)
		{
			self.ideal_yaw = anglemod(bearing + 90);
		}
	}
}

// [2026-12-21] Komi - Stay on the same plan across a floor, wall or ceiling and let the next verified support select the animation.
float SpiderNavigateGround (float seen)
{
vector along, next, normal, walk;
float status;
	along = spider_path(24, self.speed, self.monster_last_seen, self.origin, '0 0 1');
	status = trace_plane_dist;
	next = trace_endpos;
	normal = trace_plane_normal;
	if (along == '0 0 0' && status >= 0)
	{
		self.monster_stage = 0;
		if (seen)
		{
			self.monster_duration = time + 0.5;
			return FALSE;
		}
		SpiderInvestigate();
		return TRUE;
	}
	// [2026-12-21] Komi - A verified stair route can beat a long surface route even after a successful search.
	if (status > SPIDER_FRAME_TIME && (seen || PursuitWaypoint()))
	{
		walk = spider_path(5, self.speed, self.monster_last_seen, '1 0 0' * status, '0 0 0');
		if (walk_x > 0)
		{
			self.monster_stage = 0;
			if (seen)
				return FALSE;
			SpiderInvestigate();
			return TRUE;
		}
	}
	// [2026-12-21] Komi - Clear residual landing speed on entry only so subsequent pushes interrupt the route.
	if (self.monster_stage != SPIDER_NAVIGATE)
		self.velocity = '0 0 0';
	self.monster_stage = SPIDER_NAVIGATE;
	self.monster_duration = 0;
	self.attack_state = AS_STRAIGHT;
	self.spiderActiveCount = 0;
	self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
	if (status < 0)
		return TRUE;
	if (normal_z == 1)
	{
		SpiderSurfaceTurn(normal, along);
		setorigin(self, next);
		walkmove(0, 0, FALSE);
		return TRUE;
	}
	self.flags(-)FL_ONGROUND;
	self.flags(-)FL_PARTIALGROUND;
	self.flags(+)FL_FLY;
	self.spiderGoPause = 0 - (time + 5);
	SpiderSurfaceGrip(next, normal, along);
	return TRUE;
}

// [2026-12-21] Komi - Resolve perception before Raven's random strafing or a cached walking route can steer toward the live enemy.
float SpiderPursuit ()
{
float seen, trail, active;
vector delta;
entity previous;
	if (self.enemy.classname != "player" || self.controller != world || self.owner != world ||
		self.movetype != MOVETYPE_STEP || self.teleport_time > time || self.speed <= 0 ||
		!(self.flags & FL_ONGROUND) || !SpiderNavigation())
		return FALSE;
	trail = PursuitWaypoint();
	if (self.goalentity != self.enemy && !trail)
		return FALSE;
	seen = spider_prey();
	if (!seen && coop && self.search_time < time)
	{
		previous = self.enemy;
		if (FindTarget(TRUE))
		{
			if (self.enemy != previous)
			{
				self.monster_last_seen = self.wallspot = self.lastwaypointspot = '0 0 0';
				self.search_time = 0;
				self.path_last = world;
				self.monster_stage = 0;
				self.goalentity = self.enemy;
				return TRUE;
			}
		}
	}
	if (!seen && (hidden_player(self.enemy) || (self.enemy.artifact_active & ARTFLAG_STONED)))
	{
		SpiderForget();
		return TRUE;
	}
	if (self.enemy.health <= 0 || !(self.enemy.flags2 & FL_ALIVE))
		return FALSE;
	active = self.monster_stage == SPIDER_NAVIGATE;
	if (active && vlen(self.velocity) > 1)
	{
		self.monster_stage = 0;
		self.flags(-)FL_ONGROUND;
		thinktime self : SPIDER_FRAME_TIME;
		return TRUE;
	}
	if (seen)
	{
		self.goalentity = self.path_last = self.enemy;
		self.monster_last_seen = self.enemy.origin;
		self.wallspot = (self.enemy.absmin + self.enemy.absmax) * 0.5;
		self.search_time = time + 5;
		if (self.monster_stage == SPIDER_INVESTIGATE)
		{
			self.monster_stage = 0;
			self.monster_duration = 0;
		}
		delta = self.enemy.origin - self.origin;
		if (!active || (fabs(delta_z) <= 18 && vhlen(delta) < 100))
		{
			if (active)
				self.monster_stage = 0;
			return FALSE;
		}
	}
	else if (trail && self.monster_stage != SPIDER_INVESTIGATE && self.search_time > 0 && time <= self.search_time + 15)
	{
		self.monster_last_seen = self.goalentity.origin - '0 0 28';
		self.path_last = self.enemy;
	}
	else if (self.path_last != self.enemy || self.monster_last_seen == '0 0 0' ||
		self.search_time <= 0 || time > self.search_time + 15)
	{
		SpiderForget();
		return TRUE;
	}
	MonsterCheckContents();
	if (self.health <= 0 || self.think != SpiderRun)
		return TRUE;
	if (self.waterlevel > 0 || (self.flags & FL_PARTIALGROUND) ||
		self.groundentity.velocity != '0 0 0' || self.groundentity.avelocity != '0 0 0')
	{
		if (seen)
			return FALSE;
		SpiderInvestigate();
		return TRUE;
	}
	if (!seen && self.monster_stage == SPIDER_INVESTIGATE)
	{
		SpiderInvestigate();
		return TRUE;
	}
	return SpiderNavigateGround(seen);
}


float SpiderTryClimb ()
{
vector delta, normal, face, side;
float route, retry, gap;
	if (!(self.flags & FL_ONGROUND) || self.movetype != MOVETYPE_STEP || self.speed <= 0 ||
		self.enemy.classname != "player" || self.controller != world || self.teleport_time > time)
		return FALSE;
	if (!cvar("jsp_spiderclimbing"))
		return FALSE;
	if (self.monster_duration > time)
	{
		if (self.monster_stage != -1 || (self.flags & FL_PARTIALGROUND) || vlen(self.origin - self.pos1) > 80)
			return FALSE;
		self.monster_stage = -2;
		if (!SpiderRouteValid())
			return FALSE;
		self.think = SpiderApproachWall;
		thinktime self : SPIDER_FRAME_TIME;
		return TRUE;
	}
	// [2026-12-18] Komi - A leap from a climb can fall short of the far lip, so try its last visible destination once on landing.
	if (self.monster_stage == -8)
	{
		// [2026-12-18] Komi - A landing on a slope can register one foot before the climbing hull has support.
		if ((self.flags & FL_PARTIALGROUND) && self.jump_flag > time + 4)
			return FALSE;
		self.monster_stage = 0;
		if (self.goalentity == self.enemy && self.path_last == self.enemy && self.jump_flag > time + 4 &&
			self.monster_last_seen_z - self.origin_z >= 32 && SpiderClimbRange(vhlen(self.monster_last_seen - self.origin)) &&
			self.enemy.health > 0 && (self.enemy.flags2 & FL_ALIVE) && !hidden_player(self.enemy) &&
			!(self.enemy.artifact_active & ARTFLAG_STONED) && cvar("pr_monstermovement") && cvar("pr_spidercrossing") && !spider_prey())
			return SpiderSurfacePlan(FALSE, self.monster_last_seen, TRUE, TRUE) > 0;
	}
	if (self.goalentity != self.enemy)
	{
		if (!PursuitWaypoint() || hidden_player(self.enemy) || (self.enemy.artifact_active & ARTFLAG_STONED))
			return FALSE;
		// [2026-12-18] Komi - The waypoint stores the player's center when last seen, while the route planner needs the height of the floor.
		face = self.goalentity.origin - '0 0 28';
		// [2026-12-21] Komi - Search for an edge from the last sighting even when the trail lies directly beneath the walkway.
		if (face_z - self.origin_z <= -32 && cvar("pr_spidertraildown"))
		{
			if ((self.flags & FL_PARTIALGROUND) || self.waterlevel > 0 || self.groundentity.velocity != '0 0 0' ||
				self.groundentity.avelocity != '0 0 0' || self.origin_z - face_z > 256 || vhlen(face - self.origin) > 384)
				return FALSE;
			normal = spider_path(20, self.speed, face, '0 0 0', '0 0 0');
			if (normal == '0 0 0')
			{
				if (trace_plane_dist < 0)
				{
					self.think = SpiderRun;
					thinktime self : SPIDER_FRAME_TIME;
					return TRUE;
				}
				self.monster_duration = time + 0.3;
				return FALSE;
			}
			self.velocity = '0 0 0';
			self.spiderActiveCount = 0;
			self.monster_stage = -10;
			self.monster_last_seen = face;
			self.path_last = self.enemy;
			self.monster_duration = time + 1.5;
			self.pos1 = normal;
			self.pos2 = self.origin;
			self.think = SpiderRimWalk;
			thinktime self : SPIDER_FRAME_TIME;
			return TRUE;
		}
		if (face_z - self.origin_z < 32 || !SpiderClimbRange(vhlen(face - self.origin)))
			return FALSE;
		retry = self.monster_stage == -3 && time < self.monster_duration + 0.5;
		self.monster_stage = 0;
		self.monster_duration = time + 0.2;
		return SpiderSurfacePlan(retry, face, TRUE, FALSE) > 0;
	}
	// [2026-12-18] Komi - Search the fixed end of an exhausted trail once, even if the player has since left that ledge.
	if (self.path_last == self.enemy && self.search_time > 0 && self.search_time + 15 > time &&
		!(self.flags & FL_PARTIALGROUND) && (self.monster_last_seen_z - self.origin_z >= 32 ||
		self.wallspot_z - self.origin_z >= 60) && cvar("pr_spidercrossing") && cvar("pr_monstermovement") && !spider_prey())
	{
		if (self.enemy.health <= 0 || !(self.enemy.flags2 & FL_ALIVE) ||
			hidden_player(self.enemy) || (self.enemy.artifact_active & ARTFLAG_STONED))
			return FALSE;
		// [2026-12-18] Komi - An older save can have a newer completed trail than the spider's own climbing memory.
		if (self.wallspot == self.lastwaypointspot && self.wallspot != '0 0 0')
			face = self.wallspot - '0 0 28';
		else if (SpiderRecall())
			face = self.monster_last_seen;
		else
			return FALSE;
		if (face_z - self.origin_z >= 32 && SpiderClimbRange(vhlen(face - self.origin)))
		{
			self.path_last = world;
			return SpiderSurfacePlan(FALSE, face, TRUE, TRUE) > 0;
		}
		return FALSE;
	}
	if (self.origin_z - self.enemy.origin_z > 18)
	{
		delta = self.enemy.origin - self.origin;
		if (delta_z <= -32 && vhlen(delta) <= 384 && self.monster_check <= time)
		{
			self.monster_check = time + 0.3;
			if (SpiderTrySurface(7))
				return TRUE;
			if (SpiderNavigation() && self.think == SpiderRun && self.path_last == self.enemy &&
				!(self.flags & FL_PARTIALGROUND) && self.waterlevel <= 0 && spider_prey())
				return SpiderNavigateGround(TRUE);
		}
		delta_z = 0;
		return SpiderStepDown(delta);
	}
	if (self.enemy.origin_z - self.origin_z < 32)
	{
		route = vhlen(self.enemy.origin - self.origin);
		if (route >= 140 && route <= 480 && self.monster_check <= time)
		{
			// [2026-12-18] Komi - Share the ceiling retry delay so a blocked gap never causes a new search on every walk frame.
			gap = cvar("pr_spidergap");
			if (!gap && route > 320)
				return FALSE;
			self.monster_check = time + 0.6;
			if (gap)
			{
				if (cvar("pr_spiderfoothold"))
					return SpiderTrySurface(13);
				return SpiderTrySurface(11);
			}
			return SpiderTrySurface(9);
		}
		return FALSE;
	}
	retry = self.monster_stage == -3 && time < self.monster_duration + 0.5;
	self.monster_stage = 0;
	self.monster_duration = time + 0.2;
	delta = self.enemy.origin - self.origin;
	delta_z = 0;
	if (!SpiderClimbRange(vlen(delta)) || !spider_prey())
		return FALSE;
	if (cvar("pr_spiderpath"))
	{
		route = SpiderSurfacePlan(retry, self.enemy.origin, FALSE, FALSE);
		if (route)
			return route > 0;
		if (cvar("pr_spidersteer"))
		{
			if (self.jump_flag <= time && self.monster_check <= time)
			{
				self.monster_check = time + 0.5;
				if (SpiderTrySurface(17))
					return TRUE;
			}
			if (SpiderNavigation() && self.think == SpiderRun && self.path_last == self.enemy &&
				!(self.flags & FL_PARTIALGROUND) && self.waterlevel <= 0)
				return SpiderNavigateGround(TRUE);
			return FALSE;
		}
	}
	traceline(self.origin + '0 0 20', self.origin + delta + '0 0 20', TRUE, self);
	if (trace_fraction == 1 || trace_startsolid || trace_ent != world || trace_plane_normal_z != 0)
		return FALSE;
	normal = trace_plane_normal;
	face = trace_endpos;
	face_z = self.origin_z;
	side_x = 0 - normal_y;
	side_y = normal_x;
	side_z = 0;
	// [2026-12-17] Komi - If the player is standing at the lip, try either side rather than climbing into their hull.
	if (delta * side > 0)
		side = side * -1;
	route = SpiderWallRoute(face, normal, side);
	if (route == 0)
		route = SpiderWallRoute(face + side * 42, normal, side);
	if (route == 0)
		route = SpiderWallRoute(face - side * 42, normal, side);
	return route > 0;
}


// [2026-12-17] Komi - Turn a little on every walk pose so the legs keep moving as the spider changes surfaces.
float spider_turn (float current, float wantedAngle)
{
float change;
	if (wantedAngle > 180)
		wantedAngle -= 360;
	change = wantedAngle - current;
	if (change > 180)
		change -= 360;
	if (change < -180)
		change += 360;
	if (change > 12)
		change = 12;
	if (change < -12)
		change = -12;
	current += change;
	if (current > 180)
		current -= 360;
	if (current < -180)
		current += 360;
	return current;
}

void spider_crawl (void)
{
vector delta, along, next, start, end, side, wallangle;
float distance;
	if (!cvar("jsp_spiderclimbing") || !spider_prey() || vlen(self.velocity) > 1)
	{
		spider_release(FALSE);
		return;
	}

	delta = self.enemy.origin - self.origin;
	along = delta - self.movedir * (delta * self.movedir);
	distance = vlen(along);
	if (distance < 32 || time >= 0 - self.spiderGoPause || delta * self.movedir < 8)
	{
		spider_release(TRUE);
		return;
	}

	// [2026-12-17] Komi - Turn in the surface plane so the feet stay planted even while running straight down a wall.
	if (self.movedir_z < -0.99)
	{
		if (self.angles_z != 180)
		{
			self.angles = '0 0 180';
			self.angles_y = vectoyaw(along);
			if (self.angles_y > 180)
				self.angles_y -= 360;
		}
		self.angles_y = spider_turn(self.angles_y, vectoyaw(along));
		makevectors(self.angles);
		along = v_forward;
	}
	else
	{
		side_x = 0 - self.movedir_y;
		side_y = self.movedir_x;
		side_z = 0;
		wallangle_x = along * side;
		wallangle_y = along_z;
		wallangle_z = 0;
		if (self.angles_z != -90)
			self.angles_x = -90;
		self.angles_x = spider_turn(self.angles_x, vectoyaw(wallangle));
		self.angles_y = vectoyaw(side);
		self.angles_z = -90;
		wallangle = '0 0 0';
		wallangle_y = self.angles_x;
		makevectors(wallangle);
		along = side * v_forward_x + '0 0 1' * v_forward_y;
	}

	// [2026-12-17] Komi - Sweep the takeoff space too, so the spider always has a place to fall if its next foothold is missing.
	next = self.origin + normalize(along) * (2 + self.speed * 0.25);
	start = spider_launch_origin(self.origin, self.movedir);
	end = spider_launch_origin(next, self.movedir);
	tracearea(start, end, '-16 -16 0', '16 16 28', FALSE, self);
	if (trace_fraction < 1 || trace_startsolid || trace_allsolid)
	{
		spider_release(TRUE);
		return;
	}
	traceline(next + self.movedir * 3, next - self.movedir * 3, TRUE, self);
	if (trace_startsolid || trace_fraction == 1 || trace_ent != world || trace_plane_normal * self.movedir < 0.999)
	{
		spider_release(TRUE);
		return;
	}
	setorigin(self, trace_endpos + self.movedir);

	if (self.frame == $swalk1 || self.frame == $swalk9)
		spider_noise();
	thinktime self : SPIDER_FRAME_TIME;
	// [2026-12-17] Komi - Relink at the tested position so crossing a trigger can still hurt or teleport the spider.
	walkmove(0, 0, FALSE);
}

void spider_onwall_awakened ()
{
	self.use=monster_use;
	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	self.goalentity=self.enemy;
	setorigin(self,self.origin+self.movedir*22);
	makevectors(self.enemy.angles);
	self.view_ofs='0 0 22';
	self.velocity=normalize(self.enemy.origin+v_forward*24-self.origin)*200;
	self.flags(-)FL_FLY;
	self.movetype=MOVETYPE_TOSS;
	self.last_attack=time;
	self.think=SpiderJumpOffWall;
	thinktime self : random(0.5);
}

void spider_onwall_use ()
{
	self.enemy = activator;
	if (self.enemy.classname == "player")
	{	// let other monsters see this monster for a while
		sight_entity = self;
		sight_entity_time = time;
	}
	self.show_hostile = time + 1;		// wake up other monsters
	spider_onwall_awakened();
}

void spider_onwall_wait () [++ $swait1..$swait25]
{
	thinktime self : 0.1;
	if(random()<0.5)
		if(LocateTarget())
			if (!spider_grip())
				spider_onwall_awakened();
}
	
void spider_onwall_wait_init ()
{
	if(self.angles_y==-2)
		self.angles='90 0 0';	//face down
	self.flags(+)FL_FLY;		//No gravity
	walkmonster_start();
	makevectors(self.angles);
	setorigin(self,self.origin-v_forward*22);
	self.view_ofs=v_forward*36;
	self.movedir=v_forward;
	traceline(self.origin,self.origin-v_forward*100,TRUE,self);
	pitch_roll_for_slope(trace_plane_normal,self);
	self.use=spider_onwall_use;
	if(self.targetname=="")
	{
		self.think=spider_onwall_wait;
		thinktime self : 0;
	}
	else
		self.nextthink=-1;
}

void SpiderInit(float type)
{
	if(deathmatch)
	{
		remove(self);
		return;
	}

	if (!self.flags2 & FL_SUMMONED&&!self.flags2&FL2_RESPAWN)
		precache_spider();

	setmodel(self, "models/spider.mdl");

	self.solid = SOLID_SLIDEBOX;
	self.movetype = MOVETYPE_STEP;

	self.yaw_speed = 10;

	if(type > SPIDER_RED_SMALL)
	{ // Yellow spiders use skin 1
		self.skin = 1;
	}

	if(type&1)
	{ // Small spiders
		self.scale = random(0.7,0.9);
		self.mass = 1;
		self.speed=5;
		setsize(self, '-12 -12 0', '12 12 16');//was 16 - 28 to stop them from stepping over each other?
	}
	else
	{ // Large spiders
		self.scale = random(1.1,1.4);
		self.mass = 3;
		self.speed=10;
		setsize(self, '-16 -16 0', '16 16 26');//was 26 - 28 to stop them from stepping over each other?
	}
	self.hull=HULL_CROUCH;

	self.drawflags = SCALE_ORIGIN_BOTTOM;
	self.spawnflags (+) JUMP;

	self.spiderType = type;
	self.spiderGoPause = 35;
	self.mintel = 10;
	self.netname = "spider";

	if(!self.health)
		self.health = SpiderHealth[type];
	if(!self.max_health)
		self.max_health=self.health;
	self.experience_value = SpiderExp[type];

	self.attack_state = AS_STRAIGHT;
	self.thingtype = THINGTYPE_FLESH;
	self.th_stand = SpiderStand;
	self.th_walk = SpiderWalk;
	self.th_run = SpiderRun;
	self.th_die = SpiderDie;
	self.th_melee = SpiderMeleeBegin;
	self.th_missile = SpiderJumpBegin;
	self.th_pain = SpiderPain;

	self.flags = self.flags|FL_MONSTER;

	self.init_exp_val = self.experience_value;
	if(self.spawnflags&ONWALL)
		spider_onwall_wait_init();
	else
		walkmonster_start();
}


void SpiderDie(void) [++ $sdeath1..$sdeath20]
{
	if(self.frame == $sdeath1)
	{
		if (self.spiderGoPause < 0)
		{
			// [2026-12-17] Komi - Carry the corpse clear before losing the monster hull offset at the end of the animation.
			self.velocity = normalize(self.mins + self.maxs) * 60;
			spider_detach();
			self.angles_x = self.angles_z = 0;
		}
		sound(self, CHAN_VOICE, "spider/death.wav", 1, ATTN_NORM);
		self.flags(-)FL_FLY;
		if(!self.flags&FL_ONGROUND)
			self.movetype=MOVETYPE_BOUNCE;
	}

	if(self.frame == $sdeath20)
	{
		self.think=SpiderGone;
	}
	if(self.health<-20)
		chunk_death();
}

void SpiderGone(void)
{
	MakeSolidCorpse();
}

void SpiderPain(entity attacker, float total_damage)
{
	if (SpiderHolding(self) || self.think == SpiderLatchRecover)
		return;
	// [2026-12-21] Komi - Drowning still costs health, but each gasp must not knock a spider off its escape wall.
	if (self.monster_stage == -12 && attacker == world && pointcontents(self.origin + self.view_ofs) == CONTENT_WATER &&
		(self.think == SpiderSurfaceRun || self.think == SpiderSurfaceApproach))
		return;
	if (self.think == SpiderLatchFlight || self.think == SpiderLatchWindup || self.think == SpiderSurfaceAim)
	{
		SpiderRepelled(self);
		return;
	}
	if(random(self.health)>total_damage&&!(self.flags&FL_FLY))
		return;

	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	if (self.spiderGoPause < 0)
		spider_release(FALSE);
	else if(self.flags&FL_FLY)		//on wall
	{
		spider_onwall_awakened();
	}
	else if(self.frame < $sattak8 || self.frame > $sbite10)
	{
		SpiderPainLow();
	}
	else
	{
		SpiderPainHigh();
	}
}

void SpiderPainLow(void) [++ $sdpain1..$sdpain10]
{
	if(cycle_wrapped)
	{
		self.enemy = world;
		SpiderRun();
	}
	thinktime self : SPIDER_FRAME_TIME;
}

void SpiderPainHigh(void) [++ $supain1..$supain8]
{
	if(cycle_wrapped)
	{
		self.enemy = world;
		SpiderRun();
	}
	thinktime self : SPIDER_FRAME_TIME;
}

void SpiderMeleeBegin(void) [++ $sattak1..$sattak12]
{
	if (SpiderHolding(self))
	{
		if (!SpiderLatchAnchor())
			return;
	}
	else
		ai_charge(self.speed/2);
	if(self.frame == $sattak1)
		self.last_attack=time;
	else if(self.frame == $sattak12)
	{
		self.think = SpiderMelee;
	}
	thinktime self : SPIDER_FRAME_TIME;
}

/*
void SpiderMeleeSettle (void) [++ $sjump12..$sjump16]
{
	ai_charge(self.speed/2);
	if(self.frame==$sjump16)
		self.think=self.th_run;
	thinktime self : SPIDER_FRAME_TIME;
}
*/

void SpiderJumpTouch ()
{
	if (SpiderHeadContact())
		return;
	if(other.takedamage&&other.model!="models/spider.mdl")
	{
		T_Damage(other,self,self,10);
		self.touch=obj_push;
	}
}

void SpiderRememberJump ()
{
	// [2026-12-18] Komi - Only a visible takeoff after a climb can supply a landing retry in the first three seconds of the seven-second jump cooldown.
	if (self.path_last == self.enemy && self.goalentity == self.enemy && cvar("jsp_spiderclimbing") &&
		cvar("pr_monstermovement") && cvar("pr_spidercrossing") && spider_prey())
	{
		self.monster_stage = -8;
		self.monster_last_seen = self.enemy.origin;
	}
}

// [2026-12-22] Komi - A single arc estimate can clear a lip that the spider hits when gravity is applied before each move.
float SpiderJumpClear (vector start, vector launch)
{
	vector stepEnd;
	float dt, fall, elapsed;

	dt = frametime;
	if (dt < 0.011)
		dt = 0.011;  // Bound the first tenth of a second to at most ten sweeps.
	fall = cvar("sv_gravity") * dt;
	if (self.gravity)
		fall *= self.gravity;
	elapsed = 0;
	while (elapsed < 0.1)
	{
		launch_z -= fall;
		stepEnd = start + launch * dt;
		tracearea(start, stepEnd, self.mins, self.maxs, TRUE, self);
		if (trace_startsolid || trace_fraction < 1)
			return FALSE;
		start = stepEnd;
		elapsed += dt;
	}
	return TRUE;
}

// [2026-12-22] Komi - A partly supported spider can walk off an edge even when walkmove succeeds.
float SpiderWindupStep (vector stepEnd, float yaw, float stride)
{
	tracearea(self.origin, stepEnd, self.mins, self.maxs, FALSE, self);
	if (trace_startsolid || trace_fraction < 1)
		return FALSE;
	tracearea(stepEnd, stepEnd - '0 0 2', self.mins, self.maxs, TRUE, self);
	if (trace_startsolid || trace_fraction == 1 || trace_plane_normal_z < 0.7)
		return FALSE;
	return walkmove(yaw, stride, FALSE);
}

void SpiderJumpBegin(void) [++ $sjump1..$sjump11]
{
	vector launch, stepEnd;
	float stride;

	if (self.frame == $sjump1)
	{
		if (!CheckJump(FALSE) || self.level < 20)
		{
			self.think = SpiderRun;
			self.nextthink = time;
			return;
		}
		self.last_attack = time;
	}
	if (self.frame <= $sjump5)
	{
		if (self.frame < $sjump5)
			self.angles_y = self.ideal_yaw = vectoyaw(self.enemy.origin - self.origin);
		makevectors(self.angles);
		launch = v_forward * self.level * 12 * self.scale;
		launch_z = self.level * 10 * self.scale;

		// [2026-12-22] Komi - Keep room to rise during the four strides before takeoff (bobberb, Hexenwail #1482).
		if (self.frame < $sjump5 && (self.flags & FL_ONGROUND))
		{
			// [2026-12-22] Komi - On slopes walkmove uses yaw alone, even when the spider tilts to face uphill.
			makevectors('0 1 0' * self.angles_y);
			stride = self.speed / 2;
			stepEnd = self.origin + v_forward * stride;
			if (SpiderJumpClear(stepEnd, launch))
				if (SpiderWindupStep(stepEnd, self.angles_y, stride))
					return;
			if (SpiderJumpClear(self.origin, launch))
				return;
			makevectors('0 1 0' * (self.angles_y + 180));
			stride = self.maxs_x / 2;
			stepEnd = self.origin + v_forward * stride;
			if (SpiderWindupStep(stepEnd, self.angles_y + 180, stride))
				return;
		}
		else if (self.frame == $sjump5 && (self.flags & FL_ONGROUND))
		{
			if (SpiderJumpClear(self.origin, launch))
			{
				self.last_attack = time;
				self.touch = SpiderJumpTouch;
				SpiderRememberJump();
				self.jump_flag = time + 7;
				self.velocity = launch;
				self.flags(-)FL_ONGROUND;
				return;
			}
		}
		self.think = SpiderRun;
		self.nextthink = time;
	}
	else if(self.frame == $sjump11)
	{
		self.touch=obj_push;
		self.frame=$sattak7;
		self.think = SpiderMeleeBegin;
	}
}

void SpiderJumpOffWall(void) [++ $sjump1..$sjump11]
{
	if(self.angles_x!=0)
	{
		if(self.angles_x<=10&&self.angles_x>=-10)
			self.angles_x=0;
		else
			self.angles_x/=1.5;
	}
	if(self.angles_z!=0)
	{
		if(self.angles_z<=10&&self.angles_z>=-10)
			self.angles_z=0;
		else
			self.angles_z/=1.5;
	}
	// [2026-12-17] Komi - During a climbing spider's fall, stop tracking a player who hides, dies or leaves the server.
	if (self.spiderActiveCount < 0 && !spider_prey())
	{
		if (!SpiderRecall())
			self.goalentity = self.enemy = world;
	}
	else
		ai_face();

	if(self.flags&FL_ONGROUND)
		if(self.movetype!=MOVETYPE_STEP)
		{
			self.movetype=MOVETYPE_STEP;
			sound(self,CHAN_BODY,"player/land.wav",1,ATTN_NORM);
		}

	if(self.frame==$sjump11)
		if(self.flags&FL_ONGROUND)
		{
			self.movetype=MOVETYPE_STEP;
			self.angles_x=0;
			self.angles_z=0;
			if (self.spiderActiveCount < 0)
			{
				self.spiderActiveCount = 0;
				if (self.enemy == world)
				{
					ai_lost_enemy();
					return;
				}
				if (SpiderRecall())
				{
					if (!spider_prey())
					{
						self.think = SpiderRun;
						self.monster_duration = 0;
						return;
					}
				}
			}
			self.frame=$sattak7;
			self.think = SpiderMeleeBegin;
		}
		else
			self.frame-=1;
}

// [2026-12-18] Komi - A spider without a grip gets one normal bite before springing off the player's head.
float SpiderLeaveHead ()
{
vector away;
	if (!(self.flags & FL_ONGROUND) || self.enemy.classname != "player" || self.owner != world ||
		fabs(self.origin_z - self.enemy.origin_z - self.enemy.maxs_z) > 1)
		return FALSE;
	if (!cvar("jsp_spiderclimbing") && !cvar("jsp_spiderlatch"))
		return FALSE;
	tracearea(self.origin, self.origin - '0 0 2', self.mins, self.maxs, FALSE, self);
	if (trace_ent != self.enemy || trace_fraction == 1 || trace_plane_normal_z < 0.7)
		return FALSE;
	away = self.origin - self.enemy.origin;
	away_z = 0;
	if (vlen(away) < 1)
	{
		makevectors(self.angles);
		away = v_forward;
	}
	self.owner = self.enemy;
	self.monster_duration = time + 0.35;
	self.jump_flag = time + 4;
	self.velocity = normalize(away) * 170;
	self.velocity_z = 90;
	self.flags(-)FL_ONGROUND;
	self.groundentity = world;
	self.movetype = MOVETYPE_TOSS;
	self.touch = obj_push;
	self.think = SpiderLatchRecover;
	thinktime self : 0.05;
	return TRUE;
}

void SpiderMelee(void) [++ $sbite1..$sbite10]
{
float holding;
	holding = SpiderHolding(self);
	if (holding)
		if (!SpiderLatchAnchor())
			return;
	self.last_attack=time;
	if(self.frame == $sbite7)
	{
		// [2026-12-17] Komi - The owner exemption hides the attached player from melee traces, and a lethal hit can end the grip immediately.
		if (holding)
		{
			T_Damage(self.owner, self, self, SpiderBiteDamage());
			if (!SpiderHolding(self))
				return;
		}
		else
		{
			ai_melee();
			if (SpiderLeaveHead())
				return;
		}
	}
	if(self.frame == $sbite6)
	{
		sound(self, CHAN_VOICE, "spider/bite.wav", 1, ATTN_NORM);
	}
	if (!holding)
	{
		if(self.frame > $sbite5 && self.frame < $sbite9)
			ai_charge(self.speed/1.5);
		else
			ai_charge(self.speed/2.5);
	}
	if(self.frame == $sbite10)
	{
		if(holding || range(self.enemy)==RANGE_MELEE)
		{
			if(random()<0.7-skill/10)	//Based on skill level, try attacking again
				self.think = SpiderMeleeEnd;
		}
		else
			self.think = SpiderMeleeEnd;
	}
	thinktime self : SPIDER_FRAME_TIME;
}

void SpiderMeleeEnd(void) [-- $sattak12..$sattak1]
{
	if (SpiderHolding(self))
	{
		if (!SpiderLatchAnchor())
			return;
		if (self.frame == $sattak1)
			self.think = SpiderLatchHold;
	}
	else if(self.frame == $sattak1)
		self.think = SpiderRun;
	thinktime self : SPIDER_FRAME_TIME;
}

void SpiderPauseInit(void)
{
	self.th_save = self.think;

	// Frames to remain paused
	self.spiderPauseLength = 7+random()*8;

	// Generate a new active/pause threshold
	self.spiderGoPause = 16+random()*16;

	self.spiderPauseCount = self.spiderActiveCount = 0;
	SpiderPause();
}

// [2026-12-21] Komi - Let a grounded spider seek air on its own when a swimmer leaves biting range or breaks sight.
float SpiderSeekAir ()
{
vector rise;
float distance;
	if (self.watertype != CONTENT_WATER || !(self.flags & FL_ONGROUND) ||
		self.flags & (FL_PARTIALGROUND | FL_FLY) || self.movetype != MOVETYPE_STEP || self.controller != world ||
		self.teleport_time > time || self.monster_check > time || self.speed <= 0 || self.groundentity != world ||
		self.velocity_z > 1 || !cvar("jsp_spiderclimbing") || !cvar("pr_spiderwater") || pointcontents(self.origin) != CONTENT_WATER)
		return FALSE;
	if (self.enemy.classname == "player" && vlen(self.enemy.origin - self.origin) < 80 && spider_prey())
		return FALSE;
	rise = spider_path(22, self.speed, self.origin, '0 0 0', '0 0 0');
	if (rise == '0 0 0')
	{
		if (trace_plane_dist >= 0)
			self.monster_check = time + 0.5;
		return FALSE;
	}
	self.pos2 = trace_endpos;
	self.movedir = trace_plane_normal;
	self.pos1 = '0 0 1';
	self.finaldest = self.pos2 + rise;
	self.monster_stage = -12;
	self.spiderActiveCount = 0;
	// [2026-12-21] Komi - A missed pounce leaves horizontal velocity on the pool floor, so only a new push should cancel the approach.
	self.velocity = '0 0 0';
	distance = vlen(self.pos2 - self.origin);
	self.monster_duration = time + 0.5 + distance * 0.05 / self.speed;
	self.think = SpiderSurfaceApproach;
	thinktime self : SPIDER_FRAME_TIME;
	return TRUE;
}

void SpiderPause(void) [++ $swait1..$swait26]
{
	if (self.waterlevel > 0 && SpiderSeekAir())
		return;
	// [2026-12-18] Komi - Give a visible elevated target one early route check during a pause, leaving ordinary pauses intact.
	if (self.th_save == SpiderRun && self.spiderPauseCount == 2 && self.enemy.classname == "player" &&
		SpiderNavigation() && !spider_prey())
	{
		self.think = SpiderRun;
		thinktime self : SPIDER_FRAME_TIME;
		return;
	}
	if (self.th_save == SpiderRun && self.spiderPauseCount == 2 &&
		((self.enemy == self.goalentity && self.enemy.origin_z - self.origin_z >= 32) ||
		 (PursuitWaypoint() && self.goalentity.origin_z - self.origin_z >= 60)))
		if (SpiderTryClimb())
			return;
	if((self.spiderPauseCount += 1) > self.spiderPauseLength)
	{
		self.think = self.th_save;
		if not(self.think)
		{
			self.think = SpiderStand;
		}
	}
}

// [2026-12-18] Komi - Finish a validated ground detour without random strafing or a premature lunge across the ramp edge.
float SpiderWalkingRoute ()
{
	if (!cvar("pr_pursuitroutes"))
		return FALSE;
	if (self.enemy.classname != "player" || !(self.flags & FL_ONGROUND) ||
		(self.goalentity != self.enemy && !PursuitWaypoint()))
		return FALSE;
	return spider_path(6, self.speed, self.origin, '0 0 0', '0 0 0') != '0 0 0';
}

void SpiderRun(void) [++ $swalk1..$swalk16]
{
float following;
	if (self.waterlevel > 0 && SpiderSeekAir())
		return;
	if (self.spiderGoPause < 0)
	{
		spider_crawl();
		return;
	}
	// [2026-12-18] Komi - A hit can interrupt landing recovery and leave a grounded runner in toss physics, unable to start a climb.
	if (self.movetype == MOVETYPE_TOSS && (self.flags & FL_ONGROUND) && !(self.flags & FL_FLY) &&
		self.owner == world && self.controller == world && self.touch == obj_push && vlen(self.velocity) <= 1 &&
		self.health > 0 && cvar("jsp_spiderclimbing"))
	{
		self.movetype = MOVETYPE_STEP;
		self.angles_x = self.angles_z = 0;
	}
	if (SpiderPursuit())
		return;
	following = SpiderWalkingRoute();
	if (!following)
	{
		if (SpiderTryLatch())
			return;
		if (SpiderTryClimb())
			return;
		// [2026-12-18] Komi - Give the spider time to reach a climbable part of the wall before resuming random pauses and strafing.
		if (self.goalentity.think == SpiderTrailEnd)
			if (PursuitWaypoint())
				following = cvar("jsp_spiderclimbing");
	}
	if (following)
	{
		if (self.attack_state == AS_SLIDING)
			self.attack_state = AS_STRAIGHT;
	}
	else
	{
		if((self.spiderActiveCount += 1) > self.spiderGoPause && random()>skill/5)
		{ // Pause for a bit
			SpiderPauseInit();
			return;
		}

		if(self.attack_state==AS_STRAIGHT)
		{
			if(random()<0.1)
				self.attack_state=AS_SLIDING;
		}
		else if(self.attack_state==AS_SLIDING)
			if(random()<0.3)
				self.attack_state=AS_STRAIGHT;
	}

	if(self.spiderType&1)
	{ // Small spiders
		ai_run(self.speed/self.attack_state);//slower strafing
	}
	else
	{ // Large spiders
		ai_run(self.speed/self.attack_state);
	}
	if(random()<0.2)
	{
		spider_noise();
		pitch_roll_for_slope('0 0 0',self);
	}

//	if ((self.flags2 & FL_SUMMONED)  && (self.lifetime < time))  // Summoned spiders only live a little while
//		SpiderDie();
	thinktime self : SPIDER_FRAME_TIME;
}

void SpiderStand(void) [++ $swait1..$swait25]
{
	if (self.waterlevel > 0 && SpiderSeekAir())
		return;
	// [2026-12-18] Komi - Look back toward the last sighting after a fall before idling with the ledge behind us.
	if (self.enemy == world && self.goalentity == world && self.path_last.classname == "player" &&
		self.spiderGoPause == 35 && self.yaw_speed > 0 && self.monster_last_seen != '0 0 0' && self.search_time > 0 &&
		self.controller == world && cvar("jsp_spiderclimbing") && cvar("pr_monstermovement"))
	{
		self.ideal_yaw = vectoyaw(self.monster_last_seen - self.origin);
		ChangeYaw();
		if (fabs(self.angles_y - self.ideal_yaw) < 1)
			self.path_last = world;
	}
	if(random()<0.5)
		ai_stand();
}

void SpiderWalk(void) [++ $swalk1..$swalk16]
{
	if (self.waterlevel > 0 && SpiderSeekAir())
		return;
	ai_walk(self.speed/2);
	if(random()<0.1)
	{
		spider_noise();
		pitch_roll_for_slope('0 0 0',self);
	}
}
