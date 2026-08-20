class DamTypeCutlassChop extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k hacks up %o."
	MaleSuicide="%o falls on his own sword."
	FemaleSuicide="%o falls on her own sword."

    WeaponClass=class'Cutlass'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

