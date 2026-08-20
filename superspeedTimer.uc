class superspeedTimer extends Info;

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
		x.MaxMultiJump = 2;
		x.MultiJumpRemaining =2;
		x.MultiJumpBoost = 350;
		x.JumpZ=450.0;
		x.AirControl=+0.45;
		x.GroundSpeed=440.0;
                x.AirSpeed=440.0;
                x.WaterSpeed=220.0;
                x.DodgeSpeedFactor=1.5;
                x.DodgeSpeedZ=210.0;
                x.AccelRate=2048.0;
	DisableSuperSpeed(Pawn(Owner));
	Destroy();
}

simulated function DisableSuperSpeed(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

          if(P.Velocity.X >0 || P.Velocity.Y >0 || P.Velocity.Z > 0)
          P.Velocity=vect(0,0,0);
		x.MaxMultiJump = 2;
		x.MultiJumpRemaining =2;
		x.MultiJumpBoost = 350;
		x.JumpZ=450.0;
		x.AirControl=+0.45;
		x.GroundSpeed=440.0;
                x.AirSpeed=440.0;
                x.WaterSpeed=220.0;
                x.DodgeSpeedFactor=1.5;
                x.DodgeSpeedZ=210.0;
                x.AccelRate=2048.0;
	LightType = LT_None;
	bDynamicLight = false;
	x.UDamageTime = Level.TimeSeconds - 1;
	x.ClientSetUDamageTime(-1);

        Destroy();
}
