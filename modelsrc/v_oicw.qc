// Created by Crowbar 0.74

$modelname "v_oicw.mdl"

$bodygroup "studio"
{
	studio "OICW.smd"
}
$bodygroup "Cumbine arms"
{
	studio "Cumbine_arms.smd"
}


$surfaceprop "default"

$contents "solid"

$illumposition 0.666 -12.88 -8.98

$cdmaterials "models\weapons\XM29_OICW\"
$cdmaterials "models\weapons\AR-15\"
$cdmaterials "models\weapons\c_arms_combine\"

$attachment "muzzle" "tag_flash" 9 0.02 0.1 rotate 0 0 0
$attachment "shell_eject" "tag_brass" 0 0 0 rotate -20 0 0

$cbox 0 0 0 0 0 0

$bbox -19.566 -18.584 -71.233 19.332 20.935 64.32


$sectionframes 30 154

$sequence "idle" {
	"v_oicw_anims\idle.smd"
	activity "ACT_VM_IDLE" 1
	fadein 0.2
	fadeout 0.2
	fps 30
}

$sequence "fire" {
	"v_oicw_anims\fire.smd"
	activity "ACT_VM_PRIMARYATTACK" 1
	{ event AE_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 40
}

$sequence "fire2" {
	"v_oicw_anims\fire2.smd"
	activity "ACT_VM_RECOIL1" 1
	{ event AE_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 40
}

$sequence "fire3" {
	"v_oicw_anims\fire3.smd"
	activity "ACT_VM_RECOIL2" 1
	{ event AE_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 40
}

$sequence "fire4" {
	"v_oicw_anims\fire4.smd"
	activity "ACT_VM_RECOIL3" 1
	{ event AE_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 40
}

$sequence "fire5" {
	"v_oicw_anims\fire5.smd"
	activity "ACT_VM_RECOIL4" 1
	{ event AE_MUZZLEFLASH 0 "SMG1 MUZZLE" }
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 40
}

$sequence "altfire" {
	"v_oicw_anims\altfire.smd"
	activity "ACT_VM_SECONDARYATTACK" 1
	{ event 6001 0 "1" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 15
}

$sequence "draw_first" {
	"v_oicw_anims\draw_first.smd"
	activity "ACT_VM_DRAW" 1
	{ event 5004 0 "Akilo47.Draw" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 30
}

$sequence "reload_empty" {
	"v_oicw_anims\reload_empty.smd"
	activity "ACT_VM_RELOAD" 1
	{ event 5004 0 "Akilo47.EmptyReload" }
	fadein 0.2
	fadeout 0.2
	snap
	fps 30
}

$sequence "firstdraw" {
	"v_oicw_anims\firstdraw.smd"
	activity "ACT_VM_FIRSTDRAW" 1
	{ event 5004 0 "Akilo47.Inspect1" }
	{ event 5004 43 "Akilo47.Inspect2" }
	{ event 5004 71 "Akilo47.Inspect3" }
	{ event 5004 110 "Akilo47.Inspect4" }
	{ event 5004 128 "Akilo47.Inspect5" }
	fadein 0.2
	fadeout 0.2
	fps 30
}
