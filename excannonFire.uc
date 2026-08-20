class excannonFire extends ProjectileFire;

function InitEffects()
{
    Super.InitEffects();
    if ( FlashEmitter != None )
	Weapon.AttachToBone(FlashEmitter, 'tip');
}

defaultproperties
{
    AmmoClass=class'excannonAmmo'
    AmmoPerFire=0

    FireAnim=Fire
    FireAnimRate=0.95
    FireEndAnim=None

    ProjectileClass=class'spacepirates.excannonChunk'
    ProjPerFire=20
    ProjSpawnOffset=(X=25,Y=5,Z=-6)

    SpreadStyle=SS_Random
    Spread=800

    FlashEmitterClass=class'XEffects.FlakMuzFlash1st'

    FireSound=Sound'WeaponSounds.FlakCannon.FlakCannonFire'
    FireForce="FlakCannonFire"  // jdf

    FireRate=10.0

    BotRefireRate=0.99

    ShakeOffsetMag=(X=-20.0,Y=0.00,Z=0.00)
    ShakeOffsetRate=(X=-1000.0,Y=0.0,Z=0.0)
    ShakeOffsetTime=2
    ShakeRotMag=(X=0.0,Y=0.0,Z=0.0)
    ShakeRotRate=(X=0.0,Y=0.0,Z=0.0)
    ShakeRotTime=2
}
