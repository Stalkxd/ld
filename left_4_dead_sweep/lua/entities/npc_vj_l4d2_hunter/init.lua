AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/hunter.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 250
ENT.MoveType = MOVETYPE_STEP
ENT.tbl_Collision = {x=16,y=16,z=65}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "ValveBiped.Bip01_Head1", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(7, 0, 2), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_Melee_01",
	"vjges_Melee_02",
	"vjges_Melee_03",
}
ENT.MeleeAttackDamage = 10
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/hunter/foot/hunter_foot_l01.wav",
	"cpthazama/hunter/foot/hunter_foot_r01.wav",
	"cpthazama/hunter/foot/hunter_foot_l02.wav",
	"cpthazama/hunter/foot/hunter_foot_r02.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/hunter/voice/idle/hunter_stalk_01.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_04.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_05.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_06.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_07.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_08.wav",
	"cpthazama/hunter/voice/idle/hunter_stalk_09.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/hunter/voice/alert/hunter_alert_01.wav",
	"cpthazama/hunter/voice/alert/hunter_alert_02.wav",
	"cpthazama/hunter/voice/alert/hunter_alert_03.wav",
	"cpthazama/hunter/voice/alert/hunter_alert_04.wav",
	"cpthazama/hunter/voice/alert/hunter_alert_05.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/hunter/voice/pain/hunter_pain_05.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_08.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_09.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_12.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_13.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_14.wav",
	"cpthazama/hunter/voice/pain/hunter_pain_15.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/hunter/voice/death/hunter_death_02.wav",
	"cpthazama/hunter/voice/death/hunter_death_04.wav",
	"cpthazama/hunter/voice/death/hunter_death_06.wav",
	"cpthazama/hunter/voice/death/hunter_death_07.wav",
	"cpthazama/hunter/voice/death/hunter_death_08.wav",
}
ENT.SoundTbl_Pounce = {
	"cpthazama/hunter/voice/attack/hunter_attackmix_01.wav",
	"cpthazama/hunter/voice/attack/hunter_attackmix_02.wav",
	"cpthazama/hunter/voice/attack/hunter_attackmix_03.wav",
	"cpthazama/hunter/voice/attack/shriek_1.wav",
}
ENT.SoundTbl_Warning = {
	"cpthazama/hunter/voice/warn/hunter_warn_10.wav",
	"cpthazama/hunter/voice/warn/hunter_warn_14.wav",
	"cpthazama/hunter/voice/warn/hunter_warn_16.wav",
	"cpthazama/hunter/voice/warn/hunter_warn_17.wav",
	"cpthazama/hunter/voice/warn/hunter_warn_18.wav",
}

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true

util.AddNetworkString("vj_l4d2_hunter_hud")
util.AddNetworkString("vj_l4d2_hunter_music")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_hunter_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_hunter_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	self.Leaping = false
	self.Crawling = false
	self.NextPinAnimationT = CurTime()
	self.PinnedEnemy = NULL // 6 dmg
	self.NextPinDamageT = CurTime() +1
	self.LastSightT = CurTime() +1
	self:SetNW2Int("NextSpecialT",CurTime() +2)
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDoKilledEnemy(argent,attacker,inflictor)
	local incap = self.PinnedEnemy
	if argent == incap then
		if argent:IsPlayer() then
			net.Start("vj_l4d2_hunter_music")
				net.WriteBool(true)
				net.WriteEntity(incap)
			net.Send(incap)
		end
		self.PinnedEnemy = NULL
		argent.VJ_L4D2_IsGrabbed = false
		self:SetState()
		self.HasMeleeAttack = true
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		self:MeleeAttackCode()
	end
	if key == "melee_pounce" then
		-- self:L4D2_CreateBloodEffects(self.PinnedEnemy,self:GetPos() +self:GetForward() *math.Rand(6,14) +self:GetUp() *math.Rand(2,6) +self:GetRight() *math.Rand(-8,8) +self:GetRight() *5)
		self:L4D2_CreateBloodEffects(self.PinnedEnemy,self:GetAttachment(self:LookupAttachment("lhand")).Pos)
		self:L4D2_CreateBloodEffects(self.PinnedEnemy,self:GetAttachment(self:LookupAttachment("rhand")).Pos)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckHit(entity)
	if self.Leaping && !IsValid(self.PinnedEnemy) then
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
function ENT:OnShoved(anim,ply)
	if IsValid(self.PinnedEnemy) then
		if anim == self.Shove_Forward then
			anim = "Melee_pounce_Knockoff_Backward"
		elseif anim == self.Shove_Backward then
			anim = "Melee_pounce_Knockoff_Forward"
		elseif anim == self.Shove_Left then
			anim = "Melee_pounce_Knockoff_R"
		elseif anim == self.Shove_Right then
			anim = "Melee_pounce_Knockoff_L"
		end
		self.PinnedEnemy.VJ_L4D2_IsGrabbed = false
		self:SetState()
		self:StopMoving()
		self:VJ_TASK_IDLE_STAND()
		self.PinnedEnemy:GetTerror().Attacker = NULL
		self.PinnedEnemy = NULL
	end
	return anim
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTouch(entity)
	if self.Leaping then
		self:CheckHit(entity)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HitEntity(ent)
	self.PinnedEnemy = ent
	if ent:IsPlayer() then
		net.Start("vj_l4d2_hunter_music")
			net.WriteBool(false)
			net.WriteEntity(ent)
		net.Send(ent)
	end
	ent.VJ_L4D2_IsGrabbed = true
	self.HasMeleeAttack = false
	local terror = ent:SetTerror(self)
	terror:PlayAnimation("idle_incap_pounced",1)
	self:SetLocalVelocity(Vector(0,0,0))
	self:StartEngineTask(ai.GetTaskID("TASK_RESET_ACTIVITY"),0)
	self:SetState(VJ_STATE_ONLY_ANIMATION_CONSTANT)
	self:StopMoving()
	self:StopMoving()
	self:ClearSchedule()
	self:SetGroundEntity(NULL)
	local tr = util.TraceLine({
		start = self:GetPos(),
		endpos = self:GetPos() +Vector(0,0,-150),
		filter = {ent,self}
	})
	if tr.Hit then self:SetPos(tr.HitPos) end
	ent:EmitSound("cpthazama/hunter/hit/tackled_1.wav",85)

	if ent:IsNPC() then
		ent:StopMoving()
		if ent.L4D2_OnHuntered then ent:L4D2_OnHuntered(self) end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OverrideIncapPos(ent)
	-- if ent:GetAnimation() != "idle_incap_pounced" then
		-- ent:PlayAnimation("idle_incap_pounced")
	-- end
	-- ent:SetCycle(self:GetCycle() *3)
	ent:SetPos(self:GetPos())
	local ang = self:GetAngles()
	ang.y = ang.y +180
	ent:SetAngles(ang)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Leap(ent)
	if self.Leaping then return end
	if IsValid(self:GetEnemy()) && IsValid(self:GetEnemy():GetNW2Entity("VJ_L4D2_Terror")) then return end
	VJ_CreateSound(self,self.SoundTbl_Pounce,85)
	self.JumpLegalLandingTime = 0
	self:FaceCertainEntity(ent,true)
	ParticleEffect("hunter_leap_dust",self:GetPos(),self:GetAngles())
	self:SetGroundEntity(NULL)
	self:SetLocalVelocity(((self:GetEnemy():GetPos() +self:GetEnemy():OBBCenter()) -(self:GetPos() +self:OBBCenter())):GetNormal() *1000 +self:GetUp() *250)
	self.Leaping = true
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
	local incap = self.PinnedEnemy
	self.DisableChasingEnemy = IsValid(incap)
	self.HasIdleSounds = self.Crawling
	if self.Leaping then
		self.HasMeleeAttack = false
		self:SetNW2Int("NextSpecialT",CurTime() +2)
		if self:IsOnGround() then
			self.Leaping = false
			self.HasMeleeAttack = true
			if self:GetActivity() == ACT_JUMP then
				self:StartEngineTask(ai.GetTaskID("TASK_RESET_ACTIVITY"),0)
			end
			self:VJ_TASK_IDLE_STAND()
		else
			if self:GetActivity() != ACT_JUMP && !IsValid(incap) then
				self:StartEngineTask(ai.GetTaskID("TASK_SET_ACTIVITY"),ACT_JUMP)
				self:MaintainActivity()
			end
			self:FaceCertainEntity(self:GetEnemy(),true)
		end
		if IsValid(incap) then
			self:SetNW2Int("NextSpecialT",CurTime() +20)
		else
			for _,v in pairs(ents.FindInSphere(self:GetPos(),90)) do
				self:CheckHit(v)
			end
		end
	end
	if self:GetSequenceName(self:GetSequence()) == "Melee_Pounce" && (!IsValid(incap) or IsValid(incap) && incap:Health() <= 0) then
		self:SetState()
		self:StopMoving()
		self:VJ_TASK_IDLE_STAND()
	end
	if IsValid(incap) && incap:Health() > 0 then
		self:SetEnemy(incap)
		self.HasMeleeAttack = false
		if CurTime() > self.NextPinAnimationT then
			local anim = "Melee_Pounce"
			self:VJ_ACT_PLAYACTIVITY("vjseq_" .. anim,true,false,false)
			self.NextPinAnimationT = CurTime() +self:DecideAnimationLength(anim,false)
		end
		if CurTime() > self.NextPinDamageT then
			local dmginfo = DamageInfo()
			dmginfo:SetDamage(3)
			dmginfo:SetDamageType(DMG_SLASH)
			dmginfo:SetDamagePosition(incap:GetPos() +incap:OBBCenter())
			dmginfo:SetAttacker(self)
			dmginfo:SetInflictor(self)
			incap:TakeDamageInfo(dmginfo)
			if math.random(1,2) == 1 then
				VJ_CreateSound(self,"cpthazama/hunter/voice/attack/hunter_shred_0" .. math.random(1,9) .. ".wav",70)
			end
			self.NextPinDamageT = CurTime() +0.5
		end
	else
		self:SetState()
		self.HasMeleeAttack = true
	end
	
	local ent = self:GetEnemy()
	if IsValid(ent) && !IsValid(incap) then
		local dist = self:VJ_GetNearestPointToEntityDistance(ent)
		if self.Crawling && ent:Visible(self) && CurTime() > self.LastSightT then
			VJ_CreateSound(self,self.SoundTbl_Warning,85)
			self.LastSightT = CurTime() +6
		end
		if self.VJ_IsBeingControlled then
			if self.VJ_TheController:KeyDown(IN_DUCK) then
				if !self.Crawling then
					self.Crawling = true
					self.AnimTbl_IdleStand = {ACT_CROUCH}
					self.AnimTbl_Walk = {ACT_RUN_CROUCH}
					self.AnimTbl_Run = {ACT_RUN_CROUCH}
					self:StopMoving()
				else
					self.Crawling = false
					self.AnimTbl_IdleStand = {ACT_IDLE}
					self.AnimTbl_Walk = {ACT_WALK}
					self.AnimTbl_Run = {ACT_RUN}
				end
			end
			if self.VJ_TheController:KeyDown(IN_ATTACK2) then
				if self.Crawling then
					if CurTime() > self:GetNW2Int("NextSpecialT") then
						self:Leap(ent)
					end
				end
			end
		else
			if dist <= 950 then
				if !self.Crawling then
					self.Crawling = true
					self.AnimTbl_IdleStand = {ACT_CROUCH}
					self.AnimTbl_Walk = {ACT_RUN_CROUCH}
					self.AnimTbl_Run = {ACT_RUN_CROUCH}
					self:StopMoving()
				end
				if self.Crawling then
					if dist <= 800 && ent:Visible(self) && CurTime() > self:GetNW2Int("NextSpecialT") then
						self:Leap(ent)
					end
				end
			else
				if self.Crawling then
					self.Crawling = false
					self.AnimTbl_IdleStand = {ACT_IDLE}
					self.AnimTbl_Walk = {ACT_WALK}
					self.AnimTbl_Run = {ACT_RUN}
				end
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnRemove()
	local incap = self.PinnedEnemy
	if IsValid(incap) then
		if incap:IsPlayer() then
			net.Start("vj_l4d2_hunter_music")
				net.WriteBool(true)
				net.WriteEntity(incap)
			net.Send(incap)
		end
		incap.VJ_L4D2_IsGrabbed = false
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/