class SPGameRules extends GameRules;

var pawn MyPawn;

function int NetDamage( int OriginalDamage, int Damage, pawn injured, pawn instigatedBy, vector HitLocation, out vector Momentum, class<DamageType> DamageType )
{
        local int d;

        //DamageType.default.bCausedByWorld makes ANY falling damage fatal.
        if (DamageType.default.bSkeletize)//took out alwaysgibs || part
        {
         injured.health = 1;
         
         //if (injured.LastHitBy != none)
         //{
          // ScoreKill(injured.LastHitBy, injured.Controller);
         //}

         return Damage;
        }
        else if ( DamageType.default.bCausedByWorld && !DamageType.default.bAlwaysGibs && !DamageType.default.bSkeletize)
        {
            d=0;
            return d;
        }
        else
        {
            calcHit(injured,instigatedBy,Damage,Momentum,HitLocation);
            d=0;
            return d;
        }
}

function calcHit(pawn MyPawn, pawn instigatedBy, int Damage, vector Momentum, vector HitLocation)
{
        //local int h;
        //local controller Killer;
        local xPawn x;
        x = xPawn(instigatedBy);

        if(x.bBerserk)
        Damage = Damage *2;
        else if(x.bOldInvis)
        Damage = 0;
        MyPawn.health += Damage;
        if (MyPawn.health >= 999)
	   MyPawn.health = 999;
	//killcredit to injured.lasthitby (killer's controller)

        //Killer = instigatedBy.GetKillerController()

        //look at pawn. p.velocity might be that player's current movement vector

        if(x.bBerserk)
        Momentum = Momentum * MyPawn.health /20;
        Else if(x.bOldInvis)
        Momentum = vect(0,0,0);
        else
        Momentum = Momentum * MyPawn.health /50;

        Mypawn.AddVelocity(Momentum);

        if ( instigatedBy != None && instigatedBy != self )
	MyPawn.LastHitBy = instigatedBy.Controller;
}

//
// server querying
//
function GetServerDetails( out GameInfo.ServerResponseLine ServerState )
{
	// append the gamerules name- only used if mutator adds me and deletes itself.
	local int i;
	i = ServerState.ServerInfo.Length;
	ServerState.ServerInfo.Length = i+1;
	ServerState.ServerInfo[i].Key = "Mutator";
	ServerState.ServerInfo[i].Value = GetHumanReadableName();
}

defaultproperties
{

}
