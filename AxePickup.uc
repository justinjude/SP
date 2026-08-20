//=============================================================================
// ShieldGunPickup.
//=============================================================================
class AxePickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'Axe'

    PickupMessage="You got an axe."
    PickupSound=Sound'PickupSounds.ShieldGunPickup'
    PickupForce="ShieldGunPickup"  // jdf

	MaxDesireability=+0.39

    StaticMesh=StaticMesh'WeaponStaticMesh.ShieldGunPickup'
    DrawType=DT_StaticMesh
    DrawScale=0.5
}
