class DamTypeCutlassSlice extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%o was chopped up by %k's cutlass."
	MaleSuicide="%o runs himself through."
	FemaleSuicide="%o runs herself through."

    WeaponClass=class'Cutlass'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

