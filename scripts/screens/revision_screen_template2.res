//！！！注意：如果需要刷新VGUI元素
//！！！必须得在重启地图前刷新HUD元素（使用hud_reloadscheme）
"revision_screen_template"
{
    "Background"
    {
        "ControlName"     "MaterialImage"   //调用贴图元素
        "fieldName"       "Background"  //字段名（是否要和主字段相同？）
        "xpos"            "0"   //定义X轴位置
        "ypos"            "0"   //定义Y轴位置
        "zpos"            "16"   //定义Z轴位置
        "wide"            "512" //按钮在屏幕的宽度(X轴)
        "tall"            "512" //按钮在屏幕的长度（Y轴）
        "material"  "op_effects/revision_vgui_background"  //定义背景纹理
    }

    //"PanelText01"
    //{
    //    "ControlName"     "Label"   //调用文本元素
    //    "fieldName"       "PanelText01"  //字段名（是否要和主字段相同？）
    //    "xpos"            "20"  //按钮在屏幕X轴上的位置
    //    "ypos"            "12"   //按钮在屏幕Y轴上的位置
    //    "wide"            "256" //按钮在屏幕的宽度(X轴)
    //    "tall"            "32"  //按钮在屏幕的长度（Y轴）
    //    "visible"         "1"   //???
    //    "enabled"         "1"   //???
    //    "labelText"		"Arbeit Communication Terminal 10-724" //显示的文本内容（可以通过本地化系统来根据语言显示内容）
    //    "textAlignment"   "center"    //文本对齐方向
	//	"material"  "op_effects/revision_vgui_button_idle"  //定义背景纹理
    //}

    //"PanelText02"
    //{
    //    "ControlName"     "Label"   //调用文本元素
    //    "fieldName"       "PanelText02"  //字段名（是否要和主字段相同？）
    //    "xpos"            "80"  //按钮在屏幕X轴上的位置
    //    "ypos"            "64"   //按钮在屏幕Y轴上的位置
    //    "wide"            "128" //按钮在屏幕的宽度(X轴)
    //    "tall"            "32"  //按钮在屏幕的长度（Y轴）
    //    "visible"         "1"   //???
    //    "enabled"         "1"   //???
    //    "labelText"       "Security Gate Control"  //显示的文本内容（可以通过本地化系统来根据语言显示内容）
    //    "textAlignment"   "center"    //文本对齐方向
    //}
	"PanelMaterial_01"
    {
        "ControlName"	"MaterialButton" //调用可互动按钮元素
		"fieldName"		"PanelMaterial_01"
        "xpos"            "20"  //按钮在屏幕X轴上的位置
        "ypos"            "12"   //按钮在屏幕Y轴上的位置
        "wide"            "256" //按钮在屏幕的宽度(X轴)
        "tall"            "32"  //按钮在屏幕的长度（Y轴）
		"autoResize"	"0" //???，自动缩放大小?
		"pinCorner"		"0" //???
		"visible"		"1" //???
		"enabled"		"1" //是否启用，如果设置为禁用可作为贴图叠加在屏幕上
		"tabPosition"	"2" //???
		"labelText"		"Arbeit Communication Terminal 10-724" //显示的文本内容（可以通过本地化系统来根据语言显示内容）
		"textAlignment"	"center"    //文本对齐方向
		"dulltext"		"0"
		"brighttext"	"0"
		"Default"		"0"
		"command"		"PanelMaterial_01" //触发的指令（在Hammer中通过添加~前缀来作为有效输出）
		"paintborder"	"0"

        "enabledImage"  
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"mouseOverImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"pressedImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"disabledImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}
    }

	"PanelMaterial_02"
    {
        "ControlName"	"MaterialButton" //调用可互动按钮元素
		"fieldName"		"PanelMaterial_02"
        "xpos"            "80"  //按钮在屏幕X轴上的位置
        "ypos"            "64"   //按钮在屏幕Y轴上的位置
        "wide"            "128" //按钮在屏幕的宽度(X轴)
        "tall"            "32"  //按钮在屏幕的长度（Y轴）
		"autoResize"	"0" //???，自动缩放大小?
		"pinCorner"		"0" //???
		"visible"		"1" //???
		"enabled"		"1" //是否启用，如果设置为禁用可作为贴图叠加在屏幕上
		"tabPosition"	"2" //???
		"labelText"       "Security Gate Control"  //显示的文本内容（可以通过本地化系统来根据语言显示内容）
		"textAlignment"	"center"    //文本对齐方向
		"dulltext"		"0"
		"brighttext"	"0"
		"Default"		"0"
		"command"		"PanelMaterial_02" //触发的指令（在Hammer中通过添加~前缀来作为有效输出）
		"paintborder"	"0"

        "enabledImage"  
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"mouseOverImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"pressedImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"disabledImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}
    }

    "PanelButton_01"
    {
        "ControlName"	"MaterialButton" //调用可互动按钮元素
		"fieldName"		"Button01"
		"xpos"			"256"	//按钮在屏幕X轴上的位置
		"ypos"			"160"	//按钮在屏幕Y轴上的位置
		"wide"			"128"	//按钮在屏幕的宽度(X轴)
		"tall"			"32"	//按钮在屏幕的长度（Y轴）
		"autoResize"	"0" //???，自动缩放大小?
		"pinCorner"		"0" //???
		"visible"		"1" //???
		"enabled"		"1" //是否启用，如果设置为禁用可作为贴图叠加在屏幕上
		"tabPosition"	"2" //???
		"labelText"		"Button 01" //显示的文本内容（可以通过本地化系统来根据语言显示内容）
		"textAlignment"	"center"    //文本对齐方向
		"dulltext"		"0"
		"brighttext"	"0"
		"Default"		"0"
		"command"		"Button01" //触发的指令（在Hammer中通过添加~前缀来作为有效输出）
		"paintborder"	"0"

        "enabledImage"  
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"mouseOverImage"
		{
			"material"	"op_effects/revision_vgui_button_hover"
			"color" "255 255 255 255"
		}

		"pressedImage"
		{
			"material"	"op_effects/revision_vgui_button_pressed"
			"color" "255 255 255 255"
		}

		"disabledImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}
    }

	"PanelButton_02"
    {
        "ControlName"	"MaterialButton" //调用可互动按钮元素
		"fieldName"		"Button02"
		"xpos"			"256" //按钮在屏幕X轴上的位置
		"ypos"			"128" //按钮在屏幕Y轴上的位置
		"wide"			"128" //按钮在屏幕的宽度(X轴)
		"tall"			"32" //按钮在屏幕的长度（Y轴）
		"autoResize"	"0" //???，自动缩放大小?
		"pinCorner"		"0" //???
		"visible"		"1" //???
		"enabled"		"1" //???
		"tabPosition"	"2" //???
		"labelText"		"Button 02" //显示的文本内容（可以通过本地化系统来根据语言显示内容）
		"textAlignment"	"center"    //文本对齐方向
		"dulltext"		"0"
		"brighttext"	"1"
		"Default"		"0"
		"command"		"Button02" //触发的指令（在Hammer中通过添加~前缀来作为有效输出）
		"paintborder"	"0"

        "enabledImage"  
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}

		"mouseOverImage"
		{
			"material"	"op_effects/revision_vgui_button_hover"
			"color" "255 255 255 255"
		}

		"pressedImage"
		{
			"material"	"op_effects/revision_vgui_button_pressed"
			"color" "255 255 255 255"
		}

		"disabledImage"
		{
			"material"	"op_effects/revision_vgui_button_idle"
			"color" "255 255 255 255"
		}
    }
}