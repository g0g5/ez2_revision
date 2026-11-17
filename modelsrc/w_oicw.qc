// Created by Crowbar 0.74

$modelname "w_oicw.mdl"

$bodygroup "studio"
{
	studio "HK_XM-29_OICW_01.smd"
}


$surfaceprop "weapon"

$contents "solid"

$illumposition -0.655 -4.184 1.736

$cdmaterials "models\weapons\AR-15\"
$cdmaterials "models\weapons\XM29_OICW\"

$attachment "muzzle" "ValveBiped.muzzle" -10.1 -0.9 0 rotate 0 0 -86
$attachment "1" "ValveBiped.w_shotgun" 0.5 -1 0.8 rotate 0 0 0

$cbox 0 0 0 0 0 0

$bbox -18.562 -6.792 -9.804 26.93 5.482 13.277


$sequence "idle1" {
	"w_oicw_anims\idle1.smd"
	activity "ACT_VM_IDLE" 1
	fadein 0.2
	fadeout 0.2
	fps 30
	loop
}

$sequence "fire" {
	"w_oicw_anims\fire.smd"
	activity "ACT_RANGE_ATTACK_AR1" 1
	{ event AE_NPC_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 3007 0 "1" }
	fadein 0.2
	fadeout 0.2
	fps 30
}

$collisionmodel "w_oicw_physics.smd"
{
	$mass 20
	$inertia 1
	$damping 0
	$rotdamping 0
	$rootbone " "

}
