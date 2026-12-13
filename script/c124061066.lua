--大霊術－「一流」
--대령술－「일류」
Duel.LoadScript("archetype_crowel.lua")
Duel.LoadScript("newEffect_ActInRange.lua")	--EFFECT_ACT_IN_RANGE
local s,id=GetID()
function s.initial_effect(c)
	newEffect.ActInRange.EnableCheck()
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--Add attribute
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetRange(LOCATION_FZONE)
	e2:SetTargetRange(LOCATION_HAND+LOCATION_GRAVE,LOCATION_HAND+LOCATION_GRAVE)
	e2:SetTarget(aux.TargetBoolFunction(Card.IsMonster))
	e2:SetCode(EFFECT_ADD_ATTRIBUTE)
	e2:SetValue(ATTRIBUTE_EARTH|ATTRIBUTE_WATER|ATTRIBUTE_FIRE|ATTRIBUTE_WIND)
	c:RegisterEffect(e2)
	--Update lv
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_FIELD)
	e3:SetCode(EFFECT_UPDATE_LEVEL)
	e3:SetRange(LOCATION_FZONE)
	e3:SetTargetRange(LOCATION_HAND+LOCATION_GRAVE,LOCATION_HAND+LOCATION_GRAVE)
	e3:SetTarget(aux.TargetBoolFunction(function(c) return c:IsMonster() and c:GetOriginalLevel()>4 and c:IsSetCard(s.listed_series) end))
	e3:SetValue(-1)
	c:RegisterEffect(e3)
	--Activate from GY
	local e4=Effect.CreateEffect(c)
	e4:SetDescription(aux.Stringid(id,0))
	e4:SetType(EFFECT_TYPE_FIELD)
	e4:SetCode(EFFECT_ACT_IN_RANGE)
	e4:SetRange(LOCATION_FZONE)
	e4:SetTargetRange(LOCATION_GRAVE,LOCATION_GRAVE)
	e4:SetTarget(aux.TargetBoolFunction(function(c) return c:IsSetCard(s.listed_series) and c:IsSpellTrap() and not c:IsFieldSpell() end))
	e4:SetValue(s.actop)
	c:RegisterEffect(e4)
end
s.listed_series={SET_CHARMER,SET_POSSESSED,ARCHETYPE_SPIRITUAL_ART}
--Activate from GY
function s.actop(e,te,tp)
	--Duel.Hint(HINT_CARD,0,id)
	Duel.HintSelection(e:GetHandler(),true)
	local c=e:GetHandler()
	local tc=te:GetHandler()

	--Banish it if it leaves the field
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e1:SetCode(EVENT_MOVE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e1:SetOperation(s.moveop)
	e1:SetReset(RESET_CHAIN)
	e1:SetLabelObject(c)
	te:GetHandler():RegisterEffect(e1)
end
function s.moveop(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetLabelObject())
	e1:SetDescription(3300)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_CLIENT_HINT)
	e1:SetCode(EFFECT_LEAVE_FIELD_REDIRECT)
	e1:SetValue(LOCATION_REMOVED)
	e1:SetReset(RESET_EVENT|RESETS_REDIRECT)
	e:GetHandler():RegisterEffect(e1)
end