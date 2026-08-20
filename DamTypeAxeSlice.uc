class DamTypeAxeSlice extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%o was decapitated by %k's axe."
	MaleSuicide="%o sharpens his axe with his own face."
	FemaleSuicide="%o sharpens her axe with her own face."

    WeaponClass=class'Axe'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

