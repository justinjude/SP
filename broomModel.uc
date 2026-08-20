//===============================================================================
//  [broommModel]
//===============================================================================

class broomModel extends resource;
#exec MESH  MODELIMPORT MESH=broomMesh MODELFILE=models\broom.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=broomMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=broomAnims ANIMFILE=models\broom.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=broomMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=broomMesh ANIM=broomAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=broomAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=broomTex0  FILE=TEXTURES\broom.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=broomMesh NUM=0 TEXTURE=broomTex0

// Original material [0] is [13 - Default] SkinIndex: 0 Bitmap: broom.psd  Path: F:\game\broom 


defaultproperties
{
    //Mesh=broommModelMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

