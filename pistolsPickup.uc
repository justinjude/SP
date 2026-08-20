//=============================================================================
// AssaultRiflePickup.
//=============================================================================
class pistolsPickup extends UTWeaponPickup;

defaultproperties
{
    InventoryType=class'pistols'

    PickupMessage="You got a flintlock pistol."
    PickupSound=Sound'PickupSounds.AssaultRiflePickup'
    PickupForce="AssaultRiflePickup"  // jdf

	MaxDesireability=+0.4

    StaticMesh=staticmesh'NewWeaponPickups.AssaultPickupSM'
    DrawType=DT_StaticMesh
    DrawScale=0.5
    Standup=(Y=0.25,Z=0.0)
}
