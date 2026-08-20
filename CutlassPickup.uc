//=============================================================================
// ShieldGunPickup.
//=============================================================================
class CutlassPickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'Cutlass'

    PickupMessage="You got a Cutlass."
    PickupSound=Sound'PickupSounds.ShieldGunPickup'
    PickupForce="ShieldGunPickup"  // jdf

	MaxDesireability=+0.39

    StaticMesh=StaticMesh'WeaponStaticMesh.ShieldGunPickup'
    DrawType=DT_StaticMesh
    DrawScale=0.5
}
