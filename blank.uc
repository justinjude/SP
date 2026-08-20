//=============================================================================
// "Blank" weapon, used for the weapon switch system
//=============================================================================
class blank extends Weapon
    config(user);
    
var string CharClass;

function GetClass()
{}

function SetClass(string newClass)
{}



defaultproperties
{
    ItemName=" "
    Description=""
    IconMaterial=Material'HudContent.Generic.HUD'
    IconCoords=(X1=246,Y1=182,X2=331,Y2=210)

    FireModeClass(0)=blankFire
    FireModeClass(1)=blankfire
    InventoryGroup=3

    //Mesh=mesh'none'
    BobDamping=2.3
    //PickupClass=class'blankPickup'
    EffectOffset=(X=100,Y=28,Z=-26)
    SmallEffectOffset=(X=92,Y=32,Z=-35)

    DrawScale=0.15          //.4 orig
    PlayerViewOffset=(X=0,Y=2.3,Z=0)
    SmallViewOffset=(X=8,Y=6.3,Z=-4)
    PlayerViewPivot=(Pitch=0,Roll=0,Yaw=0) // changing this will mess up the charge emitter loc please

    PutDownAnim=PutDown
    IdleAnim=Idle
    SelectAnim=PickUp
    DisplayFOV=60.0

	AttachmentClass=class'blankAttachment'
    //SelectSound=Sound'WeaponSounds.AssaultRifle.SwitchToAssaultRifle'
	SelectForce="SwitchToLightningGun"

	AIRating=+0.69
	CurrentRating=+0.69

    bDynamicLight=false
    LightType=LT_Steady
    LightEffect=LE_NonIncidence
    LightPeriod=3
    LightBrightness=255
    LightHue=165
    LightSaturation=170
    LightRadius=5.0

    HudColor=(r=185,g=170,b=255,a=255)
	CustomCrosshair=0
	CustomCrosshairTextureName="Crosshairs.Hud.Crosshair_Cross1"
	CustomCrosshairColor=(r=185,g=170,b=255,a=255)
	Priority=1

	CenteredOffsetY=0
	CenteredYaw=-500
}
