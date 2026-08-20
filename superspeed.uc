class superspeed extends TournamentPickup;

var float PowerupTime;
var superspeedTimer superspeedTimer;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);

                EnableSuperSpeed(P);

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

simulated function EnableSuperSpeed(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

         x.UDamageTime = FMax(x.UDamageTime, Level.TimeSeconds+PowerupTime);
         x.ClientSetUDamageTime(x.UDamageTime - Level.TimeSeconds);
         if (superspeedTimer == None )
	    superspeedTimer = Spawn(class'spacepirates.superspeedTimer',self);
	 superspeedTimer.SetTimer(x.UDamageTime - Level.TimeSeconds - 3,false);
	 LightType = LT_Steady;
	 bDynamicLight = true;
		x.MaxMultiJump = 3;
		x.MultiJumpRemaining = 3;

		x.MultiJumpBoost = 550;
		x.JumpZ=550.0;
		x.AirControl=+0.55;
		x.GroundSpeed=740.0;
                x.AirSpeed=740.0;
                x.WaterSpeed=520.0;
                x.DodgeSpeedFactor=1.9;
                x.DodgeSpeedZ=410.0;
                x.AccelRate=4048.0;
}

defaultproperties
{
    PowerupTime=10.0
    MaxDesireability=0.3
    PickupMessage="Super Speed!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.07
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'XPickups_rc.AdrenalinePack'
    CollisionRadius=24.0
    RespawnTime=30.0
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
