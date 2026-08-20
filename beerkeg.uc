class beerkeg extends TournamentPickup;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);
		
		P.health -= 999;

		if(P.health <= 1)
		{
		P.health = 1;
		}

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

defaultproperties
{
    MaxDesireability=0.3
    PickupMessage="You got a keg of beer!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.4
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'E_Pickups.SuperKeg'
    CollisionRadius=24.0
    RespawnTime=30.0
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
