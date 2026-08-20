class invincible extends TournamentPickup;

var float PowerupTime;
var invincibleTimer invincibleTimer;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);

                Enableinvincible(P);

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

simulated function Enableinvincible(Pawn P)
{
          local xPawn x;
          x = xPawn(P);

         x.UDamageTime = FMax(x.UDamageTime, Level.TimeSeconds+PowerupTime);
         x.ClientSetUDamageTime(x.UDamageTime - Level.TimeSeconds);
         if (invincibleTimer == None )
	    invincibleTimer = Spawn(class'spacepirates.invincibleTimer',self);
	 invincibleTimer.SetTimer(x.UDamageTime - Level.TimeSeconds - 3,false);
	 LightType = LT_Steady;
	 bDynamicLight = true;
	 x.bOldInvis=true;

}

defaultproperties
{
    PowerupTime=10.0
    MaxDesireability=0.3
    PickupMessage="Invincible!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.15
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'E_Pickups.SuperShield'
    CollisionRadius=24.0
    RespawnTime=30.0
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
