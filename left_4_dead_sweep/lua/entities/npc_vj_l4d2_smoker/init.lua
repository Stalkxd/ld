AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/smoker.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 250
ENT.PullPower = 150
ENT.PullPowerNPC = 200
ENT.PullOrigin = 10 -- Obsolete
ENT.MoveType = MOVETYPE_STEP
ENT.tbl_Collision = {x=16,y=16,z=78}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "ValveBiped.Bip01_Head1", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(3, 0, 2), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_Melee_02",
	"vjges_Melee_03"
}
ENT.MeleeAttackDamage = 5
ENT.MeleeAttackDistance = 60
ENT.MeleeAttackDamageDistance = 85
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_Warn = {
	"cpthazama/smoker/voice/warn/smoker_warn_04.wav",
	"cpthazama/smoker/voice/warn/smoker_warn_05.wav",
	"cpthazama/smoker/voice/warn/smoker_warn_06.wav",
}
ENT.SoundTbl_WarnOriginal = {
	"cpthazama/smoker/voice/warn/smoker_warn_01.wav",
	"cpthazama/smoker/voice/warn/smoker_warn_03.wav",
}
ENT.SoundTbl_FootStep = {
	"cpthazama/footsteps/infected/run/tile1.wav",
	"cpthazama/footsteps/infected/run/tile2.wav",
	"cpthazama/footsteps/infected/run/tile3.wav",
	"cpthazama/footsteps/infected/run/tile4.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/smoker/voice/idle/smoker_lurk_01.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_03.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_04.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_06.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_08.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_09.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_10.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_11.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_12.wav",
	"cpthazama/smoker/voice/idle/smoker_lurk_13.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/smoker/voice/alert/smoker_alert_01.wav",
	"cpthazama/smoker/voice/alert/smoker_alert_02.wav",
	"cpthazama/smoker/voice/alert/smoker_alert_03.wav",
	"cpthazama/smoker/voice/alert/smoker_alert_04.wav",
	"cpthazama/smoker/voice/alert/smoker_alert_05.wav",
	"cpthazama/smoker/voice/alert/smoker_alert_06.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_01.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_02.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_07.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_08.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_09.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_10.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_11.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_12.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_13.wav",
	"cpthazama/smoker/voice/idle/smoker_spotprey_14.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"cpthazama/smoker/voice/attack/smoker_attack_01.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_02.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_03.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_04.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_05.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_06.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_07.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_08.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_09.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_10.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_11.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/smoker/voice/pain/smoker_pain_02.wav",
	"cpthazama/smoker/voice/pain/smoker_pain_03.wav",
	"cpthazama/smoker/voice/pain/smoker_pain_04.wav",
	"cpthazama/smoker/voice/pain/smoker_pain_05.wav",
	"cpthazama/smoker/voice/pain/smoker_pain_06.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_01.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_02.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_03.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_04.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_05.wav",
	"cpthazama/smoker/voice/pain/smoker_painshort_06.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/smoker/voice/attack/smoker_attack_01.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_02.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_03.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_04.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_05.wav",
	"cpthazama/smoker/voice/attack/smoker_attack_06.wav",
}

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true
ENT.TongueGroup = 2
ENT.IdleSoundChance = 1

util.AddNetworkString("vj_l4d2_smoker_hud")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_smoker_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_smoker_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnPlayCreateSound(SoundData,SoundFile)
	if VJ_HasValue(self.SoundTbl_Idle,SoundFile) then
		self.NextSoundTime_Idle1 = SoundDuration(SoundFile) +math.Rand(2,4)
		self.NextSoundTime_Idle2 = SoundDuration(SoundFile) +math.Rand(2,4)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnSpawn()
	ParticleEffectAttach("vj_l4d_smoker_spores",PATTACH_POINT_FOLLOW,self,self:LookupAttachment("origin"))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	local c = self.tbl_Collision
	self:SetCollisionBounds(Vector(c.x,c.y,c.z),Vector(-c.x,-c.y,0))
	self:SetNW2Float("NextSpecialT",CurTime() +2)
	self:SetNW2Entity("Victim",NULL)
	self:SetNW2Int("TongueLevel",0)
	self.TongueTarget = NULL
	self.FiringTongue = false
	self.UsingTongue = false
	self.TongueState = 0
	self.NextTongueDamageT = 0
	self.NextTongueMeleeDamageT = 0
	self.StartPos = self:GetPos()
	self.FinalPos = self:GetPos()
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
	-- ParticleEffectAttach("smoker_spore_trail",PATTACH_POINT_FOLLOW,self,self:LookupAttachment("origin"))
	-- ParticleEffectAttach("vj_l4d_smoker_spores",PATTACH_POINT_FOLLOW,self,self:LookupAttachment("origin"))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		self:MeleeAttackCode()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FireTongue(ent)
	local startpos = self:GetPos() +self:GetUp() *80 +self:GetForward() *15
	local endPos = ent.GetMainBone && ent:GetMainBone() or ent:GetPos()

	local tongue = EffectData()
	tongue:SetStart(startpos)
	tongue:SetOrigin(endPos)
	tongue:SetEntity(self)
	tongue:SetAttachment(3)
	util.Effect("VJ_L4D_Smoker",tongue)
	self.StartPos = startpos
	self.FinalPos = endPos
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StickEnemySounds(ent)
	local mdl = ent:GetModel()
	if ent:IsPlayer() && string.find(mdl,"/male") then
		ent:EmitSound("vo/npc/male01/no0"..math.random(1,2)..".wav",80,100)
	elseif ent:IsPlayer() && string.find(mdl,"/female") then
		ent:EmitSound("vo/npc/female01/help01.wav",80,100)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HandleTongueDamage()
	if IsValid(self.TongueTarget) then
		if self.TongueTarget:IsPlayer() then
			-- self.TongueTarget:Freeze(true)
			self.TongueTarget.VJ_L4D2_IsGrabbed = true
			-- self.TongueTarget:SetMoveType(MOVETYPE_WALK)
			-- if IsValid(self.TongueTarget:GetViewModel()) then
				-- self.TongueTarget:GetViewModel():SetNoDraw(true)
			-- end
			-- if IsValid(self.TongueTarget:GetActiveWeapon()) then
				-- self.TongueTarget:GetActiveWeapon():SetNextPrimaryFire(CurTime() +0.5)
				-- self.TongueTarget:GetActiveWeapon():SetNextSecondaryFire(CurTime() +0.5)
			-- end
		-- elseif self.TongueTarget:IsNPC() then
			-- self.TongueTarget:StopMoving()
			-- self.TongueTarget:StopMoving()
			-- self.TongueTarget:ClearSchedule()
		end
		local terror = self.TongueTargetTerror
		if !IsValid(self.Tongue) && IsValid(terror) then
			self.Tongue = ents.Create("prop_vj_animatable")
			self.Tongue:SetModel("models/cpthazama/l4d2/smoker_tongue_attach.mdl")
			self.Tongue:SetPos(terror:GetPos())
			self.Tongue:SetAngles(terror:GetAngles())
			self.Tongue:Spawn()
			self:DeleteOnRemove(self.Tongue)
			self.TongueTarget:DeleteOnRemove(self.Tongue)
			terror:DeleteOnRemove(self.Tongue)
			self.Tongue:SetParent(terror)
			self.Tongue:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
			ParticleEffectAttach("vj_l4d_smoker_spores",PATTACH_POINT_FOLLOW,self.Tongue,self.Tongue:LookupAttachment("origin"))
		else
			local state = self.TongueState
			local anim = (state == 2 && "NamVet_idle_ground_smokerchoke") or "NamVet_Idle_Tongued_Dragging_Ground"
			-- self.Tongue:SetPos(self.TongueTarget:GetPos() +Vector(0,0,10))
			if IsValid(terror) then
				self.Tongue:SetPos(terror:GetPos())
				self.Tongue:SetAngles(terror:GetAngles())
				self.Tongue:ResetSequence(anim)
			end
		end
		if self.TongueState == 1 then
			if CurTime() > self.NextTongueDamageT then
				self.TongueTarget:TakeDamage(self:VJ_GetDifficultyValue(3),self,self)
				self.NextTongueDamageT = CurTime() +1
			end
		elseif self.TongueState == 2 then
			if CurTime() > self.NextTongueMeleeDamageT then
				local ent = self.TongueTarget
				self:BeforeMeleeAttackSoundCode()
				self.TongueTarget:TakeDamage(self:VJ_GetDifficultyValue(5),self,self)
				self:L4D2_CreateBloodEffects(ent,IsValid(ent:GetTerror()) && ent:GetTerror():GetMainBone() or ent:GetPos())
				self.TongueTarget:EmitSound("cpthazama/hit/claw_hit_flesh_"..math.random(1,4)..".wav",60,100)
				self.NextTongueMeleeDamageT = CurTime() +0.5
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BeforeMeleeAttackSoundCode()
	if self.HasSounds == false or Set == nil then return end
	Type = Type or VJ_CreateSound
	local ctbl = VJ_PICK(CustomSd)
	if self.HasMeleeAttackSounds == true then
		local sdtbl = VJ_PICK(self.SoundTbl_BeforeMeleeAttack)
		if (math.random(1, self.BeforeMeleeAttackSoundChance) == 1 && sdtbl != false) or (ctbl != false) then
			if ctbl != false then sdtbl = ctbl end
			if self.IdleSounds_PlayOnAttacks == false then VJ_STOPSOUND(self.CurrentIdleSound) end -- Don't stop idle sounds if we aren't suppose to
			self.NextIdleSoundT_RegularChange = CurTime() + 1
			self.CurrentBeforeMeleeAttackSound = Type(self, sdtbl, self.BeforeMeleeAttackSoundLevel, self:VJ_DecideSoundPitch(self.BeforeMeleeAttackSoundPitch1, self.BeforeMeleeAttackSoundPitch2))
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetTongue()
	if IsValid(self.TongueTarget) then
		self.TongueState = 0
		self.TongueTarget.VJ_L4D2_Smoking = false
		if self.TongueTarget:IsPlayer() then
			self.TongueTarget.VJ_L4D2_IsGrabbed = false
		end
	end
	self.AnimTbl_IdleStand = {ACT_IDLE}
	self.TongueTarget = NULL
	if IsValid(self.Tongue) then
		self.Tongue:Remove()
	end
	self:SetBodygroup(self.TongueGroup,0)
	self.TongueState = 0
	self.UsingTongue = false
	self.FiringTongue = false
	-- local vsched = ai_vj_schedule.New("SmokerStop")
	-- vsched:EngTask("TASK_RESET_ACTIVITY",0)
	-- vsched:EngTask("TASK_STOP_MOVING",0)
	-- vsched:EngTask("TASK_STOP_MOVING",0)
	-- self:StartSchedule(vsched)
	self:EmitSound("cpthazama/smoker/miss/smoker_reeltonguein_05.wav",70,100)	
	self:SetNW2Entity("Victim",NULL)
	-- util.ParticleTracerEx("smoker_tongue_fall",self.StartPos,self.FinalPos,false,self:EntIndex(),1)
	self:StopAttacks(true)
	self.NextChaseTime = CurTime()
	self.NextIdleTime = CurTime()
	self:DoChaseAnimation()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OverrideIncapPos(ent)
	local state = self.TongueState
	local anim = (state == 2 && "Idle_Tongued_choking_ground") or "Idle_Tongued_Dragging_Ground"
	local seq = ent:GetAnimation()
	if self.TongueState == 0 then return end
	if IsValid(self.Tongue) then ent:SetCycle(self.Tongue:GetCycle()) end
	if (seq == anim && ent:GetCycle() == 1) or seq != anim then
		ent:PlayAnimation(anim)
	end
	-- ent.CanDoGetUp = state != 2
	-- local ang = self:GetAngles()
	local ang = ((ent:GetPos() +Vector(0,0,20)) -(self:GetPos() +Vector(0,0,25))):Angle()
	ent:SetAngles(ang)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoTongueAttack(enemy,dist)
	if IsValid(enemy) && IsValid(enemy:GetNW2Entity("VJ_L4D2_Terror")) then return end
	if CurTime() > self:GetNW2Float("NextSpecialT") then
		if !self.UsingTongue && !enemy.VJ_L4D2_Smoking && enemy:Visible(self) && !self.FiringTongue && dist <= 1500 then
			self.FiringTongue = true
			self:VJ_ACT_PLAYACTIVITY(ACT_IDLE_ANGRY,true,false,true)
			local tbl = self.SoundTbl_Warn
			if self.TongueGroup == 1 then
				tbl = self.SoundTbl_WarnOriginal
			end
			VJ_CreateSound(self,tbl,90,100)
			timer.Simple(1.8,function()
				if IsValid(self) then
					self:EmitSound("cpthazama/smoker/voice/attack/tongue_launch_01.wav",70,100)
					sound.Play("cpthazama/smoker/voice/attack/smoker_launchtongue_0"..math.random(1,3)..".wav",self:GetPos(),70,100)
					if IsValid(enemy) && enemy:Visible(self) then
						self.TongueTarget = enemy
						self.TongueTargetTerror = enemy:SetTerror(self)
						sound.Play("cpthazama/smoker/hit/tongue_hit_1.wav",self.TongueTarget:GetPos() +self.TongueTarget:OBBCenter(),70,100)
						self:StickEnemySounds(enemy)
						self.FiringTongue = false
						self.UsingTongue = true
						enemy.VJ_L4D2_Smoking = true
					else
						self:ResetTongue()
						self:EmitSound("cpthazama/smoker/miss/smoker_reeltonguein_05.wav",70,100)
					end
				end
			end)
			self:SetNW2Float("NextSpecialT",CurTime() +3)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnRemove() if self.UsingTongue then self:ResetTongue() end end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	if GetConVarNumber("ai_disabled") == 1 then return end
	self:SetNW2Int("TongueLevel",self.TongueState)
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
	self:HandleTongueDamage()
	if self.UsingTongue then
		self:SetNW2Float("NextSpecialT",CurTime() +15)
		self:SetBodygroup(self.TongueGroup,1)
		self.HasMeleeAttack = false
		self.DisableChasingEnemy = true
		if IsValid(self.TongueTarget) then
			self:SetNW2Entity("Victim",self.TongueTarget)
			local dist = self:VJ_GetNearestPointToEntityDistance(self.TongueTarget)
			-- if !self.TongueTarget:Visible(self) then self:ResetTongue() return end
			if self.TongueTarget.GetMainBone && !self:VisibleVec(self.TongueTarget:GetMainBone()) or !self.TongueTarget:Visible(self) then self:ResetTongue() return end
			if self.TongueTarget:Health() <= 0 then self:ResetTongue() return end
			self:FireTongue(self.TongueTargetTerror or self.TongueTarget)
			local power = self.PullPower
			-- if self.TongueTarget:IsNPC() then
				-- power = self.PullPowerNPC
				-- if self.TongueTarget:GetVelocity().z < 0 then
					-- power = power /2
				-- end
			-- else
				-- self.TongueTarget:SetGroundEntity(NULL)
					-- self.TongueTargetTerror:SetGroundEntity(NULL)
				-- end
				-- self.TongueTarget:SetVelocity((self:GetPos() -(self:GetPos() +self:GetForward() *self.PullOrigin)):GetNormalized() *power)
				-- self.TongueTarget:SetVelocity(((self:GetPos() +self:OBBCenter()) -(self.TongueTarget:GetPos() +self.TongueTarget:OBBCenter())):GetNormalized() *power)
				-- self.TongueTargetTerror:SetVelocity(((self:GetPos() +self:OBBCenter()) -(self.TongueTargetTerror:GetPos() +self.TongueTargetTerror:OBBCenter())):GetNormalized() *power)
				-- self.TongueTargetTerror:SetVelocity(self.TongueTargetTerror:GetPos() +Vector(0,0,50000))
				-- terror:SetPos(((terror:GetPos() +terror:OBBCenter()) -self:GetPos()):Angle():Forward() *1)
				-- terror:SetPos(terror:GetPos() +((terror:GetPos() +terror:OBBCenter()) +self:GetPos()):Angle():Forward() *1)
			local terror = self.TongueTargetTerror
			if IsValid(terror) then
				local distT = self:VJ_GetNearestPointToEntityDistance(terror)
				if distT > self.MeleeAttackDistance -50 then
					-- local min = terror:OBBMins()
					-- min = Vector(min.x /1.5,min.y /1.5,min.z /1.5)
					-- local max = terror:OBBMins()
					-- max = Vector(max.x /1.5,max.y /1.5,max.z /1.5)
					local dir = ((terror:GetPos() +terror:OBBCenter()) -(self:GetPos() +self:OBBCenter())):Angle():Forward()
					local tr = util.TraceHull({
						start = terror:GetPos() +terror:OBBCenter(),
						endpos = terror:GetPos() +terror:GetForward() *-2 +terror:GetUp() *10,
						-- endpos = terror:GetPos() +dir *-10,
						filter = {terror,self.TongueTarget,self.Tongue,self},
						mins = Vector(0,0,0),
						maxs = terror:OBBMaxs()
					})
					local trD = util.TraceHull({
						start = terror:GetPos(),
						endpos = terror:GetPos() -Vector(0,0,5),
						filter = {terror,self.TongueTarget,self.Tongue,self},
						mins = terror:OBBMins(),
						maxs = terror:OBBMaxs()
					})
					local movePos = terror:GetPos()
					-- if !tr.Hit then movePos = movePos +dir *-10 end
					if !tr.Hit then movePos = movePos +terror:GetForward() *-10 end
					if !trD.Hit then movePos = movePos +terror:GetUp() *math.Clamp(trD.HitPos:Distance(terror:GetPos()),0,-5) end
					if !util.IsInWorld(terror:GetMainBone()) then
						movePos = movePos +terror:GetUp() *12
					end
					terror:SetPos(movePos)
					self:VJ_ACT_PLAYACTIVITY(VJ_SequenceToActivity(self,"tongue_attack_drag_survivor_idle"),true,false,true)
					self.AnimTbl_IdleStand = {VJ_SequenceToActivity(self,"tongue_attack_drag_survivor_idle")}
					self.TongueState = 1
				else
					self.AnimTbl_IdleStand = {VJ_SequenceToActivity(self,"tongue_attack_incap_survivor_idle")}
					self:VJ_ACT_PLAYACTIVITY(VJ_SequenceToActivity(self,"tongue_attack_incap_survivor_idle"),true,false,true)
					self.TongueState = 2
				end
			else
				self:ResetTongue()
			end
		else
			self:ResetTongue()
		end
	else
		self.TongueState = 0
		self.HasMeleeAttack = true
		self.DisableChasingEnemy = false
	end
	if IsValid(self:GetEnemy()) && !self.VJ_IsBeingControlled then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		self:DoTongueAttack(enemy,dist)
	elseif self.VJ_IsBeingControlled then
		if self.VJ_TheController:KeyDown(IN_RELOAD) then
			if !self.MeleeAttacking && self.TongueState == 0 then
				self:SetGhost(true)
			end
		end
		if self.VJ_TheController:KeyDown(IN_ATTACK2) then
			local tracedata = {}
			tracedata.start = self.VJ_TheController:GetPos()
			tracedata.endpos = self.VJ_TheController:GetEyeTrace().HitPos
			tracedata.filter = {self,self.VJ_TheController,self.VJ_TheControllerEntity,self.VJ_TheControllerBullseye}
			tracedata.mins = Vector(-8,-8,-8)
			tracedata.maxs = Vector(8,8,8)
			local tr = util.TraceHull(tracedata)
			local enemy = tr.Entity
			if IsValid(enemy) then
				self:DoTongueAttack(enemy,self:VJ_GetNearestPointToEntityDistance(enemy))
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDeath_AfterCorpseSpawned(dmginfo,hitgroup,GetCorpse)
	GetCorpse:GetPhysicsObject():SetVelocity(GetCorpse:GetPhysicsObject():GetVelocity() +self:GetUp() *10000 +VectorRand() *18000)
	sound.Play("cpthazama/smoker/death/smoker_explode_0"..math.random(1,4)..".wav",self:GetPos(),100,100)
	ParticleEffect("smoker_smokecloud",self:GetPos() +self:OBBCenter(),Angle(0,0,0),nil)
	-- ParticleEffect("smoker_smokecloud_camera",self:GetPos() +self:OBBCenter(),Angle(0,0,0),nil)
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/