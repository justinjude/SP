class spweaponpress extends Interaction;

Var GameReplicationInfo GRI;

event Initialized()
{
    //log("Interaction Initialized");
}

function bool KeyEvent(EInputKey Key, EInputAction Action, float Delta )
{
         local PlayerController PC;
         local Pawn P;
         local xPawn X;

         PC = ViewportOwner.Actor;
         P = ViewportOwner.Actor.Pawn;
         X = xPawn(P);

    if ((Action == IST_Press) && (Key == IK_Space))
        {
        //if(p.Velocity.Z == 0)
        //    //p.dojump(PC.bUpdating);
        //    SPJump(PC);
        //else
            if (p.Velocity.Z != 0 && x.MultiJumpRemaining >0) //still having >0/ >=0 problems. check clients if >0 works otherwise, serverjump may still be needed
            SPMultJump(PC);
            ConsoleCommand ("mutate SPJump");
            //{x.doDoubleJump(PC.bUpdating);
            //x.MultiJumpRemaining -= 1;}

        /*if(P.Velocity.Z == 0)      //check this code, would this work better with maxmultjump set to 3?
            {SPJump(PC);
            log("Keypress jump");}
        else
            {SPMultJump(PC);
            log("Keypress multijump");}*/
        }
    /*if ((Action == IST_Press) && (Key == IK_LeftMouse))
        P.Switchweapon(12);
         //P.Fire();}
    if ((Action == IST_Release) && (Key == IK_LeftMouse))
        P.SwitchWeapon(3); */
    if ((Action == IST_Press) && (Key == IK_RightMouse))
        P.Switchweapon(13);
        // P.Fire();}
    if ((Action == IST_Release) && (Key == IK_RightMouse))
        P.SwitchWeapon(12);
    if ((Action == IST_Press) && (Key == IK_R))
        //ConsoleCommand ("set input r fire");
        P.Switchweapon(14);
        // P.Fire();}  //seems like R needs to be a fire button too to get it to work
    if ((Action == IST_Release) && (Key == IK_R))
        P.SwitchWeapon(12);
    if ((Action == IST_Press) && (Key == IK_F))
        //ConsoleCommand ("set input f altfire");
        P.Switchweapon(1);
        // P.Fire();}
    if ((Action == IST_Release) && (Key == IK_F))
        P.SwitchWeapon(12);
    if ((Action == IST_Press) && (Key == IK_C))
        PC.ClientOpenMenu("spacepirates.UT2MidGameClassMenu");

    return false;
}

function SPJump(PlayerController Sender)  //was function bool DoJump( bool bUpdating )
{
         local Pawn p;
         local xPawn x;

         p=Sender.Pawn;
         x=xPawn(p);

	if ( !p.bIsCrouched && !p.bWantsToCrouch && ((p.Physics == PHYS_Walking) || (p.Physics == PHYS_Ladder) || (p.Physics == PHYS_Spider)) )
	{
		/*if ( Role == ROLE_Authority )
		{
			if ( (Level.Game != None) && (Level.Game.GameDifficulty > 2) )
				MakeNoise(0.1 * Level.Game.GameDifficulty);
			if ( p.bCountJumps && (p.Inventory != None) )
				p.Inventory.OwnerEvent('Jumped');
		}*/
		//if ( p.Physics == PHYS_Spider )
		//	p.Velocity.Z = p.JumpZ * p.Floor;
		if ( p.Physics == PHYS_Ladder )
			p.Velocity.Z = 0;
		else if ( p.bIsWalking )
			p.Velocity.Z = p.Default.JumpZ;
		else
			p.Velocity.Z = p.JumpZ;
			x.PlayOwnedSound(x.GetSound(EST_Jump),SLOT_Pain,x.GruntVolume,,80);
		if ( (p.Base != None) && !p.Base.bWorldGeometry )
			p.Velocity.Z += p.Base.Velocity.Z;
		p.SetPhysics(PHYS_Falling);
	}
}

simulated function SPMultJump(PlayerController Sender)
{
         local Pawn p;
         local xPawn x;
         //local xPawnSoundGroup.ESoundType soundType;

         p=Sender.Pawn;
         x=xPawn(p);

        if ( !Sender.bUpdating && x.CanDoubleJump()&& x.IsLocallyControlled() )
        {
	if ( Sender != None )
	Sender.bDoubleJump = true;
        DoDoubleJump(Sender.bUpdating, x);
         }
         if ( p.DoJump(Sender.bUpdating) )
    {
	if ( !Sender.bUpdating )
	x.PlayOwnedSound(x.GetSound(EST_Jump),SLOT_Pain,x.GruntVolume,,80);
    }

}

//rest from xpawn
function DoDoubleJump( bool bUpdating, xPawn x )
{
    x.PlayDoubleJump();

    if ( !x.bIsCrouched && !x.bWantsToCrouch )
    {
		//if ( !x.IsLocallyControlled() || (AIController(Controller) != None) )
			x.MultiJumpRemaining -= 1;
        x.Velocity.Z = x.JumpZ + x.MultiJumpBoost;
        x.SetPhysics(PHYS_Falling);
        if ( !bUpdating )
			x.PlayOwnedSound(x.GetSound(EST_DoubleJump),SLOT_Pain, x.GruntVolume,,80);
    }
}




event NotifyLevelChange()
{
        Master.RemoveInteraction(self);
    //  (destroy any actors spawned by this interaction)
    //  (clean up any uscript objects that have been loaded)
}

defaultproperties
{
    bVisible=true
    bActive=true
    	//bRequiresTick=False
}
