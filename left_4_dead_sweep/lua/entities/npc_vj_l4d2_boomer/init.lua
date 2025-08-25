AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/boomer.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 50
ENT.MoveType = MOVETYPE_STEP
ENT.tbl_Collision = {x=16,y=16,z=65}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"
ENT.DeathCorpseModel = {"models/cpthazama/l4d2/limbs/exploded_boomer.mdl"}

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
ENT.MeleeAttackDamage = 4
ENT.MeleeAttackDistance = 50
ENT.MeleeAttackDamageDistance = 68
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true
-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/footsteps/boomer/run/concrete1.wav",
	"cpthazama/footsteps/boomer/run/concrete2.wav",
	"cpthazama/footsteps/boomer/run/concrete3.wav",
	"cpthazama/footsteps/boomer/run/concrete4.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/boomer/voice/idle/male_boomer_lurk_01.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_02.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_03.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_04.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_05.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_06.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_07.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_08.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_09.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_10.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_12.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_13.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_14.wav",
	"cpthazama/boomer/voice/idle/male_boomer_lurk_15.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_05.wav",
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_07.wav",
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_09.wav",
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_10.wav",
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_11.wav",
	"cpthazama/boomer/voice/attack/male_boomer_spotprey_12.wav",
	"cpthazama/boomer/voice/attack/male_zombie10_growl1.wav",
	"cpthazama/boomer/voice/attack/male_zombie10_growl2.wav",
	"cpthazama/boomer/voice/attack/male_zombie10_growl3.wav",
	"cpthazama/boomer/voice/attack/male_zombie10_growl5.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"cpthazama/boomer/voice/action/male_zombie10_growl2.wav",
	"cpthazama/boomer/voice/action/male_zombie10_growl3.wav",
	"cpthazama/boomer/voice/action/male_zombie10_growl4.wav",
	"cpthazama/boomer/voice/action/male_zombie10_growl5.wav",
	"cpthazama/boomer/voice/action/male_zombie10_growl6.wav",
}
ENT.SoundTbl_Pain = {
	"cpthazama/boomer/voice/pain/male_boomer_pain_1.wav",
	"cpthazama/boomer/voice/pain/male_boomer_pain_2.wav",
	"cpthazama/boomer/voice/pain/male_boomer_pain_3.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_02.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_03.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_04.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_05.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_06.wav",
	"cpthazama/boomer/voice/pain/male_boomer_painshort_07.wav",
}
ENT.VomitSound = "cpthazama/boomer/vomit/attack/bv1.wav"

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true
ENT.IdleSoundChance = 1

util.AddNetworkString("vj_l4d2_boomer_hud")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_boomer_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_boomer_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnPlayCreateSound(SoundData,SoundFile)
	if VJ_HasValue(self.SoundTbl_Idle,SoundFile) then
		self.NextSoundTime_Idle1 = SoundDuration(SoundFile)
		self.NextSoundTime_Idle2 = SoundDuration(SoundFile)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	local c = self.tbl_Collision
	self:SetCollisionBounds(Vector(c.x,c.y,c.z),Vector(-c.x,-c.y,0))
	self:SetNW2Int("NextSpecialT",CurTime() +2)
	self:SetBodygroup(1,1)
	self.NextRunT = 0
	self:SetGhost(tobool(GetConVarNumber("vj_l4d_ghost")))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BoomerBile(pos,range,dontusedot)
	local tbEnts = {}
	for _,v in pairs(ents.FindInSphere(pos,range)) do
		if (v:IsNPC() && v != self) || v:IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 0 then
			local dot = (self:GetForward():Dot(((v:GetPos() +v:OBBCenter()) -self:GetPos()):GetNormalized()) > math.cos(math.rad(40)))
			if dontusedot then
				dot = true
			end
			if !dot then return end
			if v.VJ_NPC_Class && VJ_HasValue(v.VJ_NPC_Class,"CLASS_ZOMBIE") then
				//
			else
				local dmginfo = DamageInfo()
				dmginfo:SetDamage(2)
				dmginfo:SetAttacker(self)
				dmginfo:SetInflictor(self)
				dmginfo:SetDamageType(DMG_ACID)
				v:TakeDamageInfo(dmginfo)
				if !v.VJ_L4D2_BoomerBile then
					if v:IsPlayer() then v:EmitSound("cpthazama/music/special_boomer.wav",50,100) end
					table.insert(tbEnts,v)
				end
			end
		end
	end
	for i = 1,#tbEnts do
		local ent = tbEnts[i]
		ent.VJ_L4D2_BoomerBile = true
		ent:SetNW2Bool("VJ_L4D2_BoomerBile",true)
		if ent:IsPlayer() then
			ent:SetDSP(133,false)
		end
		for _, x in ipairs(ents.FindInSphere(ent:GetPos(),4000)) do
			if x:IsNPC() && string.find(x:GetClass(),"npc_vj_l4d_com_") then
				table.insert(x.VJ_AddCertainEntityAsEnemy,ent)
				x:AddEntityRelationship(ent,D_HT,99)
				x.MyEnemy = ent
				x:SetEnemy(ent)
			end
		end
		timer.Simple(10,function()
			if IsValid(ent) then
				ent.VJ_L4D2_BoomerBile = false
				ent:SetNW2Bool("VJ_L4D2_BoomerBile",false)
				if ent:IsPlayer() then
					ent:SetDSP(0,false)
				end
			end
		end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	-- print(key)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		self:MeleeAttackCode()
	end
	if key == "vomit" then
		ParticleEffectAttach("boomer_vomit",PATTACH_POINT_FOLLOW,self,self:LookupAttachment("mouth"))
		VJ_CreateSound(self,self.VomitSound,75,100)
		self:SetNW2Int("NextSpecialT",CurTime() +30)
		for i = 1,9 do
			timer.Simple(i *0.3,function()
				if IsValid(self) then
					self:BoomerBile(self:GetPos() +self:GetForward() *1,280)
				end
			end)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ControllAI()
	if self.VJ_TheController:KeyDown(IN_ATTACK2) && CurTime() > self:GetNW2Int("NextSpecialT") then
		self:VJ_ACT_PLAYACTIVITY("vjges_Vomit_Attack",false,false,true)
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
	if IsValid(self:GetEnemy()) then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		if self.VJ_IsBeingControlled then
			self:ControllAI()
			return
		end
		if CurTime() > self:GetNW2Int("NextSpecialT") then
			self.DisableChasingEnemy = false
			if dist <= 300 && self:Visible(enemy) && !self.MeleeAttacking && self.HasMeleeAttack then
				self.HasMeleeAttack = false
				timer.Simple(1.5,function()
					if IsValid(self) then
						self.HasMeleeAttack = true
					end
				end)
				self.NextRunT = CurTime() +3
				self:VJ_ACT_PLAYACTIVITY("vjges_Vomit_Attack",false,false,true)
			end
		else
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDeath_AfterCorpseSpawned(dmginfo,hitgroup,GetCorpse)
	sound.Play("cpthazama/boomer/explode/explo_medium_09.wav",self:GetPos(),100,100)
	util.ScreenShake(GetCorpse:GetPos(),14,100,1,500)
	self:BoomerBile(GetCorpse:GetPos(),400,true)
	for _,v in pairs(ents.FindInSphere(GetCorpse:GetPos(),400)) do
		if IsValid(v:GetPhysicsObject()) && v != GetCorpse then
			v:SetGroundEntity(NULL)
			v:SetVelocity(((v:GetPos() +v:OBBCenter()) -(GetCorpse:GetPos() +GetCorpse:OBBCenter())):GetNormalized() *500)
			v:GetPhysicsObject():SetVelocity(((v:GetPos() +v:OBBCenter()) -(GetCorpse:GetPos() +GetCorpse:OBBCenter())):GetNormalized() *600)
		end
	end
	ParticleEffectAttach("boomer_explode",PATTACH_POINT_FOLLOW,GetCorpse,GetCorpse:LookupAttachment("origin"))
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/