AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/jockey.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 350
ENT.MoveType = MOVETYPE_STEP
ENT.Stationary_UseNoneMoveType = true
ENT.tbl_Collision = {x=16,y=16,z=65}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "bip_head", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(6.5, 0, 0), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {"vjges_jockey_melee"}
ENT.MeleeAttackDamage = 12
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = 0.3
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {}
ENT.SoundTbl_Idle = {
	"cpthazama/jockey/voice/idle/jockey_recognize02.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize06.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize07.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize08.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize09.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize10.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize11.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize12.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize13.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize15.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize16.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize17.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize18.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize19.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize20.wav",
	"cpthazama/jockey/voice/idle/jockey_recognize24.wav",
}
ENT.SoundTbl_CombatIdle = {
	"cpthazama/jockey/voice/idle/jockey_lurk01.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk03.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk04.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk05.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk06.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk07.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk09.wav",
	"cpthazama/jockey/voice/idle/jockey_lurk11.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/jockey/voice/alert/jockey_02.wav",
	"cpthazama/jockey/voice/alert/jockey_04.wav",
	"cpthazama/jockey/voice/idle/jockey_spotprey_01.wav",
	"cpthazama/jockey/voice/idle/jockey_spotprey_02.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/jockey/voice/pain/jockey_pain01.wav",
	"cpthazama/jockey/voice/pain/jockey_pain02.wav",
	"cpthazama/jockey/voice/pain/jockey_pain03.wav",
	"cpthazama/jockey/voice/pain/jockey_pain04.wav",
	"cpthazama/jockey/voice/pain/jockey_pain05.wav",
	"cpthazama/jockey/voice/pain/jockey_pain06.wav",
	"cpthazama/jockey/voice/pain/jockey_pain07.wav",
	"cpthazama/jockey/voice/pain/jockey_pain08.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/jockey/voice/death/jockey_death01.wav",
	"cpthazama/jockey/voice/death/jockey_death02.wav",
	"cpthazama/jockey/voice/death/jockey_death03.wav",
	"cpthazama/jockey/voice/death/jockey_death04.wav",
	"cpthazama/jockey/voice/death/jockey_death05.wav",
	"cpthazama/jockey/voice/death/jockey_death06.wav",
}

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true

util.AddNetworkString("vj_l4d2_jockey_hud")
util.AddNetworkString("vj_l4d2_jockey_music")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
	ply:ChatPrint("Please note that the Jockey isn't meant to be controlled in Garry's Mod!")
    net.Start("vj_l4d2_jockey_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_jockey_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	self.Leaping = false
	self:SetIsAttached(false)
	self.AttachPerson = NULL
	self.NextDamageT = 0
	self.NextLP = 0
	self:SetCustomCollisionCheck(true)
	self:SetNW2Int("NextSpecialT",CurTime() +2)
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		-- self:MeleeAttackCode()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LoopSound()
	if CurTime() > self.NextLP then
		if self.CurrentLoopS then self.CurrentLoopS:Stop() end
		if self.CurrentLoopS then self.CurrentLoopS:Play() end
		self.CurrentLoopS = CreateSound(self,self.CurrentLoop)
		self.CurrentLoopS:SetSoundLevel(80)
		self.CurrentLoopS:Play()
		self.NextLP = CurTime() +SoundDuration(self.CurrentLoop)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LeapAttack()
	if IsValid(self:GetEnemy()) && IsValid(self:GetEnemy():GetNW2Entity("VJ_L4D2_Terror")) then return end
	if !self:GetIsAttached() && !self.Leaping && CurTime() > self:GetNW2Int("NextSpecialT") then
		self:VJ_ACT_PLAYACTIVITY(ACT_JUMP,true,false,true)
		self:FaceCertainEntity(self:GetEnemy(),true)
		self:LeapAttackVelocityCode(200,275,0)
		self.Leaping = true
		VJ_CreateSound(self,"cpthazama/jockey/voice/attack/jockey_loudattack01.wav",75)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LeapAttackVelocityCode(f,u,r)
	if !IsValid(self:GetEnemy()) then return end
	self:SetGroundEntity(NULL)
	self:SetLocalVelocity(((self:GetEnemy():GetPos() +self:OBBCenter()) -(self:GetPos() +self:OBBCenter())):GetNormal()*400 +self:GetForward() *f +self:GetUp() *u + self:GetRight() *r)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ControllAI()
	if self.VJ_TheController:KeyDown(IN_ATTACK2) then
		self:LeapAttack()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTouch(entity)
	-- print(entity,self:Disposition(entity))
	if entity:IsNPC() or entity:IsPlayer() then
		self:CheckHit(entity)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckHit(entity)
	if self.Leaping && !IsValid(self.AttachPerson) then
		if entity:IsNPC() or entity:IsPlayer() then
			if IsValid(entity:GetNW2Entity("VJ_L4D2_Terror")) then return end
			if !(entity:LookupBone("ValveBiped.Bip01_Pelvis") != nil) then return end
			if entity:Visible(self) then
				if entity:IsNPC() && entity:GetHullType() != HULL_HUMAN then return end
				if entity.VJ_IsHugeMonster then return end
				if self:Disposition(entity) == D_HT then
					self:Attach(entity)
				end
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	-- self:SetPoseParameter("move_x",1)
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
	if self.Leaping then
		self.HasMeleeAttack = false
		if self:IsOnGround() then
			self.Leaping = false
			self:VJ_TASK_IDLE_STAND()
			self.HasMeleeAttack = true
		else
			for _,v in pairs(ents.FindInSphere(self:GetPos(),90)) do
				self:CheckHit(v)
			end
		end
	end
	self:SetAttachPerson(self.AttachPerson)
	if IsValid(self.AttachPerson) then self:SetEnemy(self.AttachPerson) end
	if (!IsValid(self.AttachPerson) || (IsValid(self.AttachPerson) && self.AttachPerson:Health() <= 0)) && IsValid(self:GetParent()) then
		self:SetParent(NULL)
		self:Detach()
	end
	if IsValid(self.AttachPerson) && self.AttachPerson:IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 1 then
		self:Detach()
		return
	end
	if IsValid(self:GetEnemy()) then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		if self.VJ_IsBeingControlled then
			self:ControllAI()
			return
		end
		if enemy:IsPlayer() && !enemy:Alive() or (enemy:IsNPC() && enemy:GetHullType() != HULL_HUMAN) then return end
		if dist <= 210 then
			self:LeapAttack()
		end
		if dist <= 85 && !self:GetIsAttached() && self.Leaping then
			self:CheckHit(enemy)
		end
		if self:GetIsAttached() then
			if IsValid(self.AttachPerson) then
				-- if self.AttachPerson:IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 1 then
					-- self:Detach()
					-- return
				-- end
				self:LoopSound()
				self:VJ_DoSetEnemy(self.AttachPerson,false,true)
				-- self:SetPos(self.AttachPerson:GetTerror():GetPos())
				-- self:SetAngles(self.AttachPerson:GetTerror():GetAngles())
				-- self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
				-- if self.AttachPerson:IsNPC() then
					-- local dir1 = self.AttachPerson.VJ_L4D2_JockeyDir1
					-- local dir2 = self.AttachPerson.VJ_L4D2_JockeyDir2
					
				-- end
				if CurTime() > self.NextDamageT then
					self.AttachPerson:TakeDamage(4,self,self)
					self.NextDamageT = CurTime() +1
				end
				if CurTime() > self.NextIdleTime then
					self:VJ_ACT_PLAYACTIVITY("vjseq_jockey_ride",true,false,false)
				end
			else
				if !IsValid(self.AttachPerson) or self.AttachPerson:Health() <= 0 then
					self:Detach()
				end
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Attach(enemy)
	self:SetIsAttached(true)
	self.AttachPerson = enemy
	if enemy:IsPlayer() then
		enemy.VJ_L4D2_JockeyControlled = true
		enemy.VJ_L4D2_JockeyT = 0
		enemy.VJ_L4D2_JockeyDir1 = math.Rand(-enemy:GetWalkSpeed(),enemy:GetWalkSpeed())
		enemy.VJ_L4D2_JockeyDir2 = math.Rand(-enemy:GetWalkSpeed(),enemy:GetWalkSpeed())
		net.Start("vj_l4d2_jockey_music")
			net.WriteBool(false)
			net.WriteEntity(enemy)
		net.Send(enemy)
	else
		enemy.VJ_L4D2_JockeyControlled = true
		enemy.VJ_L4D2_JockeyT = 0
		enemy.VJ_L4D2_JockeyDir1 = math.Rand(-250,250)
		enemy.VJ_L4D2_JockeyDir2 = math.Rand(-250,250)
	end
	enemy:SetCustomCollisionCheck(true)
	local terror = enemy:SetTerror_Bot(self,enemy:GetPos(),enemy:GetAngles())
	terror:SetCustomCollisionCheck(true)
	terror.VJ_L4D2_JockeyControlled = true
	self:SetVelocity(Vector(0,0,0))
	self:SetLocalVelocity(Vector(0,0,0))
	-- self:DoChangeMovementType(VJ_MOVETYPE_STATIONARY)
	self:SetMoveType(MOVETYPE_NONE)
	self:SetPos(terror:GetPos())
	self:SetAngles(terror:GetAngles())
	self:SetParent(terror)
	self.HasMeleeAttack = false
	self.CurrentLoop = "cpthazama/jockey/voice/attack/jockey_attackloop0" .. math.random(1,4) .. ".wav"
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Detach()
	-- Entity(1):ChatPrint("D")
	self:SetNW2Int("NextSpecialT",CurTime() +20)
	self:SetIsAttached(false)
	if IsValid(self.AttachPerson) then
		self.AttachPerson.VJ_L4D2_JockeyControlled = false
	end
	if self.AttachPerson:IsPlayer() then
		net.Start("vj_l4d2_jockey_music")
			net.WriteBool(true)
			net.WriteEntity(self.AttachPerson)
		net.Send(self.AttachPerson)
		self.AttachPerson.VJ_L4D2_JockeyControlled = false
	end
	-- self:DoChangeMovementType(VJ_MOVETYPE_GROUND)
	self:SetMoveType(MOVETYPE_STEP)
	self:StartEngineTask(ai.GetTaskID("TASK_RESET_ACTIVITY"),0)
	self.NextIdleTime = 0
	self.AttachPerson = NULL
	self:SetAttachPerson(NULL)
	self.HasMeleeAttack = true
	self:StopAttacks(true)
	if self.CurrentLoopS then self.CurrentLoopS:Stop() end
	self.NextLP = CurTime()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDoKilledEnemy(argent,attacker,inflictor)
	if argent == self:GetAttachPerson() then
		argent.VJ_L4D2_JockeyControlled = false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnRemove()
	if self.CurrentLoopS then self.CurrentLoopS:Stop() end
	if IsValid(self.AttachPerson) then
		self.AttachPerson.VJ_L4D2_JockeyControlled = false
		if self.AttachPerson:IsPlayer() then
			net.Start("vj_l4d2_jockey_music")
				net.WriteBool(true)
				net.WriteEntity(self.AttachPerson)
			net.Send(self.AttachPerson)
		end
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/