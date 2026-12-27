#base "../../../cfg/#lavhud_custom.txt"		//windows
#base "../../../../../cfg/#lavhud_custom.txt"	//linux

"Resource/UI/mainmenuoverride.res"
{
    "SafeMode"
	{
		"ControlName"	"EditablePanel"
		"fieldname"		"SafeMode"
		"xpos"			"5"
		"ypos"			"0"
		"zpos"			"0"
		"wide"			"302"
		"tall"			"347"
		"visible"		"0"

		"pin_to_sibling"		"RankBorder"
		"pin_to_sibling_corner"	"PIN_TOPRIGHT"
		"pin_corner_to_sibling"	"PIN_TOPLEFT"

		"paintborder"	"1"
		"border"		"rounded_darkest_32x"

		"LeaveSafeModeButton"
		{
			"ControlName"	"CExImageButton"
			"fieldName"		"LeaveSafeModeButton"
			"xpos"			"rs1-4"
			"ypos"			"4"
			"zpos"			"99"
			"wide"			"24"
			"tall"			"24"

			"pinCorner"		"3"
			"visible"		"1"

			"textinsetx"				"0"
			"font"						"icon20"
			"textAlignment"				"center"
			"use_proportional_insets" 	"1"

			"default"					"1"
			"labeltext" 				"y"
			"proportionaltoparent"		"1"
			"paintbackground"			"0"
			"actionsignallevel"			"2"
			"command"					"engine cl_mainmenu_safemode 0"

			"sound_armed"				"ui/ui_select.wav"
			"sound_depressed"			"ui/ui_decide.wav"

			"defaultfgcolor_override"	"gravy_dark"
			"armedFgColor_override"		"gravy_primary"	
		}


		"TitleLabel"
		{
			"ControlName"	"CExLabel"
			"fieldName"		"TitleLabel"
			"font"			"sugar-25"
			"fgcolor"		"gravy_primary"
			"labelText"		"CUSTOMIZATION"
			"textAlignment"	"center"
			"xpos"			"0"
			"ypos"			"0"
			"zpos"			"1"
			"wide"			"f0"
			"tall"			"30"

			"visible"		"1"

			"proportionaltoparent"	"1"
		}
		

		"Underline"
		{
			"ControlName"		"EditablePanel"
			"fieldName"			"Underline"
			"xpos"				"cs-0.5"
			"ypos"				"26"
			"zpos"				"1"
			"wide"				"150"
			"tall"				"4"

			"paintBackground"		"0"
			"proportionaltoparent"	"1"
			"bgcolor_override"		"gravy_primary"
			"border"				"underline_primary"
		}
		"UnderlineShadow"
		{
			"ControlName"		"EditablePanel"
			"fieldName"			"UnderlineShadow"
			"xpos"				"-1"
			"ypos"				"-1"
			"zpos"				"0"
			"wide"				"150"
			"tall"				"4"

			"paintBackground"		"0"
			"proportionaltoparent"	"1"
			"bgcolor_override"		"gravy_primary_dark"
			"border"				"underline_primary_shadow"
			
			"pin_to_sibling"	"Underline"
		}
		

		"Background"
		{
			"ControlName"	"CScrollableList"
			"fieldname"		"Background"
			"xpos"			"0"
			"ypos"			"35"
			"zpos"			"0"
			"wide"			"f0"
			"tall"			"f43"
			"visible"		"1"
			"PaintBackgroundType"	"0"
			"proportionaltoparent"	"1"

			"allow_mouse_wheel_to_scroll"   "1"
            "restrict_width"                "1"

			"paintborder"		"0"
			"paintbackground"	"0"
			"border"			"rounded_darkest_32x"

			"ScrollBar"
			{
				"FieldName"		"ScrollBar"
				"xpos"			"rs1"
				"ypos"			"0"
				"tall"			"f0"
				"wide"			"4" // This gets slammed from client schme.  GG.
				"zpos"			"1000"
				"nobuttons"		"1"
				"proportionaltoparent"	"1"

				"Slider"
				{
					"fgcolor_override"			"gravy_primary"
					"fgcolor"					"gravy_primary"
					"paintBackground"			"0"
					"paintBorder"				"0"
					"ignorescheme"				"1"
					"roundedcorners"			"15"
					"paintbackgroundtype"		"0"
				}
		
				"UpButton"
				{
					"ControlName"	"Button"
					"FieldName"		"UpButton"
					"visible"		"0"
				}
		
				"DownButton"
				{
					"ControlName"	"Button"
					"FieldName"		"DownButton"
					"visible"		"0"
				}
			}

			// -------------------------------------------------------
			// start individual setting panels

			"ClassIconPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"ClassIconPanel"
				"xpos"				"cs-0.5"
				"ypos"				"0"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"45"

				"visible"			"1"
				"proportionaltoparent"	"1"

				"border"			"rounded_dark_24x"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Class Icon"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"ShowButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"ShowButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Show"
					"textAlignment"	"center"
					"xpos"			"cs-1-4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_classicon_show; exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"HideButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"HideButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Hide"
					"textAlignment"	"center"
					"xpos"			"c4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_classicon_hide;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end classicon setting

			"AmmoHealthBgSettingPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"AmmoHealthBgSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"50"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"45"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				// "pin_to_sibling"		"ClassIconPanel"
				// "pin_to_sibling_corner"	"PIN_CENTER_BOTTOM"
				// "pin_corner_to_sibling"	"PIN_CENTER_TOP"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Hud element Backgrounds"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"ShowButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"ShowButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Show"
					"textAlignment"	"center"
					"xpos"			"cs-1-4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_ammobg_show;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"HideButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"HideButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Hide"
					"textAlignment"	"center"
					"xpos"			"c4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_ammobg_hide;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end ammo health bg setting

			"UseMatchHudPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"UseMatchHudPanel"
				"xpos"				"cs-0.5"
				"ypos"				"100"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"45"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				// "pin_to_sibling"		"AmmoHealthBgSettingPanel"
				// "pin_to_sibling_corner"	"PIN_CENTER_BOTTOM"
				// "pin_corner_to_sibling"	"PIN_CENTER_TOP"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Hud Playerlists"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"ShowButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"ShowButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"On"
					"textAlignment"	"center"
					"xpos"			"cs-1-4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine tf_use_match_hud 1"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"HideButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"HideButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Off"
					"textAlignment"	"center"
					"xpos"			"c4"
					"ypos"			"20"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine tf_use_match_hud 0"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end UseMatchHudPanel
			"ViewmodelSettingPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"ViewmodelSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"150"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"55"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Viewmodel Style"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}
				"Description"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Description"
					"font"			"jua12"
					"fgcolor"		"gravy_primary_light"
					"labelText"		"Viewmodel Style"
					"textAlignment"	"west"
					"wrap"			"1"
					"xpos"			"cs-0.5"
					"ypos"			"17"
					"zpos"			"2"
					"wide"			"f10"
					"tall"			"20"

					"visible"		"0"

					"proportionaltoparent"	"1"
				}

				"OffButton"
				{
					"ControlName"			"CExButton"
					"fieldName"				"OffButton"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"Off"
					"textAlignment"			"center"
					"xpos"					"cs-1-49"
					"ypos"					"25"
					"wide"					"75"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_viewmodel_0;		exec lavhud_save;exec lavhud_generate; r_drawviewmodel 0; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"TransparentButton"
				{
					"ControlName"			"CExButton"
					"fieldName"				"TransparentButton"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"Transparent"
					"textAlignment"			"center"
					"xpos"					"cs-0.5"
					"ypos"					"25"
					"wide"					"85"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_viewmodel_50;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"SolidButton"
				{
					"ControlName"			"CExButton"
					"fieldName"				"SolidButton"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"Solid"
					"textAlignment"			"center"
					"xpos"					"c49"
					"ypos"					"25"
					"wide"					"75"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_viewmodel_0;		exec lavhud_save;exec lavhud_generate; r_drawviewmodel 1; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end transparent viewmodel setting

			
			"AspectRatioSettingPanel" // disabled, ignore
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"AspectRatioSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"255"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"65"
				"border"			"rounded_dark_24x"

				"visible"			"0"
				"proportionaltoparent"	"1"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Resolution Fixes"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}
				"Description"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Description"
					"font"			"jua12"
					"fgcolor"		"gravy_primary_light"
					"labelText"		"If you use 4:3 or 4:10, enable this. 16:9 is the default"
					"textAlignment"	"west"
					"wrap"			"1"
					"xpos"			"cs-0.5"
					"ypos"			"17"
					"zpos"			"2"
					"wide"			"f10"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"4x3Button"
				{
					"ControlName"			"CExButton"
					"fieldName"				"4x3Button"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"4:3"
					"textAlignment"			"center"
					"xpos"					"5"
					"ypos"					"40"
					"wide"					"75"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_aspectratio_4x3;		exec lavhud_save;exec lavhud_generate; full_reload"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"16x10Button"
				{
					"ControlName"			"CExButton"
					"fieldName"				"16x10Button"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"4:10"
					"textAlignment"			"center"
					"xpos"					"cs-0.5"
					"ypos"					"40"
					"wide"					"75"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_aspectratio_16x10;		exec lavhud_save;exec lavhud_generate; full_reload"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"16x9Button"
				{
					"ControlName"			"CExButton"
					"fieldName"				"16x9Button"
					"font"					"jua15"
					"fgcolor"				"gravy_primary"
					"labelText"				"16:9"
					"textAlignment"			"center"
					"xpos"					"rs1-5"
					"ypos"					"40"
					"wide"					"75"
					"tall"					"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_aspectratio_16x9;		exec lavhud_save;exec lavhud_generate; full_reload"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end Shader setting

			
			"BlurSettingPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"BlurSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"210" 
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"65"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Scoreboard Blur"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}
				"Description"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Description"
					"font"			"jua12"
					"fgcolor"		"gravy_primary_light"
					"labelText"		"Disable if you're experiencing lag on the scoreboard screen."
					"textAlignment"	"west"
					"wrap"			"1"
					"xpos"			"cs-0.5"
					"ypos"			"17"
					"zpos"			"2"
					"wide"			"f10"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"OnButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"OnButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"On"
					"textAlignment"	"center"
					"xpos"			"cs-1-4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_scoreboard_blur_on;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"OffButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"OffButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Off"
					"textAlignment"	"center"
					"xpos"			"c4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_scoreboard_blur_off;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end Blur setting



			"ShaderSettingPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"ShaderSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"280" 
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"65"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Shader effects"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}
				"Description"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Description"
					"font"			"jua12"
					"fgcolor"		"gravy_primary_light"
					"labelText"		"warning: shaders may cause visual bugs like a black screen."
					"textAlignment"	"west"
					"wrap"			"1"
					"xpos"			"cs-0.5"
					"ypos"			"17"
					"zpos"			"2"
					"wide"			"f10"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}


				"ChromaticButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"ChromaticButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Chromatic"
					"textAlignment"	"center"
					"xpos"			"cs-1-4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_mainshader_chromatic;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
				"NoneButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"NoneButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Off"
					"textAlignment"	"center"
					"xpos"			"c4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"		"0"
					"paintborder"			"1"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; lav_mainshader_none;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"
				}
			} // end Shader setting


			"ChatPosSettingPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"ChatPosSettingPanel"
				"xpos"				"cs-0.5"
				"ypos"				"350" 
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"70"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Chat Position"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"BGImage"
				{
					"ControlName"			"ImagePanel"
					"fieldName"				"BGImage"
					"xpos"					"cs-0.5"
					"ypos"					"20"
					"zpos"					"0"
					"wide"					"80"
					"tall"					"45"
					"visible"				"1"
					"image"					"replay/thumbnails/misc/screenshot_upward_small"
					"scaleImage"			"1"
					"proportionaltoparent"	"1"
				}	
				"BGImageRounding"
				{
					"ControlName"			"EditablePanel"
					"fieldName"				"BGImageRounding"
					"xpos"					"cs-0.5"
					"ypos"					"20"
					"zpos"					"1"
					"wide"					"80"
					"tall"					"45"
					"visible"				"1"
					"scaleImage"			"1"
					"paintBorder"			"1"
					"border"				"rounded_inner_dark"
					"proportionaltoparent"	"1"
				}	


				"TopLeftButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"TopLeftButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		""
					"textAlignment"	"center"
					"xpos"			"cs-0.5-28"
					"ypos"			"27"
					"zpos"			"2"
					"wide"			"22"
					"tall"			"10"

					"paintbackground"		"1"
					"paintborder"			"0"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_chatpos_topleft;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"defaultBgColor_override"	"gravy_primary_dark"
					"armedBgColor_override"		"gravy_primary"

					"visible"				"1"
				}

				"BottomLeftButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"BottomLeftButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		""
					"textAlignment"	"center"
					"xpos"			"cs-0.5-28"
					"ypos"			"46"
					"zpos"			"2"
					"wide"			"22"
					"tall"			"10"

					"paintbackground"		"1"
					"paintborder"			"0"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_chatpos_bottomleft;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"defaultBgColor_override"	"gravy_primary_dark"
					"armedBgColor_override"		"gravy_primary"

					"visible"				"1"
				}

				"TopRightButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"TopRightButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		""
					"textAlignment"	"center"
					"xpos"			"cs-0.5+28"
					"ypos"			"27"
					"zpos"			"2"
					"wide"			"22"
					"tall"			"10"

					"paintbackground"		"1"
					"paintborder"			"0"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_chatpos_topright;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"defaultBgColor_override"	"gravy_primary_dark"
					"armedBgColor_override"		"gravy_primary"

					"visible"				"1"
				}

				"BottomRightButton"
				{
					"ControlName"	"CExButton"
					"fieldName"		"BottomRightButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		""
					"textAlignment"	"center"
					"xpos"			"cs-0.5+28"
					"ypos"			"46"
					"zpos"			"2"
					"wide"			"22"
					"tall"			"10"

					"paintbackground"		"1"
					"paintborder"			"0"
					"proportionaltoparent"	"1"
					"actionsignallevel"		"4"
					"command"				"engine exec lavhud; dh_chatpos_bottomright;		exec lavhud_save;exec lavhud_generate; hud_reloadscheme"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"defaultBgColor_override"	"gravy_primary_dark"
					"armedBgColor_override"		"gravy_primary"

					"visible"				"1"
				}

			} // end Chatpos setting



			"LinkPanel"
			{
				"ControlName"		"EditablePanel"
				"fieldName"			"LinkPanel"
				"xpos"				"cs-0.5"
				"ypos"				"425"
				"zpos"				"1"
				"wide"				"f16"
				"tall"				"65"
				"border"			"rounded_dark_24x"

				"visible"			"1"
				"proportionaltoparent"	"1"

				// "pin_to_sibling"		"AspectRatioSettingPanel"
				// "pin_to_sibling_corner"	"PIN_CENTER_BOTTOM"
				// "pin_corner_to_sibling"	"PIN_CENTER_TOP"

				"Title"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Title"
					"font"			"sugar-20"
					"fgcolor"		"gravy_primary"
					"labelText"		"Links"
					"textAlignment"	"center"
					"xpos"			"0"
					"ypos"			"0"
					"zpos"			"2"
					"wide"			"f0"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}
				"Description"
				{
					"ControlName"	"CExLabel"
					"fieldName"		"Description"
					"font"			"jua12"
					"fgcolor"		"gravy_primary_light"
					"labelText"		"If you enjoy my work, please consider supporting me :3"
					"textAlignment"	"west"
					"wrap"			"1"
					"xpos"			"cs-0.5"
					"ypos"			"17"
					"zpos"			"2"
					"wide"			"f10"
					"tall"			"20"

					"visible"		"1"

					"proportionaltoparent"	"1"
				}

				"GithubButton"
				{
					"ControlName"	"CExImageButton"
					"fieldName"		"GithubButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Github"
					"textAlignment"	"center"
					"textinsetx"	"0"
					"xpos"			"cs-1-4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"			"0"
					"paintborder"				"1"
					"proportionaltoparent"		"1"
					"use_proportional_insets"	"1"
					"actionsignallevel"			"4"
					"command"					"url https://github.com/DeerUwU/lavenderhud"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"

					"SubImage"
					{
						"ControlName"	"ImagePanel"
						"fieldName"		"SubImage"
						"xpos"			"4"
						"ypos"			"cs-0.5"
						"zpos"			"3"
						"wide"			"16"
						"tall"			"16"
						"visible"		"1"
						"image"			"replay/thumbnails/misc/logo_github"
						"scaleImage"	"1"

						"proportionaltoparent"	"1"
					}	
				}
				"KofiButton"
				{
					"ControlName"	"CExImageButton"
					"fieldName"		"KofiButton"
					"font"			"jua15"
					"fgcolor"		"gravy_primary"
					"labelText"		"Ko-fi"
					"textAlignment"	"center"
					"textinsetx"	"0"
					"xpos"			"c4"
					"ypos"			"40"
					"wide"			"100"
					"tall"			"20"

					"paintbackground"			"0"
					"paintborder"				"1"
					"use_proportional_insets"	"1"
					"proportionaltoparent"		"1"
					"actionsignallevel"			"4"
					"command"					"url https://ko-fi.com/forestcritter"

					"sound_armed"				"ui/ui_select.wav"
					"sound_depressed"			"ui/ui_decide.wav"

					"defaultFgColor_override"	"gravy_primary"
					"armedFgColor_override"		"gravy_darkest"
					"border_default"			"rounded_darkest_16x"
					"border_armed"				"rounded_primary_16x"

					"visible"				"1"

					"SubImage"
					{
						"ControlName"	"ImagePanel"
						"fieldName"		"SubImage"
						"xpos"			"4"
						"ypos"			"cs-0.5"
						"zpos"			"3"
						"wide"			"16"
						"tall"			"16"
						"visible"		"1"
						"image"			"replay/thumbnails/misc/logo_kofi"
						"scaleImage"	"1"

						"proportionaltoparent"	"1"
					}	
				}
			} // end UseMatchHudPanel

			// "ScrollEnd"
			// {
			// 	"ControlName"	"Panel"
			// 	"fieldName"		"ScrollEnd"
			// 	"ypos"			"400"
			// 	"visible"		"0"
			// }
		} // Background

	} // SafeMode
}