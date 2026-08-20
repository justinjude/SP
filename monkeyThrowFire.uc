//-----------------------------------------------------------
//
//-----------------------------------------------------------
class monkeyThrowFire extends BioFire;

var class<Projectile> RedMineClass;
var class<Projectile> BlueMineClass;

function projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile p;
    //local int x;

    if (Weapon.Instigator.GetTeamNum() == 0)
        ProjectileClass = RedMineClass;

    if (Weapon.Instigator.GetTeamNum() == 1)
        ProjectileClass = BlueMineClass;

    if( ProjectileClass != None )
        p = Weapon.Spawn(ProjectileClass, Weapon,, Start, Dir);

    if( p == None )
        return None;

    p.Damage *= DamageAtten;
    /*if (monkey(Weapon) != None)
    {
        if (monkey(Weapon).CurrentMines >= monkey(Weapon).MaxMines)
	{
		for (x = 0; x < monkey(Weapon).Mines.length; x++)
		{
			if (monkey(Weapon).Mines[x] == None)
			{
				monkey(Weapon).Mines.Remove(x, 1);
				x--;
			}
			else
			{
				monkey(Weapon).Mines[x].Destroy();
				monkey(Weapon).Mines.Remove(x, 1);
				break;
			}
		}
	}
	monkey(Weapon).Mines[monkey(Weapon).Mines.length] = p;
    	monkey(Weapon).CurrentMines++;
    }*/

    return p;
}

function PlayFiring()
{
    Super.PlayFiring();
    monkey(Weapon).PlayFiring(true);
}

DefaultProperties
{
    AmmoClass=class'monkeyAmmo'
    AmmoPerFire=0
    ProjectileClass=class'monkeyProjectile'
    RedMineClass=class'monkeyProjectileRED'
    BlueMineClass=class'monkeyProjectileBLUE'
    FireSound=Sound'ONSVehicleSounds-S.SpiderMines.SpiderMineFire01'
    FireRate=14.0
}
