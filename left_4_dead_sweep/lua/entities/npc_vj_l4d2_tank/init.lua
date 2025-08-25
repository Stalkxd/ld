AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/hulk.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 6000
ENT.tbl_Collision = {x=20,y=20,z=90}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.PoseParameterLooking_Names = {pitch={"body_pitch"},yaw={"body_yaw"},roll={}}
ENT.BloodColor = "Red"

ENT.VJC_Data = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "ValveBiped.Bip01_Head", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(10, 0, 2), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_Attack_Moving",
}
ENT.MeleeAttackDamage = 45
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_CRUSH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.HasMeleeAttackKnockBack = true -- If true, it will cause a knockback to its enemy
ENT.MeleeAttackKnockBack_Forward1 = 700 -- How far it will push you forward | First in math.random
ENT.MeleeAttackKnockBack_Forward2 = 950 -- How far it will push you forward | Second in math.random
ENT.MeleeAttackKnockBack_Up1 = 200 -- How far it will push you up | First in math.random
ENT.MeleeAttackKnockBack_Up2 = 250 -- How far it will push you up | Second in math.random

ENT.HasRangeAttack = true
ENT.RangeAttackEntityToSpawn = "obj_vj_l4d_debris"
ENT.AnimTbl_RangeAttack = {"Throw","Throw_02","Throw_03","Throw_04"}
ENT.RangeDistance = 2000
ENT.RangeToMeleeDistance = 500
ENT.TimeUntilRangeAttackProjectileRelease = false
ENT.RangeUseAttachmentForPos = true
ENT.RangeUseAttachmentForPosID = "debris"

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = {"Death"}

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/tank/footsteps/tank/walk/tank_walk01.wav",
	"cpthazama/tank/footsteps/tank/walk/tank_walk02.wav",
	"cpthazama/tank/footsteps/tank/walk/tank_walk03.wav",
	"cpthazama/tank/footsteps/tank/walk/tank_walk04.wav",
	"cpthazama/tank/footsteps/tank/walk/tank_walk05.wav",
	"cpthazama/tank/footsteps/tank/walk/tank_walk06.wav",
}
ENT.SoundTbl_Idle = {
	"cpthazama/tank/voice/idle/tank_breathe_01.wav",
	"cpthazama/tank/voice/idle/tank_breathe_02.wav",
	"cpthazama/tank/voice/idle/tank_breathe_03.wav",
	"cpthazama/tank/voice/idle/tank_breathe_04.wav",
	"cpthazama/tank/voice/idle/tank_breathe_05.wav",
	"cpthazama/tank/voice/idle/tank_breathe_06.wav",
	"cpthazama/tank/voice/idle/tank_breathe_07.wav",
	"cpthazama/tank/voice/idle/tank_breathe_08.wav",
	"cpthazama/tank/voice/idle/tank_growl_01.wav",
	"cpthazama/tank/voice/idle/tank_growl_02.wav",
	"cpthazama/tank/voice/idle/tank_growl_03.wav",
	"cpthazama/tank/voice/idle/tank_growl_04.wav",
	"cpthazama/tank/voice/idle/tank_growl_05.wav",
	"cpthazama/tank/voice/idle/tank_growl_06.wav",
	"cpthazama/tank/voice/idle/tank_growl_07.wav",
	"cpthazama/tank/voice/idle/tank_voice_01.wav",
	"cpthazama/tank/voice/idle/tank_voice_02.wav",
	"cpthazama/tank/voice/idle/tank_voice_03.wav",
	"cpthazama/tank/voice/idle/tank_voice_04.wav",
	"cpthazama/tank/voice/idle/tank_voice_05.wav",
	"cpthazama/tank/voice/idle/tank_voice_06.wav",
	"cpthazama/tank/voice/idle/tank_voice_07.wav",
	"cpthazama/tank/voice/idle/tank_voice_08.wav",
	"cpthazama/tank/voice/idle/tank_voice_09.wav",
}
ENT.SoundTbl_Alert = {
	"cpthazama/tank/voice/yell/tank_yell_01.wav",
	"cpthazama/tank/voice/yell/tank_yell_02.wav",
	"cpthazama/tank/voice/yell/tank_yell_03.wav",
	"cpthazama/tank/voice/yell/tank_yell_04.wav",
	"cpthazama/tank/voice/yell/tank_yell_05.wav",
	"cpthazama/tank/voice/yell/tank_yell_06.wav",
	"cpthazama/tank/voice/yell/tank_yell_07.wav",
	"cpthazama/tank/voice/yell/tank_yell_08.wav",
	"cpthazama/tank/voice/yell/tank_yell_09.wav",
	"cpthazama/tank/voice/yell/tank_yell_10.wav",
	"cpthazama/tank/voice/yell/tank_yell_11.wav",
	"cpthazama/tank/voice/yell/tank_yell_12.wav",
}
ENT.SoundTbl_BeforeRangeAttack = {"cpthazama/tank/attack/rip_up_rock_1.wav"}
ENT.SoundTbl_RangeAttack = {
	"cpthazama/tank/voice/yell/tank_throw_01.wav",
	"cpthazama/tank/voice/yell/tank_throw_02.wav",
	"cpthazama/tank/voice/yell/tank_throw_03.wav",
	"cpthazama/tank/voice/yell/tank_throw_04.wav",
	"cpthazama/tank/voice/yell/tank_throw_05.wav",
	"cpthazama/tank/voice/yell/tank_throw_06.wav",
	"cpthazama/tank/voice/yell/tank_throw_07.wav",
	"cpthazama/tank/voice/yell/tank_throw_08.wav",
	"cpthazama/tank/voice/yell/tank_throw_09.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"cpthazama/tank/voice/attack/tank_attack_01.wav",
	"cpthazama/tank/voice/attack/tank_attack_02.wav",
	"cpthazama/tank/voice/attack/tank_attack_03.wav",
	"cpthazama/tank/voice/attack/tank_attack_04.wav",
	"cpthazama/tank/voice/attack/tank_attack_05.wav",
	"cpthazama/tank/voice/attack/tank_attack_06.wav",
	"cpthazama/tank/voice/attack/tank_attack_07.wav",
	"cpthazama/tank/voice/attack/tank_attack_08.wav",
	"cpthazama/tank/voice/attack/tank_attack_09.wav",
	"cpthazama/tank/voice/attack/tank_attack_10.wav",
}
ENT.SoundTbl_MeleeAttack = {"cpthazama/tank/hit/hulk_punch_1.wav"}
ENT.SoundTbl_Pain = {
	"cpthazama/tank/voice/pain/tank_pain_01.wav",
	"cpthazama/tank/voice/pain/tank_pain_02.wav",
	"cpthazama/tank/voice/pain/tank_pain_03.wav",
	"cpthazama/tank/voice/pain/tank_pain_04.wav",
	"cpthazama/tank/voice/pain/tank_pain_05.wav",
	"cpthazama/tank/voice/pain/tank_pain_06.wav",
	"cpthazama/tank/voice/pain/tank_pain_07.wav",
	"cpthazama/tank/voice/pain/tank_pain_08.wav",
	"cpthazama/tank/voice/pain/tank_pain_09.wav",
	"cpthazama/tank/voice/pain/tank_pain_10.wav",
}
ENT.SoundTbl_Death = {
	"cpthazama/tank/voice/die/tank_death_01.wav",
	"cpthazama/tank/voice/die/tank_death_02.wav",
	"cpthazama/tank/voice/die/tank_death_03.wav",
	"cpthazama/tank/voice/die/tank_death_04.wav",
	"cpthazama/tank/voice/die/tank_death_05.wav",
	"cpthazama/tank/voice/die/tank_death_06.wav",
	"cpthazama/tank/voice/die/tank_death_07.wav",
}

ENT.HasWorldShakeOnMove = true -- Should the world shake when it's moving?
ENT.WorldShakeOnMoveAmplitude = 14 -- How much the screen will shake | From 1 to 16, 1 = really low 16 = really high
ENT.WorldShakeOnMoveRadius = 850 -- How far the screen shake goes, in world units
ENT.WorldShakeOnMoveDuration = 0.4 -- How long the screen shake will last, in seconds

ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true

util.AddNetworkString("vj_l4d2_tank_hud")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_tank_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_tank_hud")
			net.WriteBool(true)
			net.WriteEntity(self)
		net.Send(ply)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	self:SetCanPlayMusic(false)
	self:SetNW2Int("NextSpecialT",CurTime())
	self.DebrisModel = "models/props_debris/concrete_chunk01a.mdl"
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RangeAttackCode_GetShootPos(projectile)
	return self:CalculateProjectile("Curve", projectile:GetPos(), self:GetEnemy():GetPos() + self:GetEnemy():OBBCenter(), 3000)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetRun(a)
	if type(a) == "string" then
		a = VJ_SequenceToActivity(self,a)
	end
	self.AnimTbl_Run = {a}
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAcceptInput(key,activator,caller,data)
	if key == "step" then
		self:FootStepSoundCode()
	end
	if key == "melee" then
		self:MeleeAttackCode()
	end
	if key == "throw" then
		local r = math.random(1,3)
		self.DebrisModel = r == 1 && "models/props_debris/concrete_chunk01a.mdl" or r == 2 && "models/props_debris/concrete_chunk01b.mdl" or "models/props_debris/concrete_chunk01c.mdl"
		local debris = ents.Create("prop_vj_animatable")
		debris:SetModel(self.DebrisModel)
		debris:SetPos(self:GetAttachment(self:LookupAttachment("debris")).Pos)
		debris:SetAngles(self:GetAttachment(self:LookupAttachment("debris")).Ang)
		debris:SetParent(self)
		debris:Spawn()
		debris:Fire("SetParentAttachment","debris",0)
		self:DeleteOnRemove(debris)
		self.Debris = debris
		ParticleEffect("tank_ground_pound",debris:GetPos(),Angle(0,0,0))
	end
	if key == "throw_end" then
		self:RangeAttackCode()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomRangeAttackCode_BeforeProjectileSpawn(TheProjectile)
	TheProjectile:SetModel(self.DebrisModel)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomRangeAttackCode_AfterProjectileSpawn(TheProjectile)
	SafeRemoveEntity(self.Debris)
	self:SetNW2Int("NextSpecialT",CurTime() +15)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	if GetConVarNumber("ai_disabled") == 1 then return end
	self.IsAbleToRangeAttack = CurTime() > self:GetNW2Int("NextSpecialT")
	if !VJ_HasValue(self.AnimTbl_RangeAttack,self:GetSequenceName(self:GetSequence())) && IsValid(self.Debris) then
		self.Debris:Remove()
	end
	if IsValid(self:GetEnemy()) then
		if self:GetCanPlayMusic() == false then
			self:SetCanPlayMusic(true)
		end
		-- enemy = self:GetEnemy()
		-- dist = self:VJ_GetNearestPointToEntityDistance(enemy)
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/