--地霊術師アウス
--지령술사 아우스
Duel.LoadScript("archetype_crowel.lua")
Duel.LoadScript("newEffect_ActInRange.lua")	--EFFECT_ACT_IN_RANGE
local s,id=GetID()
function s.initial_effect(c)
	newEffect.ActInRange.EnableCheck()
	--extra summon
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCode(EFFECT_EXTRA_SUMMON_COUNT)
	e1:SetRange(LOCATION_HAND)
	c:RegisterEffect(e1)
	--Activate from Deck/Banished
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e2:SetCode(EVENT_SUMMON_SUCCESS)
	e2:SetOperation(s.sumop)
	c:RegisterEffect(e2)
	local e3=e2:Clone()
	e3:SetType(EVENT_SPSUMMON_SUCCESS)
	c:RegisterEffect(e3)
	--Activate from Hand
	local e4=Effect.CreateEffect(c)
	e4:SetDescription(aux.Stringid(id,0))
	e4:SetType(EFFECT_TYPE_FIELD)
	e4:SetCode(EFFECT_TRAP_ACT_IN_HAND)
	e4:SetRange(LOCATION_MZONE)
	e4:SetTargetRange(LOCATION_HAND,0)
	e4:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,s.listed_series))
	c:RegisterEffect(e4)
	--Replace tribute
	
end
s.listed_series={SET_SPIRITUAL_EARTH_ART}
function s.sumop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetFlagEffect(tp,id)~=0 then return end
	Duel.RegisterFlagEffect(tp,id,RESET_PHASE|PHASE_END,0,1)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetDescription(aux.Stringid(id,2))
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_ACT_IN_RANGE)
	e1:SetTargetRange(LOCATION_DECK,0)
	e1:SetTarget(aux.TargetBoolFunction(function(c) return c:IsSetCard(s.listed_series) and c:IsTrap() end))
	e1:SetCondition(newEffect.ActInRange.LimitCon())
	e1:SetValue(newEffect.ActInRange.LimitOp())
	e1:SetCountLimit(1,id)
	e1:SetReset(RESET_PHASE|PHASE_END)
	Duel.RegisterEffect(e1,tp)
	local e2=e1:Clone()
	e2:SetTargetRange(LOCATION_REMOVED,0)
	Duel.RegisterEffect(e2,tp)
	Duel.HintSelection(e:GetHandler(),true)
end