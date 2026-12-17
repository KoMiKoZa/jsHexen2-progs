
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

// [2026-12-17] Komi - [JSH2 REDESIGN] Let a waiting spider close in along its perch before it jumps.
string jsp_spiderclimbing (void)
{
	return "Spider Climbing|Ambush spiders can crawl along a flat wall or ceiling toward you before they pounce. Triggered ambushes and ground spiders keep their usual attacks.|off";
}

// [2026-12-17] Komi - The model's feet rest on the surface, but the crouch hull needs a clear 32 by 32 by 28 space to launch.
vector spider_launch_origin (vector feet, vector normal)
{
float gap;
	if (normal_z < -0.99)
		return feet - '0 0 28';
	gap = fabs(normal_x);
	gap += fabs(normal_y);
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

// [2026-12-17] Komi - Once the player disappears, drop away from the surface without steering toward their hidden position.
void spider_release (float pounce)
{
vector delta;
float flight;
	if (!pounce && !spider_prey())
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

// [2026-12-17] Komi - Some ambushes start partly inside the wall. Find the actual face from Raven's outward sight point first.
float spider_grip (void)
{
vector eye, normal, feet, start, extent, center;
	if (!cvar("jsp_spiderclimbing") || !spider_prey())
		return FALSE;
	eye = self.origin + self.view_ofs;
	traceline(eye, self.origin - self.movedir * 12, TRUE, self);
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

	self.movedir = normal;
	self.use = monster_use;
	self.goalentity = self.enemy;
	self.velocity = '0 0 0';
	self.view_ofs = normal * 12;
	extent = '16 16 16';
	if (self.spiderType & 1)
		extent = '12 12 12';
	center = normal * extent_x;
	if (normal_z == 0 && extent_z > 14)
		extent_z = 14;
	setsize(self, center - extent, center + extent);
	setorigin(self, feet);
	// [2026-12-17] Komi - The ground pause threshold is always positive. Its negative value stores the crawl deadline across saves.
	self.spiderGoPause = 0 - (time + 1.6);
	self.think = SpiderRun;
	thinktime self : 0.05;
	sound(self, CHAN_VOICE, "spider/pain.wav", 1, ATTN_NORM);
	return TRUE;
}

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
	if (change > 24)
		change = 24;
	if (change < -24)
		change = -24;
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
	next = self.origin + normalize(along) * (4 + self.speed * 0.5);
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
	thinktime self : 0.05;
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
	total_monsters += 1;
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
	if(other.takedamage&&other.model!="models/spider.mdl")
	{
		T_Damage(other,self,self,10);
		self.touch=obj_push;
	}
}

void SpiderJumpBegin(void) [++ $sjump1..$sjump11]
{
	if(self.frame==$sjump1)
	{
		if(!CheckJump(FALSE)||self.level<20)
		{
			self.think=SpiderRun;
			self.nextthink=time;
			return;
		}
		else
			self.last_attack=time;
	}
	if(self.frame<$sjump5)
	{
		self.angles_y=self.ideal_yaw = vectoyaw(self.enemy.origin - self.origin);
		ai_charge(self.speed/2);
	}
	else if(self.frame==$sjump5)
	{
//FIXME: If land on someone, jump off!
		self.last_attack=time;
		self.touch=SpiderJumpTouch;
		self.last_attack=time;
		makevectors(self.angles);
	    self.jump_flag=time + 7;        //Only try to jump once every 7 seconds
	    self.velocity=v_forward*self.level*12*self.scale;
	    self.velocity_z = self.level*10*self.scale;
		self.flags(-)FL_ONGROUND;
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
		self.goalentity = self.enemy = world;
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
			}
			self.frame=$sattak7;
			self.think = SpiderMeleeBegin;
		}
		else
			self.frame-=1;
}

void SpiderMelee(void) [++ $sbite1..$sbite10]
{
	self.last_attack=time;
	if(self.frame == $sbite7)
	{//FIXME: adjust dmg for scale
		ai_melee();
	}
	if(self.frame == $sbite6)
	{
		sound(self, CHAN_VOICE, "spider/bite.wav", 1, ATTN_NORM);
	}
	if(self.frame > $sbite5 && self.frame < $sbite9)
	{
		ai_charge(self.speed/1.5);
	}
	else
	{
		ai_charge(self.speed/2.5);
	}
	if(self.frame == $sbite10)
	{
		if(range(self.enemy)==RANGE_MELEE)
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
	if(self.frame == $sattak1)
	{
		//self.think = SpiderPause;
		self.think = SpiderRun;
	}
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

void SpiderPause(void) [++ $swait1..$swait26]
{
	if((self.spiderPauseCount += 1) > self.spiderPauseLength)
	{
		self.think = self.th_save;
		if not(self.think)
		{
			self.think = SpiderStand;
		}
	}
}

void SpiderRun(void) [++ $swalk1..$swalk16]
{
	if (self.spiderGoPause < 0)
	{
		spider_crawl();
		return;
	}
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
	if(random()<0.5)
		ai_stand();
}

void SpiderWalk(void) [++ $swalk1..$swalk16]
{
	ai_walk(self.speed/2);
	if(random()<0.1)
	{
		spider_noise();
		pitch_roll_for_slope('0 0 0',self);
	}
}
