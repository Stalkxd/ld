AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/spitter.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 100
ENT.MoveType = MOVETYPE_STEP
ENT.tbl_Collision = {x=16,y=16,z=65}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "bip_head", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(5, 0, 1), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_spitter_melee_01",
	"vjges_spitter_melee_02"
}
ENT.MeleeAttackDamage = 4
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.HasRangeAttack = true -- Should the SNPC have a range attack?
ENT.AnimTbl_RangeAttack = {ACT_RANGE_ATTACK1} -- Range Attack Animations
ENT.RangeAttackEntityToSpawn = "obj_vj_l4d_spit" -- The entity that is spawned when range attacking
ENT.TimeUntilRangeAttackProjectileRelease = false
ENT.NextRangeAttackTime = 20 -- How much time until it can use a range attack?
ENT.RangeDistance = 850 -- This is how far away it can shoot
ENT.RangeToMeleeDistance = 150 -- How close does it have to be until it uses melee?
ENT.RangeUseAttachmentForPos = true -- Should the projectile spawn on a attachment?
ENT.RangeUseAttachmentForPosID = "mouth"

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true
-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/footsteps/witch/run/wood1.wav",
	"cpthazama/footsteps/witch/run/wood2.wav",
	"cpthazama/footsteps/witch/run/wood3.wav",
	"cpthazama/footsteps/witch/run/wood4.wav",
}
ENT.SoundTbl_CombatIdle = {
	"cpthazama/spitter/voice/idle/spitter_spotprey_01.wav",
	"cpthazama/spitter/voice/idle/spitter_spotprey_02.wav",
	"cpthazama/spitter/voice/idle/spitter_spotprey_03.wav",
	"cpthazama/spitter/voice/idle/spitter_spotprey_04.wav",
	"cpthazama/spitter/voice/idle/spitter_spotprey_05.wav",
	"cpthazama/spitter/voice/idle/spitter_spotprey_06.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/spitter/voice/idle/spitter_lurk_01.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_02.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_03.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_04.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_05.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_06.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_07.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_08.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_09.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_10.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_11.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_12.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_13.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_14.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_15.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_16.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_17.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_18.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_19.wav",
	"cpthazama/spitter/voice/idle/spitter_lurk_20.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/spitter/voice/alert/spitter_alert_01.wav",
	"cpthazama/spitter/voice/alert/spitter_alert_02.wav",
}
ENT.SoundTbl_BeforeRangeAttack = {
	"cpthazama/spitter/voice/warn/spitter_warn_01.wav",
	"cpthazama/spitter/voice/warn/spitter_warn_02.wav",
	"cpthazama/spitter/voice/warn/spitter_warn_03.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"cpthazama/spitter/voice/attack/spitter_attack_01.wav",
	"cpthazama/spitter/voice/attack/spitter_attack_02.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/spitter/voice/pain/spitter_pain_01.wav",
	"cpthazama/spitter/voice/pain/spitter_pain_02.wav",
	"cpthazama/spitter/voice/pain/spitter_pain_03.wav",
	"cpthazama/spitter/voice/pain/spitter_painshort_01.wav",
	"cpthazama/spitter/voice/pain/spitter_painshort_02.wav",
	"cpthazama/spitter/voice/pain/spitter_painshort_03.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/spitter/voice/die/spitter_death_01.wav",
	"cpthazama/spitter/voice/die/spitter_death_02.wav",
}

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true
ENT.IdleSoundChance = 1

util.AddNetworkString("vj_l4d2_spitter_hud")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_spitter_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_spitter_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RangeAttackCode_GetShootPos(TheProjectile)
	return self:CalculateProjectile("Line", self:GetPos(), self:GetEnemy():GetPos() + self:GetEnemy():OBBCenter(), 1300)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnPlayCreateSound(SoundData,SoundFile)
	if VJ_HasValue(self.SoundTbl_Idle,SoundFile) then
		self.NextSoundTime_Idle1 = SoundDuration(SoundFile) +math.Rand(1,2)
		self.NextSoundTime_Idle2 = SoundDuration(SoundFile) +math.Rand(1,2)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnSpawn()
	ParticleEffectAttach("spitter_drool",PATTACH_POINT_FOLLOW,self,5)
	ParticleEffectAttach("spitter_drool_foam",PATTACH_POINT_FOLLOW,self,5)
	ParticleEffectAttach("spitter_drool_droplets",PATTACH_POINT_FOLLOW,self,5)
	self.HasSlimeSpot = true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	ParticleEffectAttach("spitter_drool",PATTACH_POINT_FOLLOW,self,5)
	ParticleEffectAttach("spitter_drool_foam",PATTACH_POINT_FOLLOW,self,5)
	ParticleEffectAttach("spitter_drool_droplets",PATTACH_POINT_FOLLOW,self,5)
	self.NextRunT = 0
	self.HasSlimeSpot = true
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
	self:SetNW2Int("NextSpecialT",CurTime() +2)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		self:MeleeAttackCode()
	end
	if key == "range" then
		VJ_CreateSound(self,"cpthazama/spitter/voice/warn/spitter_spit_0"..math.random(1,2)..".wav",75,100)
		self:RangeAttackCode()
		self.RangeToMeleeDistance = 850
		timer.Simple(20,function() if IsValid(self) then self.RangeToMeleeDistance = 150 end end)
		self:SetNW2Int("NextSpecialT",CurTime() +20)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnKilled()
	local spit = ents.Create("obj_vj_l4d_spit")
	spit:SetPos(self:GetPos() +Vector(0,0,15))
	spit:Spawn()
	spit:SetCount(4)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetSlimePos()
	local pos = self:GetPos() +self:GetForward() *30
	local tr = util.TraceLine({
		start = self:GetAttachment(5).Pos,
		endpos = self:GetAttachment(5).Pos +Vector(0,0,-150),
		filter = {self}
	})
	if tr.Hit then
		pos = tr.HitPos
	end

	return pos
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
	if self.HasSlimeSpot then
		if !IsValid(self.SlimeParticle) then
			self.SlimeParticle = ents.Create("info_particle_system")
			self.SlimeParticle:SetKeyValue("effect_name","spitter_slime_spot")
			self.SlimeParticle:SetPos(self:GetSlimePos())
			self.SlimeParticle:Spawn()
			self.SlimeParticle:Activate()
			self.SlimeParticle:Fire("Start","",0)
			self.SlimeParticle:Fire("SetParent",self:GetName())
			self:DeleteOnRemove(self.SlimeParticle)
		else
			self.SlimeParticle:SetPos(self:GetSlimePos())
		end
	else
		if IsValid(self.SlimeParticle) then SafeRemoveEntity(self.SlimeParticle) end
	end
	if IsValid(self:GetEnemy()) then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		if !self.VJ_IsBeingControlled && self.RangeToMeleeDistance == 850 then
			if dist > 500 then
				if self:Visible(enemy) then
					if CurTime() > self.NextRunT then
						self:VJ_TASK_COVER_FROM_ENEMY("TASK_RUN_PATH")
						self.NextRunT = CurTime() +1
					end
				end
				self.DisableChasingEnemy = true
			else
				self.DisableChasingEnemy = false
			end
		end
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/