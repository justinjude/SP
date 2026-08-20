class ClassCapn extends TournamentPickup;

auto state Pickup
{
	function Touch( actor Other )
	{
		local Pawn P;
		local Inventory inv;

		if ( ValidTouch(Other) )
		{
		P = Pawn(Other);
		
		inv =  P.FindInventoryType(class 'AssaultRifle' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'broom' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'sponge' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'Bottle' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'vomit' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'Axe' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'cannon' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'excannon' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'toothpaste' );
		P.DeleteInventory(inv);
		inv =  P.FindInventoryType(class 'toothbrush' );
		P.DeleteInventory(inv);
		P.GiveWeapon("spacepirates.blank");            //blank
		P.GiveWeapon("spacepirates.Cutlass");          //melee
		P.GiveWeapon("spacepirates.pistols");           //ranged
		P.GiveWeapon("spacepirates.monkey");            //special
		//P.GiveWeapon("spacepirates.ShieldGun");        //shield
		
                P.SwitchWeapon(12);

		AnnouncePickup(P);
                SetRespawn();

		}
	}
}

defaultproperties
{
    MaxDesireability=0.3
    PickupMessage="You're the Captain!"
    Physics=PHYS_Rotating
	RotationRate=(Yaw=24000)
    DrawScale=0.6
    PickupSound=sound'PickupSounds.HealthPack'
    PickupForce="HealthPack"  // jdf
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'XPickups_rc.ShieldPack'
    CollisionRadius=24.0
    RespawnTime=0.1
    Style=STY_AlphaZ
    ScaleGlow=0.6
    CullDistance=+4500.0
}
