float movedist;

// Set when a rule exits.
float gameover;

// NULL string, nothing should be held here.
string string_null;

// Function launch_spike() sets this after spawning it.
entity newmis;

// The entity that activated a trigger or brush.
entity activator;

// Set by T_Damage().
entity damage_attacker;

float framecount;

float skill;

float wp_deselect;  // A flag showing a weapon is being deselected ignore impulse 10
