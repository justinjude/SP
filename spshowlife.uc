class spshowlife extends Interaction;

#exec TEXTURE IMPORT NAME=gui FILE=TEXTURES\gui.tga GROUP="Icons" MIPS=OFF Flags=2
#exec new TrueTypeFontFactory Name=BAdder FontName="Blackadder ITC" Height=24 AntiAlias=0 CharactersPerPage=64 XPad=5 YPad=5

Var GameReplicationInfo GRI;

event Initialized()
{
    //log("Interaction Initialized");
    foreach ViewportOwner.Actor.DynamicActors(class'GameReplicationInfo', GRI)
        If (GRI != None)
            Break;
}
function PostRender( canvas Canvas )
{
    local Pawn P;
    local vector CameraLocation, dir, ScreenLocation;
    local rotator CameraRotation;
    local float dist, draw_scale;
    local int Score;
    //local int minutes;
    //local float seconds;
    foreach ViewportOwner.Actor.DynamicActors(class'Pawn', P)
        {
        if (ViewportOwner.Actor.Pawn == None || P == None)
            Return;

/*------------------------Space Pirates HUD Elements-------------------------------------*/
        Canvas.SetDrawColor(255,255,255);
        Canvas.SetPos(0,0);
        Canvas.Style = 5; //style affects blending. 3 was default, 5 is Use alpha channel

        Canvas.DrawTile(Material'GUI', 112, 89.5, 19, 17, 224, 179); //Score Box
        Canvas.SetDrawColor(0,0,0);
        Canvas.SetPos(65,35);
        //SmallFont=Font'BAdder';
        Canvas.Font = font'BAdder';
        Score = ViewportOwner.Actor.Pawn.PlayerReplicationInfo.Score;
        Canvas.DrawText(Score);
        //Canvas.SetPos(20,25);
        //Canvas.DrawText(ViewportOwner.Actor.Pawn.Time);

        Canvas.SetDrawColor(255,255,255);
        Canvas.SetPos(0, Canvas.ClipY - 151.5);
        Canvas.DrawTile(Material'GUI', 62, 151.5, 25, 202, 124, 303); //Keg
        //Canvas.SetPos(0, Canvas.ClipY - 151.5);
        //Canvas.DrawText(P.PlayerReplicationInfo.PlayerName@P.health - 1$"%");

        Canvas.SetDrawColor(255,255,255);
        Canvas.SetPos(0, Canvas.ClipY - 94);
        Canvas.DrawTile(Material'GUI', 54, 84, 171, 309, 108, 168); //Glass

        Canvas.SetDrawColor(255,255,255);
        Canvas.SetPos(Canvas.ClipX - 123.5, Canvas.ClipY - 71);
        Canvas.DrawTile(Material'GUI', 123.5, 71, 256, 48, 247, 142); //Health
        Canvas.SetDrawColor(0,0,0);
        Canvas.Font=Font'BAdder';
        Canvas.SetPos(Canvas.ClipX - 70, Canvas.ClipY - 50);
        Canvas.DrawText(ViewportOwner.Actor.Pawn.health - 1$"%");
/*------------------------Space Pirates HUD Elements-------------------------------------*/

        //A trace to tell if you can see this thing
        If ((Canvas.Viewport.Actor.FastTrace(P.Location, ViewportOwner.Actor.Pawn.Location)) && (P != ViewportOwner.Actor.Pawn) && (P.PlayerReplicationInfo != None) && (P.Health > 0))
            {
            //Convert 3d location to 2d for display on the Canvas
            ScreenLocation = WorldToScreen(P.location);
            Canvas.GetCameraLocation(CameraLocation, CameraRotation);
            dir = P.Location - CameraLocation;
            dist = VSize(dir); //Distance between me and them

            if ((dist < 8000) && (dist > -8000) && (dir dot vector(CameraRotation) > 0))
                {
                draw_scale = 512 / dist; //Calculate the drawscale, 512 is the "1:1" distance.
                //Set drawing params
                Canvas.SetPos(ScreenLocation.X - (32 * draw_scale), ScreenLocation.Y - (32 * draw_scale));
                //Canvas.Font=Font'midgamefont';
                Canvas.Style = 3;
                Canvas.SetDrawColor(255,255,255);
                if ((P.PlayerReplicationInfo.Team.TeamIndex != ViewportOwner.Actor.Pawn.PlayerReplicationInfo.Team.TeamIndex) || (!GRI.bTeamGame))
                    Canvas.DrawText(P.PlayerReplicationInfo.PlayerName@P.health - 1$"%");
                else if (P.PlayerReplicationInfo.Team.TeamIndex == ViewportOwner.Actor.Pawn.PlayerReplicationInfo.Team.TeamIndex)
                Canvas.DrawText(P.PlayerReplicationInfo.PlayerName@P.health - 1$"%");
                }
            }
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
