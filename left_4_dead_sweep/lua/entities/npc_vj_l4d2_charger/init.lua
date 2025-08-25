AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/charger.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 600
ENT.MoveType = MOVETYPE_STEP
ENT.tbl_Collision = {x=18,y=18,z=90}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "bip_head", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(7, 0, 2), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_Melee_01",
	"vjges_Melee_02",
	"vjges_Melee_03",
}
ENT.MeleeAttackDamage = 15
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = 0.35
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/charger/foot/charger/run/charger_run_left_01.wav",
	"cpthazama/charger/foot/charger/run/charger_run_left_02.wav",
	"cpthazama/charger/foot/charger/run/charger_run_left_03.wav",
	"cpthazama/charger/foot/charger/run/charger_run_left_04.wav",
	"cpthazama/charger/foot/charger/run/charger_run_right_01.wav",
	"cpthazama/charger/foot/charger/run/charger_run_right_02.wav",
	"cpthazama/charger/foot/charger/run/charger_run_right_03.wav",
	"cpthazama/charger/foot/charger/run/charger_run_right_04.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/charger/voice/idle/charger_lurk_01.wav",
	"cpthazama/charger/voice/idle/charger_lurk_02.wav",
	"cpthazama/charger/voice/idle/charger_lurk_03.wav",
	"cpthazama/charger/voice/idle/charger_lurk_04.wav",
	"cpthazama/charger/voice/idle/charger_lurk_05.wav",
	"cpthazama/charger/voice/idle/charger_lurk_06.wav",
	"cpthazama/charger/voice/idle/charger_lurk_07.wav",
	"cpthazama/charger/voice/idle/charger_lurk_08.wav",
	"cpthazama/charger/voice/idle/charger_lurk_09.wav",
	"cpthazama/charger/voice/idle/charger_lurk_10.wav",
	"cpthazama/charger/voice/idle/charger_lurk_11.wav",
	"cpthazama/charger/voice/idle/charger_lurk_12.wav",
	"cpthazama/charger/voice/idle/charger_lurk_13.wav",
	"cpthazama/charger/voice/idle/charger_lurk_14.wav",
	"cpthazama/charger/voice/idle/charger_lurk_15.wav",
	"cpthazama/charger/voice/idle/charger_lurk_16.wav",
	"cpthazama/charger/voice/idle/charger_lurk_17.wav",
	"cpthazama/charger/voice/idle/charger_lurk_18.wav",
	"cpthazama/charger/voice/idle/charger_lurk_19.wav",
	"cpthazama/charger/voice/idle/charger_lurk_20.wav",
	"cpthazama/charger/voice/idle/charger_lurk_21.wav",
	"cpthazama/charger/voice/idle/charger_lurk_22.wav",
	"cpthazama/charger/voice/idle/charger_lurk_23.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/charger/voice/alert/charger_alert_01.wav",
	"cpthazama/charger/voice/alert/charger_alert_02.wav",
	"cpthazama/charger/voice/idle/charger_spotprey_01.wav",
	"cpthazama/charger/voice/idle/charger_spotprey_02.wav",
	"cpthazama/charger/voice/idle/charger_spotprey_03.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"cpthazama/charger/voice/attack/charger_melee01.wav",
	"cpthazama/charger/voice/attack/charger_melee02.wav",
	"cpthazama/charger/voice/attack/charger_melee03.wav",
	"cpthazama/charger/voice/attack/charger_melee04.wav",
	"cpthazama/charger/voice/attack/charger_melee05.wav",
}
ENT.SoundTbl_MeleeAttack = {
	"cpthazama/charger/hit/charger_punch1.wav",
	"cpthazama/charger/hit/charger_punch2.wav",
	"cpthazama/charger/hit/charger_punch3.wav",
	"cpthazama/charger/hit/charger_punch4.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/charger/voice/pain/charger_pain_01.wav",
	"cpthazama/charger/voice/pain/charger_pain_02.wav",
	"cpthazama/charger/voice/pain/charger_pain_03.wav",
	"cpthazama/charger/voice/pain/charger_pain_04.wav",
	"cpthazama/charger/voice/pain/charger_pain_05.wav",
	"cpthazama/charger/voice/pain/charger_pain_06.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/charger/voice/die/charger_die_01.wav",
	"cpthazama/charger/voice/die/charger_die_02.wav",
	"cpthazama/charger/voice/die/charger_die_03.wav",
}

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true

ENT.ChargeDistance = 1500
ENT.MinChargeDistance = 200

util.AddNetworkString("vj_l4d2_charger_hud")
util.AddNetworkString("vj_l4d2_charger_music")

//ACT_RUN_AIM_RELAXED - Charger_Charge
//Charger_pound
//Charger_pound_down
//Charger_pound_north
//Charger_pound_up
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_charger_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_charger_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	self.IsPummelling = false
	self.IsCharging = false
	self.TimeToStopCharging = 0
	self.NextRunAnimT = 0
	self.NextPummelT = 0
	self.GrabbedEntity = NULL
	self:SetNW2Float("NextSpecialT",CurTime() +2)
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDoKilledEnemy(argent,attacker,inflictor)
	if argent == self.GrabbedEntity then
		if argent:IsPlayer() then
			net.Start("vj_l4d2_charger_music")
				net.WriteBool(true)
				net.WriteEntity(self.GrabbedEntity)
			net.Send(self.GrabbedEntity)
		end
		self.GrabbedEntity = NULL
		argent.VJ_L4D2_ChargerPummeled = false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		-- self:MeleeAttackCode()
	end
	if key == "melee_pound" then
		local ent = self.GrabbedEntity
		if IsValid(ent) then
			VJ_EmitSound(ent,"cpthazama/charger/hit/charger_smash_0" .. math.random(1,3) .. ".wav",72)
			local dmginfo = DamageInfo()
			dmginfo:SetDamage(self:VJ_GetDifficultyValue(20))
			dmginfo:SetDamageType(DMG_CRUSH)
			dmginfo:SetDamagePosition(ent:GetPos() +ent:OBBCenter())
			dmginfo:SetInflictor(self)
			dmginfo:SetAttacker(self)
			ent:TakeDamageInfo(dmginfo,self)
			self:L4D2_CreateBloodEffects(ent,IsValid(ent:GetTerror()) && ent:GetTerror():GetMainBone() or ent:GetPos(),self.LastPoundAnim == "Charger_pound_up" or false)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckHit(entity)
	if self.IsCharging && !IsValid(self.GrabbedEntity) then
		if entity:IsNPC() or entity:IsPlayer() then
			if IsValid(entity:GetNW2Entity("VJ_L4D2_Terror")) then return end
			if !(entity:LookupBone("ValveBiped.Bip01_Pelvis") != nil) then return end
			if entity:Visible(self) && (self:GetForward():Dot((entity:GetPos() -self:GetPos()):GetNormalized()) > math.cos(math.rad(30))) then
				if entity:IsNPC() && entity:GetHullType() != HULL_HUMAN then return end
				if entity.VJ_IsHugeMonster then return end
				if self:Disposition(entity) == D_HT then
					self:HitEntity(entity)
				end
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTouch(entity)
	self:CheckHit(entity)
end
---------------------------------------------------------------------------------------------------------------------------------------------
-- function ENT:OverrideIncapOwnerPos(ent,ply)
	-- ply:SetPos(ent:GetPos() -(ply:OBBMaxs() /2))
-- end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OverrideIncapPos(ent)
	if self:GetActivity() == ACT_RUN_AIM_RELAXED then
		-- ent:SetPos(self:GetAttachment(self:LookupAttachment("rhand")).Pos)
		ent:PlaySequence("Charger_Carried")
	else
		-- local cAnim = self.LastPoundAnim or "Charger_pound"
		local cAnim = self:GetSequenceName(self:GetSequence())
		local anim = (cAnim == "Charger_slam_ground" && "Charger_Slammed_Ground") or (cAnim == "Charger_pound_up" && "Charger_pounded_up") or (cAnim == "Charger_pound_north" && "Charger_pounded_north") or "Charger_pounded"
		ent:PlayAnimation(anim,1,self:GetCycle())
	end
	ent:SetPos(self:GetPos())
	local ang = self:GetAngles()
	ang.y = ang.y +180
	ent:SetAngles(ang)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HitEntity(ent)
	self.GrabbedEntity = ent
	if ent:IsPlayer() then
		net.Start("vj_l4d2_charger_music")
			net.WriteBool(false)
			net.WriteEntity(ent)
		net.Send(ent)
	end
	ent.VJ_L4D2_ChargerPummeled = true
	self:StopChargeOnHit()
	local terror = ent:SetTerror(self)
	-- self.OldAngles = ent:GetAngles()
	-- ent:SetPos(self:GetAttachment(self:LookupAttachment("rhand")).Pos +Vector(0,0,ent:OBBMaxs().z /2))
	-- if ent:IsPlayer() then ent:SetEyeAngles((self:GetPos() -ent:GetShootPos()):Angle()) end
	-- ent:SetParent(self)
	-- ent:Fire("SetParentAttachmentMaintainOffset","rhand",0)
	-- self.TargetAngles = ent:GetAngles()

	self:StartEngineTask(ai.GetTaskID("TASK_RESET_ACTIVITY"),0)
	self:SetState(VJ_STATE_ONLY_ANIMATION_CONSTANT)
	if ent:IsNPC() then
		ent:StopMoving()
		if ent.L4D2_OnChargered then ent:L4D2_OnChargered(self) end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StopChargeOnHit(pSnd)
	self.IsCharging = false
	self.HasMeleeAttack = true
	self:StopAttacks(true)
	self:CapabilitiesAdd(bit.bor(CAP_MOVE_JUMP))
	self.AnimTbl_Run = {ACT_RUN}
	local anim = pSnd && "Shoved_Backward" or "Charger_slam_ground"
	self:VJ_ACT_PLAYACTIVITY(anim,true,false,false)
	self.NextPummelT = CurTime() +self:DecideAnimationLength(anim,false)
	if pSnd then
		VJ_CreateSound(self,self.SoundTbl_Pain,self.PainSoundLevel,self:VJ_DecideSoundPitch(self.PainSoundPitch1,self.PainSoundPitch2))
		VJ_EmitSound(self,"cpthazama/charger/hit/charger_smash_01.wav",80)
		ParticleEffect("charger_wall_impact",self:GetPos() +self:OBBCenter() +self:GetForward() *50,Angle(0,0,0))
		self:TakeDamage(10,self,self)
	else
		VJ_EmitSound(self,"cpthazama/charger/hit/charger_smash_0" .. math.random(2,3) .. ".wav",75)
		self.IsPummelling = true
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnRemove()
	if IsValid(self.GrabbedEntity) then
		-- self.GrabbedEntity:Fire("","",0)
		self.GrabbedEntity:SetPos(self.GrabbedEntity:GetPos() +Vector(0,0,self.GrabbedEntity:OBBMaxs().z /2))
		-- self.GrabbedEntity:SetParent(NULL)
		if self.GrabbedEntity:IsPlayer() then
			self.GrabbedEntity:SetMoveType(MOVETYPE_WALK)
			net.Start("vj_l4d2_charger_music")
				net.WriteBool(true)
				net.WriteEntity(self.GrabbedEntity)
			net.Send(self.GrabbedEntity)
		end
		-- self.GrabbedEntity:SetAngles(self.OldAngles)
		self.GrabbedEntity.VJ_L4D2_ChargerPummeled = false
		self.GrabbedEntity = NULL
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Charge()
	if IsValid(self:GetEnemy()) && IsValid(self:GetEnemy():GetNW2Entity("VJ_L4D2_Terror")) then return end
	if !self.IsCharging && !self.IsPummelling && CurTime() > self:GetNW2Float("NextSpecialT") then
		self:FaceCertainEntity(self:GetEnemy(),true)
		self.IsCharging = true
		self:CapabilitiesRemove(CAP_MOVE_JUMP)
		self.HasMeleeAttack = false
		self.TimeToStopCharging = CurTime() +4
		self.AnimTbl_Run = {ACT_RUN_AIM_RELAXED}
		self:SetNW2Float("NextSpecialT",CurTime() +30)
		VJ_CreateSound(self,"cpthazama/charger/voice/attack/charger_charge_0" .. math.random(1,2) .. ".wav",85)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	if GetConVarNumber("ai_disabled") == 1 then return end
	if self.GhostMode then
		if !self.VJ_IsBeingControlled then
			self:GhostAI()
		else
			if self:CanUnGhost() then
				if self.VJ_TheController:KeyDown(IN_ATTACK) then
					self:SetGhost(false)
				end
			end
		end
		return
	end
	self.HasMeleeAttack = self.IsPummelling == false && self.IsCharging == false
	self.DisableChasingEnemy = self.IsPummelling == true && self.IsCharging == true
	if self.IsPummelling then
		if IsValid(self.GrabbedEntity) then
			local anim = "Charger_pound"
			local tr_up = util.TraceLine({
				start = self:GetPos() +self:OBBCenter(),
				endpos = self:GetPos() +self:OBBCenter() +self:GetUp() *150,
				filter = {self,self.GrabbedEntity}
			})
			local tr_for = util.TraceLine({
				start = self:GetPos() +self:OBBCenter(),
				endpos = self:GetPos() +self:OBBCenter() +self:GetForward() *150,
				filter = {self,self.GrabbedEntity}
			})
			if tr_up.HitWorld && math.random(1,2) == 1 then
				anim = "Charger_pound_up"
			elseif tr_for.HitWorld && math.random(1,2) == 1 then
				anim = "Charger_pound_north"
			end
			if CurTime() > self.NextPummelT then
				self.LastPoundAnim = anim
				self:VJ_ACT_PLAYACTIVITY(anim,true,false,false)
				VJ_CreateSound(self,"cpthazama/charger/voice/attack/charger_pummel0" .. math.random(1,4) .. ".wav",75)
				self.NextPummelT = CurTime() +self:DecideAnimationLength(anim,false)
			end
			-- if self.GrabbedEntity:IsNPC() then
				-- self.GrabbedEntity:StopMoving()
				-- self.GrabbedEntity:SetMoveType(MOVETYPE_FLY)
				-- if self.GrabbedEntity.IsVJBaseSNPC then
					-- self.GrabbedEntity:SetState(VJ_STATE_FREEZE,10)
				-- end
			-- elseif self.GrabbedEntity:IsPlayer() then
				-- self.GrabbedEntity:SetMoveType(MOVETYPE_NONE)
			-- end
			-- self.GrabbedEntity:SetAngles(self.TargetAngles)
			-- self.GrabbedEntity:SetPos(self:GetAttachment(self:LookupAttachment("rhand")).Pos +Vector(0,0,-self.GrabbedEntity:OBBMaxs().z /2))
		else
			self.IsPummelling = false
			self:StopAttacks(true)
			self:SetNW2Float("NextSpecialT",CurTime() +10)
			self:SetState()
		end
	end
	if self.IsCharging then
		self.NextChaseTime = CurTime() +1 -- Thanks Vrej, very cool
		if CurTime() < self.TimeToStopCharging then -- Can charge
			if !IsValid(self.GrabbedEntity) then
				for _,v in pairs(ents.FindInSphere(self:GetPos() +self:GetForward() *1,80)) do
					self:CheckHit(v)
				end
			end
			-- if IsValid(self.GrabbedEntity) then
				-- self.GrabbedEntity:SetPos(self:GetPos() +self:GetForward() *50)
			-- end
			local tr = util.TraceHull({
				start = self:GetPos() +self:OBBCenter(),
				endpos = self:GetPos() +self:OBBCenter() +self:GetForward() *80,
				filter = {self,self.GrabbedEntity},
				mins = self:OBBMins(),
				maxs = self:OBBMaxs(),
			})
			local trMove = util.TraceLine({
				start = self:GetPos() +self:OBBCenter(),
				endpos = self:GetPos() +self:OBBCenter() +self:GetForward() *240,
				filter = {self,self.GrabbedEntity}
			})
			self:SetLastPosition(trMove.HitPos + trMove.HitNormal *self:OBBMaxs().y)
			self:VJ_TASK_GOTO_LASTPOS("TASK_RUN_PATH")
			if tr.Hit && tr.HitWorld then
				self:StopChargeOnHit(true)
			end
		else
			if IsValid(self.GrabbedEntity) && !self.IsPummelling then
				self.GrabbedEntity.VJ_L4D2_ChargerPummeled = false
			end
			self.IsCharging = false
			self:CapabilitiesAdd(bit.bor(CAP_MOVE_JUMP))
			self.HasMeleeAttack = true
			self:StopAttacks(true)
			self.AnimTbl_Run = {ACT_RUN}
			self:SetState()
		end
	end
	if IsValid(self:GetEnemy()) then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		if self.VJ_IsBeingControlled then
			if self.VJ_TheController:KeyDown(IN_ATTACK2) then
				self:Charge()
			end
			return
		end
		if self:Visible(enemy) && dist <= self.ChargeDistance && dist > self.MinChargeDistance && (self:GetForward():Dot((enemy:GetPos() -self:GetPos()):GetNormalized()) > math.cos(math.rad(10))) then
			self:Charge()
		end
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/