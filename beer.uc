//===============================================================================
//  [beer]
//===============================================================================

class beer extends resource;
#exec MESH  MODELIMPORT MESH=beerMesh MODELFILE=models\beer.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=beerMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=beerAnims ANIMFILE=models\beer.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=beerMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=beerMesh ANIM=beerAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=beerAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=beerTex0  FILE=TEXTURES\Line01DiffuseMap.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=beerMesh NUM=0 TEXTURE=beerTex0

// Original material [0] is [09 - Default] SkinIndex: 0 Bitmap: Line01DiffuseMap.tga  Path: D:\Documents and Settings\johpenni\Desktop 


defaultproperties
{
    //Mesh=beerMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

