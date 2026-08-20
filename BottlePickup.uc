//=============================================================================
// ShieldGunPickup.
//=============================================================================
class BottlePickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'Bottle'

    PickupMessage="You got a broken beer bottle."
    PickupSound=Sound'PickupSounds.ShieldGunPickup'
    PickupForce="ShieldGunPickup"  // jdf

	MaxDesireability=+0.39

    StaticMesh=StaticMesh'WeaponStaticMesh.ShieldGunPickup'
    DrawType=DT_StaticMesh
    DrawScale=0.5
}
