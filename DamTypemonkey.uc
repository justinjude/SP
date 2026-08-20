//-----------------------------------------------------------
//
//-----------------------------------------------------------
class DamTypemonkey extends WeaponDamageType;

DefaultProperties
{
    //death messages to the player
    DeathString="%k's monkey tore apart %o."
    MaleSuicide="%o spanked his monkey."
    FemaleSuicide="%o tried to have some fun with her monkey."

    //what weapon class causes this message
    WeaponClass=class'monkey'

    VehicleDamageScaling=1.5
    bDelayedDamage=true
}
