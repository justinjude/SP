class mutatorsp extends mutator;

var bool bAffectSpectators; // If this is set to true, an interaction will be created for spectators
var bool bAffectPlayers; // If this is set to true, an interaction will be created for players
var bool bHasInteraction;

function ModifyPlayer(Pawn Other)
{
	local xPawn x;         //Xpawn has lots of neat player effects and values
	x = xPawn(Other);


 //log("I do something");

	if(Other != None)
	{
	Other.Health=1;
        Other.HealthMax=999;
        Other.SuperHealthMax=999;
        Other.bNoJumpAdjust=true;  // set to tell controller not to modify velocity of a jump/fall
	}

	if(x != None)
	{
		// Increase the number of times a player can jump in mid air
		x.MaxMultiJump = 2;
		x.MultiJumpRemaining =2;

		// Also increase a bit the amount they jump each time
		x.MultiJumpBoost = 350;
		x.JumpZ=450.0; //default is 340
		x.AirControl=+0.45; //.35 increases control in air, allows them to recover from knock
		x.bNoDefaultInventory=true; //in unrealpawn, tells not to spawn with def. inv
		//shieldstrengthmax is in xpawn
		
		/* also found in xpawn
		   RequiredEquipment(0)="XWeapons.AssaultRifle"
                   RequiredEquipment(1)="XWeapons.ShieldGun"
                */
	}

	//Super.ModifyPlayer(Other);
}

function PostBeginPlay()
{
	local GameRules G;

	Super.PostBeginPlay();
	G = spawn(class'SPGameRules');
	if ( Level.Game.GameRulesModifiers == None )
		Level.Game.GameRulesModifiers = G;
	else
		Level.Game.GameRulesModifiers.AddGameRules(G);
}

simulated function Tick(float DeltaTime)
{
    local PlayerController PC;

    // If the player has an interaction already, exit function.
    if (bHasInteraction)
        Return;
    PC = Level.GetLocalPlayerController();

    // Run a check to see whether this mutator should create an interaction for the player
    if ( PC != None && ((PC.PlayerReplicationInfo.bIsSpectator && bAffectSpectators) || (bAffectPlayers && !PC.PlayerReplicationInfo.bIsSpectator)) )
    {
        PC.Player.InteractionMaster.AddInteraction("spacepirates.spshowlife", PC.Player); // Create the interaction
        PC.Player.InteractionMaster.AddInteraction("spacepirates.spweaponpress", PC.Player); // Create the interaction
        bHasInteraction = True; // Set the variable so this lot isn't called again
    }
}

function Mutate(string MutateString, PlayerController Sender)
{
         local Pawn p;
         local xpawn x;
         p=Sender.Pawn;
         x=xPawn(p);

        if(MutateString ~=  "SPJump")
        {
        if(p.Velocity.Z == 0)
            p.dojump(Sender.bUpdating);
        else
            if (x.MultiJumpRemaining >=0)  //made it >0 instead of >=0. this is what affects host. check clients.
            {                                 //is it not logging one -=1 on the clients?
            x.doDoubleJump(Sender.bUpdating);  //could force the count with multiple ifs: if remain=2, if remain=1, etc
            x.MultiJumpRemaining -= 1;}
        }
        if(MutateString ~=  "ChooseClass")
        {
           Sender.ClientOpenMenu("spacepirates.UT2MidGameClassMenu");
        }
}

auto state Startup
{
	function bool CheckReplacement( Actor Other, out byte bSuperRelevant )
	{
		bSuperRelevant = 0;
		if ( GameReplicationInfo(Other) != None )
		{
			GameReplicationInfo(Other).bFastWeaponSwitching = true;
			GotoState('');
		}
		if ( xPawn(Other) != None )
			xPawn(Other).bCanBoostDodge = true;
		return true;
	}
}

function bool IsRelevant(Actor Other, out byte bSuperRelevant)
{
	if ( Other.IsA('AdrenalinePickup') )
	{
    	bSuperRelevant = 0;
		return false;
    }
    if ( Controller(Other) != None )
		Controller(Other).bAdrenalineEnabled = false;
	return Super.IsRelevant(Other, bSuperRelevant);
}

defaultproperties
{
   Description="Space Pirates: The Game!"
   FriendlyName="Space Pirates"
   DefaultWeaponName=" "
   DefaultWeapon = blank;

   bAffectSpectators=false
   bAffectPlayers=true
   RemoteRole=ROLE_SimulatedProxy
   bAlwaysRelevant=true //uncommented all this
}
