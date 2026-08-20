//===============================================================================
//  [axe]
//===============================================================================

class axeModel extends resource;
#exec MESH  MODELIMPORT MESH=axeMesh MODELFILE=models\axe.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=axeMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=axeAnims ANIMFILE=models\axe.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=axeMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=axeMesh ANIM=axeAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=axeAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=axeTex0  FILE=TEXTURES\AxeTexture.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=axeMesh NUM=0 TEXTURE=axeTex0

// Original material [0] is [07 - Default] SkinIndex: 0 Bitmap: AxeTexture.tga  Path: D:\Documents and Settings\johpenni\Desktop 


defaultproperties
{
    //Mesh=axeMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

