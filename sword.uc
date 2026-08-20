//===============================================================================
//  [sword]
//===============================================================================

class sword extends resource;
#exec MESH  MODELIMPORT MESH=swordMesh MODELFILE=models\sword.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=swordMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=swordAnims ANIMFILE=models\sword.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=swordMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=swordMesh ANIM=swordAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=swordAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=swordTex0  FILE=TEXTURES\Cylinder01CompleteMap.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=swordMesh NUM=0 TEXTURE=swordTex0

// Original material [0] is [09 - Default] SkinIndex: 0 Bitmap: Cylinder01CompleteMap.tga  Path: D:\Documents and Settings\johpenni\Desktop 


defaultproperties
{
    //Mesh=swordMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

