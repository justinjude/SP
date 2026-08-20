//===============================================================================
//  [toothbrush]
//===============================================================================

class toothbrush_rc extends resource;
#exec MESH  MODELIMPORT MESH=toothbrushMesh MODELFILE=models\toothbrush.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=toothbrushMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=toothbrushAnims ANIMFILE=models\toothbrush.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=toothbrushMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=toothbrushMesh ANIM=toothbrushAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=toothbrushAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=toothbrushTex0  FILE=TEXTURES\toothbrush.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=toothbrushMesh NUM=0 TEXTURE=toothbrushTex0

// Original material [0] is [03 - Default] SkinIndex: 0 Bitmap: toothbrush.tga  Path: F:\game\toothbrush 


defaultproperties
{
    //Mesh=toothbrushMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

