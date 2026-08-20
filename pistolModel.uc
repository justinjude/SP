//===============================================================================
//  [pistolModel]
//===============================================================================

class pistolModel extends resource;
#exec MESH  MODELIMPORT MESH=pistolModelMesh MODELFILE=models\pistol.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=pistolModelMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=pistolModelAnims ANIMFILE=models\pistol.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=pistolModelMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=pistolModelMesh ANIM=pistolModelAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=pistolModelAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=pistolModelTex0  FILE=TEXTURES\flintpistol.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=pistolModelMesh NUM=0 TEXTURE=pistolModelTex0

// Original material [0] is [flintlock pistol] SkinIndex: 0 Bitmap: flintpistol.tga  Path: G:\game\flit pistol


defaultproperties
{
    //Mesh=pistolModelMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

