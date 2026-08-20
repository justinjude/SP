class DamTypevomit extends WeaponDamageType
	abstract;

defaultproperties
{
    DeathString="%k vomits on %o."
	MaleSuicide="%o drowns in his own vomit."
	FemaleSuicide="%o drowns in her own vomit."

    WeaponClass=class'vomit'

	bKUseTearOffMomentum=false
    bDetonatesGoop=true
    bDelayedDamage=true
    
    DeathOverlayMaterial=Material'XGameShaders.PlayerShaders.LinkHit'
}

