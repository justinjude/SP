class DamTypeBottleSlash extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%o was cut up by %k."
	MaleSuicide="%o fails at recycling."
	FemaleSuicide="%o fails at recycling."

    WeaponClass=class'Bottle'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

