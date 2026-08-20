class DamTypetoothbrushSwipe extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k waves a toothbrush at %o."
	MaleSuicide="%o tries to brush his teeth... and fails."
	FemaleSuicide="%o tries to brush her teeth... and fails."

    WeaponClass=class'toothbrush'
    bDetonatesGoop=true

	bKUseOwnDeathVel=true
	KDeathVel=450
	KDeathUpKick=300

    VehicleMomentumScaling=+0.3
}

