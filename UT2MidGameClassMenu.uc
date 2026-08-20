class UT2MidGameClassMenu extends UT2K3GUIPage;

var bool bIgnoreEsc;

var		localized string LeaveMPButtonText;
var		localized string LeaveSPButtonText;
var		localized string LeaveEntryButtonText;

var		float ButtonWidth;
var		float ButtonHeight;
var		float ButtonHGap;
var		float ButtonVGap;
var		float BarHeight;
var		float BarVPos;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	local int i;

	Super.InitComponent(MyController, MyOwner);

	OnKeyEvent = InternalOnKeyEvent;
	OnClose = InternalOnClose;

	// Bar
	Controls[0].WinHeight = BarHeight;
	Controls[0].WinWidth = 1.0;
	Controls[0].WinTop = BarVPos - (0.5 * BarHeight);
	Controls[0].Winleft = 0.0;

	// U MIDDLE
	Controls[1].WinTop = BarVPos - ButtonVGap - (1.5 * ButtonHeight);
	Controls[1].WinLeft = 0.5 - (0.5 * ButtonWidth);

	// B L
	Controls[2].WinTop = BarVPos - (0.5 * ButtonHeight);
	Controls[2].WinLeft = 0.5 - (1.5 * ButtonWidth) - ButtonHGap;

	// U L
	Controls[3].WinTop = Controls[1].WinTop;
	Controls[3].WinLeft = Controls[2].WinLeft;

	// U R
	Controls[4].WinTop = Controls[1].WinTop;
	Controls[4].WinLeft = 0.5 + (0.5 * ButtonWidth) + ButtonHGap;

	// B R
	Controls[5].WinTop = Controls[2].WinTop;
	Controls[5].WinLeft = Controls[4].WinLeft;

	// B MID
	Controls[6].WinTop = Controls[2].WinTop;
	Controls[6].WinLeft = Controls[1].WinLeft;

	// VB L
	Controls[7].WinTop = BarVPos + ButtonVGap + (0.5 * ButtonHeight);
	Controls[7].WinLeft = Controls[1].WinLeft;

    // VB R  adding GUI HACK
    Controls[8].WinTop = Controls[7].Wintop;
    Controls[8].WinLeft = Controls[7].WinLeft;


	for(i=1; i<9; i++)  // i used to be < 8
	{
		Controls[i].WinWidth = ButtonWidth;
		Controls[i].WinHeight = ButtonHeight;
	}

      Controls[1].bVisible = PlayerOwner().GameReplicationInfo.bTeamGame;
	if ( PlayerOwner().PlayerReplicationInfo.Team.TeamIndex == 1 )
	{
		Controls[1].bVisible = false;
	}
     Controls[2].bVisible = PlayerOwner().GameReplicationInfo.bTeamGame;
	if ( PlayerOwner().PlayerReplicationInfo.Team.TeamIndex == 0 )
	{
		Controls[2].bVisible = false;
	}

    Controls[3].bVisible = PlayerOwner().GameReplicationInfo.bTeamGame;
	if ( PlayerOwner().PlayerReplicationInfo.Team.TeamIndex == 1 )
	{
		Controls[3].bVisible = false;
	}

    Controls[4].bVisible = PlayerOwner().GameReplicationInfo.bTeamGame;
	if ( PlayerOwner().PlayerReplicationInfo.Team.TeamIndex == 1 )
	{
		Controls[4].bVisible = false;
	}

    Controls[5].bVisible = PlayerOwner().GameReplicationInfo.bTeamGame;
	if ( PlayerOwner().PlayerReplicationInfo.Team.TeamIndex == 0 )
	{
		Controls[5].bVisible = false;
	}




    }


function bool InternalOnKeyEvent(out byte Key, out byte State, float delta)
{
	// Swallow first escape key event (key up from key down that opened menu)
	if(bIgnoreEsc && Key == 0x1B)
	{
		bIgnoreEsc = true;
		return true;
	}
}

function InternalOnClose(optional bool bCanceled)
{
	local PlayerController pc;

	pc = PlayerOwner();

	// Turn pause off if currently paused
	if(pc != None && pc.Level.Pauser != None)
		pc.SetPause(false);

	Super.OnClose(bCanceled);
}






function bool InternalOnClick(GUIComponent Sender)
{
        local Inventory inv;

	if(Sender==Controls[2] && Controls[2].bVisible) // class copy
	{

    inv = PlayerOwner().Pawn.FindInventoryType(class 'AssaultRifle');
    PlayerOwner().Pawn.DeleteInventory(inv);
    PlayerOwner().Pawn.GiveWeapon("spacepirates.toothpaste");
    PlayerOwner().Pawn.GiveWeapon("spacepirates.toothbrush");
    PlayerOwner().Pawn.SwitchWeapon(12);
    Controller.CloseMenu();

	}
	else if(Sender==Controls[3] && Controls[3].bVisible) // CLASS CAPTAIN
	{

	inv = PlayerOwner().Pawn.FindInventoryType(class 'AssaultRifle');
    PlayerOwner().Pawn.DeleteInventory(inv);
    PlayerOwner().Pawn.GiveWeapon("spacepirates.cutlass");
	PlayerOwner().Pawn.GiveWeapon("spacepirates.pistols");
    PlayerOwner().Pawn.GiveWeapon("spacepirates.monkey");
    PlayerOwner().Pawn.SwitchWeapon(12);

    Controller.CloseMenu();


    }

    else if(Sender==Controls[1] && Controls[1].bVisible) // classSWABBY
	{

    inv = PlayerOwner().Pawn.FindInventoryType(class 'AssaultRifle' );
		PlayerOwner().Pawn.DeleteInventory(inv);
        PlayerOwner().Pawn.GiveWeapon("spacepirates.broom");              //melee
		PlayerOwner().Pawn.GiveWeapon("spacepirates.sponge");           //ranged
        PlayerOwner().Pawn.SwitchWeapon(12);
        Controller.CloseMenu();
    }


	else if(Sender==Controls[4] && Controls[4].bVisible) // CannonGuy
	{
        inv = PlayerOwner().Pawn.FindInventoryType(class 'AssaultRifle');
        PlayerOwner().Pawn.DeleteInventory(inv);

    	PlayerOwner().pawn.GiveWeapon("spacepirates.Axe");              //melee
	PlayerOwner().pawn.GiveWeapon("spacepirates.cannon");           //ranged
	PlayerOwner().pawn.GiveWeapon("spacepirates.excannon");           //special
        PlayerOwner().Pawn.SwitchWeapon(12);
        Controller.CloseMenu();

	}
	else if(Sender==Controls[5] && Controls[5].bVisible) // CLASS BOOZE
	{
    	inv =  PlayerOwner().pawn.FindInventoryType(class 'AssaultRifle' );
        PlayerOwner().pawn.DeleteInventory(inv);

    	PlayerOwner().pawn.GiveWeapon("spacepirates.Bottle");              //melee
		PlayerOwner().pawn.GiveWeapon("spacepirates.vomit");           //ranged
        PlayerOwner().Pawn.SwitchWeapon(12);
        Controller.CloseMenu();
	}



     /*	else if(Sender==Controls[6] && Controls[6].bVisible) // ADD FAVORITE
    	{
     		PlayerOwner().ConsoleCommand( "ADDCURRENTTOFAVORITES" );
        		Controller.CloseMenu();
        	}
     	else if(Sender==Controls[7]) // SERVER BROWSER
        	{
     		Controller.OpenMenu("xinterface.ServerBrowser");
        	}
         else if(Sender==Controls[8]) // GUI HACK lets hope this works.
            {
           PlayerOwner().pawn.GiveWeapon("xweapons.RocketLauncher");

                                                               }

     */



	return true;
}

defaultproperties
{

	Begin Object Class=GUIButton name=QuitBackground
		bAcceptsInput=false
		bNeverFocus=true
		StyleName="SquareBar"
	End Object
	Controls(0)=GUIButton'QuitBackground'

	Begin Object Class=GUIButton Name=ClassSwabbyButton
		Caption="CHANGE CLASS TO SWABBY"
		StyleName="MidGameButton"
		OnClick=InternalOnClick
	End Object
	Controls(1)=GUIButton'ClassSwabbyButton'

	Begin Object Class=GUIButton Name=ClassCopyButton
		Caption="CHANGE CLASS TO COPY"
		StyleName="MidGameButton"
		OnClick=InternalOnClick
	End Object
	Controls(2)=GUIButton'ClassCopyButton'

	Begin Object Class=GUIButton Name=ClassCaptainButton
		Caption="CHANGE CLASS TO CAPTAIN"
		StyleName="MidGameButton"
		OnClick=InternalOnClick
	End Object
	Controls(3)=GUIButton'ClassCaptainButton'

	Begin Object Class=GUIButton Name=ClassCannonButton
		Caption="CHANGE CLASS TO CANNON"
		StyleName="MidGameButton"
		OnClick=InternalOnClick
	End Object
	Controls(4)=GUIButton'ClassCannonButton'

	Begin Object Class=GUIButton Name=ClassBoozeButton
		Caption="CHANGE CLASS TO BOOZE"
		StyleName="MidGameButton"
		OnClick=InternalOnClick
	End Object
	Controls(5)=GUIButton'ClassBoozeButton'

//	Begin Object Class=GUIButton Name=AddFavoriteButton
//		Caption="ADD FAVORITE"
//		StyleName="MidGameButton"
//		OnClick=InternalOnClick
//	End Object
//	Controls(6)=GUIButton'AddFavoriteButton'

//	Begin Object class=GUIButton Name=BrowserButton
//		Caption="SERVER BROWSER"
//		StyleName="MidGameButton"
//		OnClick=InternalOnClick
//	End Object
//	Controls(7)=GUIButton'BrowserButton'

//	Begin Object class=GUIButton Name=GiveWeaponButton
//	     Caption="GIVE ROCKET LAUNCHER"
  //       StyleName"MidGameButton"
    //     OnClick=InternalOnClick
//    End Object
  //  Controls(8)=GUIButton'GiveWeaponButton'

	LeaveMPButtonText="DISCONNECT"
	LeaveSPButtonText="FORFEIT"
	LeaveEntryButtonText="SERVER BROWSER"

	ButtonWidth=0.27
	ButtonHeight=0.04
	ButtonHGap=0.02
	ButtonVGap=0.02
	BarHeight=0.21
	BarVPos=0.5

	OpenSound=sound'MenuSounds.SelectDshort'
	//CloseSound=sound'MenuSounds.SelectK'

	bIgnoreEsc=true
	bRequire640x480=false
	bAllowedAsLast=true

}
