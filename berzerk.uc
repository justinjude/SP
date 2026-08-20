class berzerk extends TournamentPickup;

var float PowerupTime;
var berzerkTimer berzerkTimer;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);

                EnableBerzerk(P);

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

simulated function EnableBerzerk(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

         x.UDamageTime = FMax(x.UDamageTime, Level.TimeSeconds+PowerupTime);
         x.ClientSetUDamageTime(x.UDamageTime - Level.TimeSeconds);
         if (berzerkTimer == None )
	    berzerkTimer = Spawn(class'spacepirates.berzerkTimer',self);
	 berzerkTimer.SetTimer(x.UDamageTime - Level.TimeSeconds - 3,false);
	 LightType = LT_Steady;
	 bDynamicLight = true;
         x.SetWeaponOverlay(x.UDamageWeaponMaterial, x.UDamageTime - Level.TimeSeconds, false);
         x.bBerserk = true;
}

defaultproperties
{
    PowerupTime=10.0
    MaxDesireability=0.3
    PickupMessage="Berserk!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.25
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'E_Pickups.Udamage'
    CollisionRadius=24.0
    RespawnTime=20.0
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
