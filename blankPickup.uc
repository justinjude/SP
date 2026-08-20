class blankPickup extends UTWeaponPickup;

defaultproperties
{
    //InventoryType=class'blank'

    PickupMessage="pickup"
    PickupSound=Sound'PickupSounds.SniperRiflePickup'
    PickupForce="SniperRiflePickup"  // jdf

	MaxDesireability=+0.65

    StaticMesh=StaticMesh'WeaponStaticMesh.SniperRiflePickup'
    DrawType=DT_StaticMesh
    DrawScale=0.45
}
