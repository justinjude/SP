class toothpaste extends Weapon
    config(user);

#EXEC OBJ LOAD FILE=InterfaceContent.utx

function DropFrom(vector StartLocation)
{
	if ( bCanThrow && (AmmoAmount(0) == 0) )
		AddAmmo(1,0);
    Super.DropFrom(StartLocation);
}

// AI Interface
function float GetAIRating()
{
	local Bot B;
	local float EnemyDist;
	local vector EnemyDir;

	B = Bot(Instigator.Controller);
	if ( B == None )
		return AIRating;

	if ( B.Enemy == None )
	{
		if ( (B.Target != None) && VSize(B.Target.Location - B.Pawn.Location) > 3500 )
			return 0.2;
		return AIRating;
	}

	// if retreating, favor this weapon
	EnemyDir = B.Enemy.Location - Instigator.Location;
	EnemyDist = VSize(EnemyDir);
	if ( EnemyDist > 1500 )
		return 0.1;
	if ( B.IsRetreating() )
		return (AIRating + 0.4);
	if ( (B.Enemy.Weapon != None) && B.Enemy.Weapon.bMeleeWeapon )
		return (AIRating + 0.35);
	if ( -1 * EnemyDir.Z > EnemyDist )
		return AIRating + 0.1;
	if ( EnemyDist > 1000 )
		return 0.35;
	return AIRating;
}

/* BestMode()
choose between regular or alt-fire
*/
function byte BestMode()
{
	if ( FRand() < 0.8 )
		return 0;
	return 1;
}

function float SuggestAttackStyle()
{
	local Bot B;
	local float EnemyDist;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0.4;

	EnemyDist = VSize(B.Enemy.Location - Instigator.Location);
	if ( EnemyDist > 1500 )
		return 1.0;
	if ( EnemyDist > 1000 )
		return 0.4;
	return -0.4;
}

function float SuggestDefenseStyle()
{
	local Bot B;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if ( VSize(B.Enemy.Location - Instigator.Location) < 1600 )
		return -0.6;
	return 0;
}

// End AI Interface

simulated function AnimEnd(int Channel)
{
    local name anim;
    local float frame, rate;
    GetAnimParams(0, anim, frame, rate);

    if (anim == 'AltFire')
        LoopAnim('Hold', 1.0, 0.1);
    else
        Super.AnimEnd(Channel);
}

simulated function bool HasAmmo()
{
    return ( (AmmoAmount(0) >= 1) || FireMode[1].bIsFiring );
}

defaultproperties
{
    ItemName=" "
    Description=" "
    IconMaterial=Material'HudContent.Generic.HUD'
    IconCoords=(X1=179,Y1=127,X2=241,Y2=175)

    FireModeClass(0)=toothpasteFire
    FireModeClass(1)=toothpasteFire
    InventoryGroup=13

    Mesh=mesh'spacepirates.toothpasteMesh'
    BobDamping=2.2
    //PickupClass=class'toothpastePickup'
    EffectOffset=(X=100.0,Y=32.0,Z=-20.0)
    AttachmentClass=class'toothpasteAttachment'
    PutDownAnim=PutDown

    DisplayFOV=60
    DrawScale=0.3
    PlayerViewOffset=(X=7,Y=3,Z=0)
    SmallViewOffset=(X=22,Y=7,Z=-5)
    PlayerViewPivot=(Pitch=600,Roll=0,Yaw=33668)
    
        /*Increasing x will make things move forward / into the scene
    Increasing y will make things move to the right of the screen
    Increasing z will make things move down the screen

    PlayerViewPivot(Pitch,Yaw,Roll)
    16834 = 90 Degree turn*/
    

    SelectSound=Sound'WeaponSounds.FlakCannon.SwitchToFlakCannon'
	SelectForce="SwitchToFlakCannon"

	AIRating=+0.55
	CurrentRating=+0.55

    HudColor=(r=0,g=0,b=255,a=255)
	Priority=4
	CustomCrosshair=7
	CustomCrosshairTextureName="Crosshairs.Hud.Crosshair_Triad1"
	CustomCrosshairColor=(r=0,g=0,b=255,a=255)
	CustomCrosshairScale=+1.333

	CenteredOffsetY=-8.0
}
