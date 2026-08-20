//===============================================================================
//  [sponge]
//===============================================================================

class spongeModel extends resource;
#exec MESH  MODELIMPORT MESH=spongeMesh MODELFILE=models\sponge.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=spongeMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=spongeAnims ANIMFILE=models\sponge.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=spongeMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=spongeMesh ANIM=spongeAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=spongeAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=spongeTex0  FILE=TEXTURES\sponge.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=spongeMesh NUM=0 TEXTURE=spongeTex0

// Original material [0] is [09 - Default] SkinIndex: 0 Bitmap: sponge.tga  Path: D:\Documents and Settings\johpenni\Desktop 


defaultproperties
{
    //Mesh=spongeMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

