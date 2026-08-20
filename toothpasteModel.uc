//===============================================================================
//  [toothpaste]
//===============================================================================

class toothpasteModel extends resource;
#exec MESH  MODELIMPORT MESH=toothpasteMesh MODELFILE=models\toothpaste.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=toothpasteMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=toothpasteAnims ANIMFILE=models\toothpaste.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=toothpasteMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=toothpasteMesh ANIM=toothpasteAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=toothpasteAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=toothpasteTex0  FILE=TEXTURES\toothpaste.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=toothpasteMesh NUM=0 TEXTURE=toothpasteTex0

// Original material [0] is [01 - Default] SkinIndex: 0 Bitmap: toothpaste.jpg  Path: F:\game\toothpaste 


defaultproperties
{
    //Mesh=toothpasteMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

