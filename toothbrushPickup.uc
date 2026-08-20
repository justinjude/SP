//=============================================================================
// ShieldGunPickup.
//=============================================================================
class toothbrushPickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'toothbrush'

    PickupMessage="You got a toothbrush."
    PickupSound=Sound'PickupSounds.ShieldGunPickup'
    PickupForce="ShieldGunPickup"  // jdf

	MaxDesireability=+0.39

    StaticMesh=StaticMesh'WeaponStaticMesh.ShieldGunPickup'
    DrawType=DT_StaticMesh
    DrawScale=0.5
}
