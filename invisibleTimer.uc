class invisibleTimer extends Info;

#exec OBJ LOAD FILE=PickupSounds.uax

var int SoundCount;


function Timer()
{
	if ( Pawn(Owner) == None )
	{
		Destroy();
		return;
	}
	if ( SoundCount < 4 )
	{
		SoundCount++;
        Pawn(Owner).PlaySound(Sound'PickupSounds.UDamagePickUp', SLOT_None, 1.5*Pawn(Owner).TransientSoundVolume,,1000,1.0);
		SetTimer(0.75,false);
		return;
	}
	DisableInvisibility(Pawn(Owner));
	Destroy();
}

simulated function DisableInvisibility(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

	LightType = LT_None;
	bDynamicLight = false;
	x.UDamageTime = Level.TimeSeconds - 1;
	x.ClientSetUDamageTime(-1);
        x.SetWeaponOverlay(None, 0.0, true);
        x.bInvis = false;
        x.Visibility = x.Default.Visibility;
        Destroy();
}
