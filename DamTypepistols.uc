class DamTypepistols extends WeaponDamageType
	abstract;

defaultproperties
{
	bRagdollBullet=true
    DeathString="%o was shot by %k."
	MaleSuicide="%o takes a pistol to his own head."
	FemaleSuicide="%o takes a pistol to her own head."
	FlashFog=(X=600.00000,Y=0.000000,Z=0.00000)

    WeaponClass=class'pistols'
	KDamageImpulse=2000
    VehicleDamageScaling=0.7
    bBulletHit=True
}

