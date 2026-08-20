class DamTypeBroomSlap extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k's broom defeats %o."
	MaleSuicide="%o can't clean."
	FemaleSuicide="%o can't clean."

    WeaponClass=class'broom'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

