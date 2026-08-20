//===============================================================================
//  [cannon]
//===============================================================================

class cannonModel extends resource;
#exec MESH  MODELIMPORT MESH=cannonMesh MODELFILE=models\cannon.PSK LODSTYLE=10
#exec MESH  ORIGIN MESH=cannonMesh X=0 Y=0 Z=0 YAW=0 PITCH=0 ROLL=0
#exec ANIM  IMPORT ANIM=cannonAnims ANIMFILE=models\cannon.PSA COMPRESS=1 MAXKEYS=999999 IMPORTSEQS=1
#exec MESHMAP   SCALE MESHMAP=cannonMesh X=1.0 Y=1.0 Z=1.0
#exec MESH  DEFAULTANIM MESH=cannonMesh ANIM=cannonAnims

// Digest and compress the animation data. Must come after the sequence declarations.
// 'VERBOSE' gives more debugging info in UCC.log 
#exec ANIM DIGEST ANIM=cannonAnims USERAWINFO VERBOSE

#EXEC TEXTURE IMPORT NAME=cannonTex0  FILE=TEXTURES\Cylinder01DiffuseMap.tga  GROUP=Skins

#EXEC MESHMAP SETTEXTURE MESHMAP=cannonMesh NUM=0 TEXTURE=cannonTex0

// Original material [0] is [baked_04 - Default] SkinIndex: 0 Bitmap: cannon.psd  Path: G:\game\cannon\cannon 


defaultproperties
{
    //Mesh=cannonMesh
    //DrawType=DT_Mesh
    //bStatic=False
}

