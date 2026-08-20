class DamTypetoothpaste extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k cleans %o's teeth... permanently."
	MaleSuicide="%o finds clean teeth more important than living."
	FemaleSuicide="%o finds clean teeth more important than living."

    WeaponClass=class'toothpaste'

	bKUseTearOffMomentum=false
    bDetonatesGoop=true
    bDelayedDamage=true
    
    DeathOverlayMaterial=Material'XGameShaders.PlayerShaders.LinkHit'
}

