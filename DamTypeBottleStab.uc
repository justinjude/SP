class DamTypeBottleStab extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%o finds out that borken glass hurts."
	MaleSuicide="%o knows broken glass is sharp."
	FemaleSuicide="%o knows broken glass is sharp."

    WeaponClass=class'Bottle'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

