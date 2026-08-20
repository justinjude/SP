class invisible extends TournamentPickup;

var float PowerupTime;
var invisibleTimer invisibleTimer;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);

                EnableInvisible(P);

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

simulated function EnableInvisible(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

         x.UDamageTime = FMax(x.UDamageTime, Level.TimeSeconds+PowerupTime);
         x.ClientSetUDamageTime(x.UDamageTime - Level.TimeSeconds);
         if (invisibleTimer == None )
	    invisibleTimer = Spawn(class'spacepirates.invisibleTimer',self);
	 invisibleTimer.SetTimer(x.UDamageTime - Level.TimeSeconds - 3,false);
	 LightType = LT_Steady;
	 bDynamicLight = true;
         x.SetWeaponOverlay(x.InvisMaterial, x.UDamageTime - Level.TimeSeconds, true);
         x.Visibility = 1;
}

defaultproperties
{
    PowerupTime=10.0
    MaxDesireability=0.3
    PickupMessage="Invisible!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.15
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'VMWeaponsSM.PlayerWeaponsGroup.VMGrenade'
    CollisionRadius=24.0
    RespawnTime=20.0
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
