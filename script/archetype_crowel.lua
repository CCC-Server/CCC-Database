Duel.LoadScript("proc_archetype.lua")
--령술사
CARD_SPIRITUAL_LIGHT_ART = CARD_SPIRITUAL_LIGHT_ART or 5037726
CARD_DARK_SPIRIT_ART     = CARD_DARK_SPIRIT_ART     or 38167722
ARCHETYPE_SPIRITUAL_ART  = SET_SPIRITUAL_ART or ARCHETYPE_SPIRITUAL_ART or 0x14d
ARCHETYPE_SPIRITUAL_LIGHT_ART = 0x9d01
ARCHETYPE_DARK_SPIRIT_ART     = 0xcd01
ARCHETYPE_SPIRITUALIST   = 0x2d01 --reserved
Archetype.MakeCheck(SET_CHARMER,{
	["령사의 돌아갈 장소"]=160218021
},nil)
Archetype.MakeCheck(ARCHETYPE_SPIRITUAL_ART,{
	["정령술의 사역마"]=45538320,
	--이하 러시 듀얼 오리지널 지원
	["령술집결"]=160218017,
	["령술정련"]=160218018,
	["령술의 지남서"]=160218019
},{
	["령술 (령술사)"]=0xd01
})
Archetype.MakeCheck(SET_SPIRITUAL_EARTH_ART,{
	["지령술사 아우스"]=160218009,
	["지령술사의 사역마"]=160218013
},nil)
Archetype.MakeCheck(SET_SPIRITUAL_WATER_ART,{
	["수령술사 에리아"]=160218010,
	["수령술사의 사역마"]=160218014
},nil)
Archetype.MakeCheck(SET_SPIRITUAL_FIRE_ART,{
	["화령술사 히타"]=160218011,
	["화령술사의 사역마"]=160218015
},nil)
Archetype.MakeCheck(SET_SPIRITUAL_WIND_ART,{
	["풍령술사 윈"]=160218012,
	["풍령술사의 사역마"]=160218016
},nil)
Archetype.MakeCheck(ARCHETYPE_SPIRITUAL_LIGHT_ART,{
	["광령술-「성」"]=5037726
},nil)
Archetype.MakeCheck(ARCHETYPE_DARK_SPIRIT_ART,{
	["암령술-\"욕망\""]=38167722
},nil)
Archetype.MakeCheck(ARCHETYPE_SPIRITUALIST,{
	["승령술사 조겐"]=41855169,
	["묘지기의 영술사"]=58657303,
	--"령술사" 지정 카드가 없어서 cdb에서 생략한 부분 처리
	["광령술사 라이너"]=124061011,
	["암령술사 달크"]=124061012,
	["정령술사의 기도"]=124061020,
	--이하 러시 듀얼 오리지널 지원
	["지령술사 아우스"]=160218009,
	["수령술사 에리아"]=160218010,
	["화령술사 히타"]=160218011,
	["풍령술사 윈"]=160218012,
	["지령술사의 사역마"]=160218013,
	["수령술사의 사역마"]=160218014,
	["화령술사의 사역마"]=160218015,
	["풍령술사의 사역마"]=160218016
},nil)
--드리야드
ARCHETYPE_DORIADO = SET_DORIADO or ARCHETYPE_DORIADO or 0xd02
Archetype.MakeCheck(ARCHETYPE_DORIADO,{
	["드리야드"]=84916669,
	["엘리멘틀 마스터 드리야드"]=99414168,
	["드리야드의 기도"]=23965037,
	["다크 드리야드"]=62312469,
	["엘리멘틀 그레이스 드리야드"]=32965616,
	["엘리멘틀 사가 드리야드"]=50208444
},nil)
--빌런즈 히어로
ARCHETYPE_VILLAINOUS      = 0xd04  --reserved
ARCHETYPE_VILLAINOUS_HERO = 0x9d04
Archetype.MakeCheck(SET_HERO,nil,{ARCHETYPE_VILLAINOUS_HERO})
