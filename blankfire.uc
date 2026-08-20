class blankFire extends InstantFire;

defaultproperties
{
    TraceRange=0
	Momentum=+0.0
    AmmoClass=class'blankAmmo'
    AmmoPerFire=0
    //DamageType=class'DamTypeBeam'
    DamageMin=0
    DamageMax=0

    FlashEmitterClass=class'XEffects.ShockBeamMuzFlash'

    //FireSound=Sound'WeaponSounds.ShockRifle.ShockRifleFire'
    FireForce="ShockRifleFire"  // jdf

    bReflective=true

    FireRate=0.7
    bModeExclusive=true

    //BeamEffectClass=class'BeamEffect'

    BotRefireRate=0.7
    AimError=700

    ShakeOffsetMag=(X=-8.0,Y=0.00,Z=0.00)
    ShakeOffsetRate=(X=-600.0,Y=0.0,Z=0.0)
    ShakeOffsetTime=3.2
    ShakeRotMag=(X=0.0,Y=0.0,Z=0.0)
    ShakeRotRate=(X=0.0,Y=0.0,Z=0.0)
    ShakeRotTime=2
}
