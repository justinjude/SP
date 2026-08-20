//=============================================================================
// ShieldGunPickup.
//=============================================================================
class broomPickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'broom'

    PickupMessage="You got a broom."
    PickupSound=Sound'PickupSounds.ShieldGunPickup'
    PickupForce="ShieldGunPickup"  // jdf

	MaxDesireability=+0.39

    StaticMesh=StaticMesh'WeaponStaticMesh.ShieldGunPickup'
    DrawType=DT_StaticMesh
    DrawScale=0.5
}
