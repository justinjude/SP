class DamTypeBroomSwipe extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k took a broom to %o's head."
	MaleSuicide="%o swept himself to oblivion."
	FemaleSuicide="%o swept herself to oblivion."

    WeaponClass=class'broom'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

