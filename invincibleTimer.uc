class invincibleTimer extends Info;

#exec OBJ LOAD FILE=PickupSounds.uax

var int SoundCount;


function Timer()
{
         local xPawn x;
         x= xPawn(Pawn(Owner));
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
	Disableinvincible(Pawn(Owner));
	Destroy();
}

simulated function Disableinvincible(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

        x.bOldInvis=false;
	LightType = LT_None;
	bDynamicLight = false;
	x.UDamageTime = Level.TimeSeconds - 1;
	x.ClientSetUDamageTime(-1);

        Destroy();
}
