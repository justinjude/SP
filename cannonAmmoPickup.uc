class cannonAmmoPickup extends UTAmmoPickup;

defaultproperties
{
    InventoryType=class'cannonAmmo'

    PickupMessage="You picked up some cannonballs."
    PickupSound=Sound'PickupSounds.MinigunAmmoPickup'
    PickupForce="MinigunAmmoPickup"  // jdf

    AmmoAmount=10
    CollisionHeight=12.750000

    StaticMesh=StaticMesh'WeaponStaticMesh.MinigunAmmoPickup'
    DrawType=DT_StaticMesh
}
