class DamTypeAxeChop extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%o was cleaved in two by %k's axe."
	MaleSuicide="%o falls on his own axe."
	FemaleSuicide="%o falls on her own axe."

    WeaponClass=class'Axe'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

