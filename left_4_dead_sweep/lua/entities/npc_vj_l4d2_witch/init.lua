AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/cpthazama/l4d2/witch.mdl"} -- Leave empty if using more than one model
ENT.StartHealth = 1000
ENT.AwarenessDistance = 275
ENT.SightAngle = 180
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
    FirstP_Offset = Vector(8.5, 0, 1), -- The offset for the controller when the camera is in first person
}

ENT.AnimTbl_MeleeAttack = {
	"vjges_MovingMelee_01",
	"vjges_MovingMelee_02"
}
ENT.MeleeAttackDamage = 45
ENT.MeleeAttackDistance = 70
ENT.MeleeAttackDamageDistance = 100
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamageType = DMG_SLASH
ENT.MeleeAttackAnimationAllowOtherTasks = true

ENT.RunAwayOnUnknownDamage = false
ENT.DisableFootStepSoundTimer = true

ENT.HasDeathAnimation = true
-- ENT.AnimTbl_Death = {"Death_02","DeathRunning_10"}

-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {
	"cpthazama/footsteps/witch/run/concrete1.wav",
	"cpthazama/footsteps/witch/run/concrete2.wav",
	"cpthazama/footsteps/witch/run/concrete3.wav",
	"cpthazama/footsteps/witch/run/concrete4.wav",
}
ENT.SoundTbl_BeforeMeleeAttack = {"cpthazama/witch/voice/attack/female_shriek_1.wav","cpthazama/witch/voice/attack/female_shriek_2.wav"}
ENT.SoundTbl_Pain = {"cpthazama/witch/voice/pain/witch_pain_1.wav","cpthazama/witch/voice/pain/witch_pain_2.wav","cpthazama/witch/voice/pain/witch_pain_3.wav"}
ENT.SoundTbl_Death = {
	"cpthazama/witch/voice/die/female_death_1.wav",
	-- "cpthazama/witch/voice/die/headshot_death_1.wav",
	-- "cpthazama/witch/voice/die/headshot_death_2.wav",
	-- "cpthazama/witch/voice/die/headshot_death_3.wav",
}

ENT.IdleSoundChance = 1
ENT.GeneralSoundPitch1 = 100
ENT.GeneralSoundPitch2 = 100
ENT.DisableFootStepSoundTimer = true

IDLE = ACT_IDLE_STIMULATED
IDLE_UPSET = "Agitated"
IDLE_ANGRY = "Agitated_02"
IDLE_FIRE = "Run_OnFire"
IDLE_RETREAT = "Idle_Pre_Retreat"
WALK = ACT_WALK
RUN = ACT_RUN
RUN_FIRE = "Run_OnFire"
ENT.Climbing = false
ENT.NextClimb = 0

util.AddNetworkString("vj_l4d2_witch_hud")
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply)
    net.Start("vj_l4d2_witch_hud")
		net.WriteBool(false)
		net.WriteEntity(self)
    net.Send(ply)

	function self.VJ_TheControllerEntity:CustomOnStopControlling()
		net.Start("vj_l4d2_witch_hud")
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
	if VJ_HasValue(self.SoundTbl_Growl,SoundFile) then
		self.GrowlT = CurTime() +SoundDuration(SoundFile) +0.5
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetRun(a)
	if type(a) == "string" then
		a = VJ_SequenceToActivity(self,a)
	end
	if self.IsRunningAway then
		a = ACT_RUN_STIMULATED
		self.AnimTbl_IdleStand = {VJ_SequenceToActivity(self,IDLE_RETREAT)}
	end
	self.AnimTbl_Walk = {a}
	self.AnimTbl_Run = {a}
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	local c = self.tbl_Collision
	self:SetCollisionBounds(Vector(c.x,c.y,c.z),Vector(-c.x,-c.y,0))
	self.IdleLoop = CreateSound(self,"cpthazama/music/special_witch_idle.wav")
	self.IdleLoop:SetSoundLevel(0.2)
	self.IdleLoopAngry = CreateSound(self,"cpthazama/music/special_witch.wav")
	self.IdleLoopAngry:SetSoundLevel(0.2)
	self.IdleLoopFire = CreateSound(self,"cpthazama/music/special_witch_fire.wav")
	self.IdleLoopFire:SetSoundLevel(0.2)
	self.CurrentTrack = 0
	self.IsSitting = false
	self.Aggro = false
	self.VJ_IsWitch = true
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangA_1"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangA_2"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangA_3"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangB_1"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangB_2"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangB_3"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangC_1"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangC_2"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_bangC_3"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_RsideA_1"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_RsideA_2"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_LsideA_1"),1)
	self:ManipulateBoneJiggle(self:LookupBone("ValveBiped.jiggle_LsideA_2"),1)
	self.SoundTbl_NoAggro = {
		"cpthazama/witch/voice/idle/female_cry_1.wav",
		"cpthazama/witch/voice/idle/female_cry_2.wav",
		"cpthazama/witch/voice/idle/female_cry_3.wav",
		"cpthazama/witch/voice/idle/female_cry_4.wav",
		"cpthazama/witch/voice/idle/walking_cry_07.wav",
		"cpthazama/witch/voice/idle/walking_cry_10.wav",
		"cpthazama/witch/voice/idle/walking_cry_11.wav",
		"cpthazama/witch/voice/idle/walking_cry_12.wav"
	}
	self.LastColor = Color(255,255,255,255)
	self.AggroLevel = 0
	self.AggroTarget = NULL
	self.AggroIncrease = 0
	self.ResetAggroT = 0
	self.GrowlT = 0
	self.CanSit = false
	self.HasMeleeAttack = false
	self.IsRunningAway = false
	self.NextRunAwayT = 0
	IDLE_SIT = VJ_SequenceToActivity(self,"Idle_Sitting")
	self:SetNW2Int("NextSpecialT",CurTime() +2)
	self.SpecialTable = {}
	self.SpecialWitchTable = {}
	-- if math.random(1,3) == 1 then
		-- self.IsSitting = true
		-- self.CanSit = true
		-- self.AnimTbl_IdleStand = {IDLE_SIT}
	-- end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateSpriteTrail(call,ent,mat,color,att,sWid,eWid,trans)
	call = util.SpriteTrail(ent,att,color,false,sWid,eWid,trans,1 /(sWid +eWid) *0.5,mat)
	return call
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateEyeGlow(eColor,death)
	// red = Color(255,0,0,255)
	// yellow = Color(255,191,0,255)
	// orange = Color(255,70,0,255)
	if !death then
		local a = eColor.a
		local r = eColor.r
		local g = eColor.g
		local b = eColor.b
		if self.LastColor != eColor then
			self.LastColor = eColor
			if self.GlowLight then
				self.GlowLight:Remove()
			end
			self.GlowLight = ents.Create("light_dynamic")
			self.GlowLight:SetKeyValue("_light",r .. " " .. g .. " " .. b .. " " .. a)
			self.GlowLight:SetKeyValue("brightness",eColor == Color(255,0,0,255) && "3" or "0")
			self.GlowLight:SetKeyValue("distance","50")
			self.GlowLight:SetKeyValue("style","0")
			self.GlowLight:SetPos(self:GetPos())
			self.GlowLight:SetParent(self)
			self.GlowLight:Spawn()
			self.GlowLight:Activate()
			self.GlowLight:Fire("SetParentAttachment","forward")
			self.GlowLight:Fire("TurnOn","",0)
			self:DeleteOnRemove(self.GlowLight)
		end
		if self.P_LEye then
			self.P_LEye:Remove()
		end
		if self.P_REye then
			self.P_REye:Remove()
		end
		self.P_LEye = self:CreateSpriteTrail(self.LEye,self,"VJ_Base/sprites/vj_trial1.vmt",eColor,3,2,0.01,0.2)
		self.P_REye = self:CreateSpriteTrail(self.REye,self,"VJ_Base/sprites/vj_trial1.vmt",eColor,4,2,0.01,0.2)
	elseif death then
		if self.P_LEye then
			self.P_LEye:Remove()
		end
		if self.P_REye then
			self.P_REye:Remove()
		end
		self.P_LEye = self:CreateSpriteTrail(self.LEye,self,"VJ_Base/sprites/vj_trial1.vmt",Color(255,127,127,255),3,2,0.01,0.8)
		self.P_REye = self:CreateSpriteTrail(self.REye,self,"VJ_Base/sprites/vj_trial1.vmt",Color(255,127,127,255),4,2,0.01,0.8)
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
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:WitchSpecial()
	VJ_EmitSound(self,"cpthazama/witch/voice/attack/female_distantscream" .. math.random(1,2) .. ".wav",150,100)
	timer.Simple(1.5,function()
		if IsValid(self) then
			for _,v in pairs(ents.FindInSphere(self:GetPos(),1500)) do
				if v:IsNPC() or (v:IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 0) then
					if v == self then continue end
					if IsValid(self.VJ_TheController) && v == self.VJ_TheController then continue end
					if v:GetClass() == "obj_vj_bullseye" then continue end
					if v:IsPlayer() && !v:Alive() then continue end
					if v.VJ_IsWitch then
						table.insert(self.SpecialWitchTable,v)
					else
						if v.VJ_NPC_Class && VJ_HasValue(v.VJ_NPC_Class,"CLASS_ZOMBIE") then continue end
						table.insert(self.SpecialTable,v)
					end
				end
			end
			local target = VJ_PICK(self.SpecialTable)
			if IsValid(target) then
				for _,v in pairs(self.SpecialWitchTable) do
					if IsValid(v) && v.Aggro == false then
						v:SetWitchHunter(target)
						v:SetEnemy(target)
					end
				end
			end
			table.Empty(self.SpecialTable)
			table.Empty(self.SpecialWitchTable)
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	self:SetNW2Int("aggro",self.AggroLevel)
	self:SetNW2Bool("isaggro",self.Aggro)
	self:SetPoseParameter("move_x",1)
	if GetConVarNumber("ai_disabled") == 1 then return end
	if self.VJ_IsBeingControlled then
		if !self.Aggro && self.VJ_TheController:KeyDown(IN_ATTACK2) && CurTime() > self:GetNW2Int("NextSpecialT") then
			self:SetNW2Int("NextSpecialT",CurTime() +60)
			self:WitchSpecial()
		end
	end
	if self:IsMoving() then
		self.AnimTbl_Death = {"DeathRunning_10"}
	else
		self.AnimTbl_Death = {"Death_02"}
	end
	local enemy = NULL
	local dist = 0
	if !self.Aggro then
		self.SightDistance = self.AwarenessDistance
		if self.IsSitting then
			self.DisableWandering = true
		end
		if !self.IsRunningAway then
			self.SoundTbl_Idle = self.SoundTbl_NoAggro
		else
			self.SoundTbl_Idle = {
				"cpthazama/witch/voice/retreat/horrified_1.wav",
				"cpthazama/witch/voice/retreat/horrified_2.wav",
				"cpthazama/witch/voice/retreat/horrified_3.wav",
				"cpthazama/witch/voice/retreat/horrified_4.wav",
			}
		end
	end
	if self.Aggro then
		self.SoundTbl_Idle = {}
		self.IsSitting = false
		self.SightDistance = 10000
		self.DisableChasingEnemy = false
		local ent = self:GetEnemy()
		if IsValid(ent) && (ent:Health() <= 0 || ent:IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 1) then
			self:ResetAI()
		end
	end
	if self:IsOnFire() then
		self.IsSitting = false
	end
	local aLevel = self.AggroLevel
	if aLevel == 0 then
		self:CreateEyeGlow(Color(255,191,0,255))
		if self:IsOnFire() then
			self.AnimTbl_IdleStand = {IDLE_FIRE}
			self:SetRun(RUN_FIRE)
		else
			if self.IsSitting then
				self.AnimTbl_IdleStand = {IDLE_SIT}
			else
				self.AnimTbl_IdleStand = {IDLE}
			end
			self:SetRun(ACT_WALK)
		end
		self.SoundTbl_Growl = {"cpthazama/witch/voice/mad/female_ls_b_attackgrunt16.wav","cpthazama/witch/voice/mad/female_ls_b_surprised01.wav"}
	elseif aLevel == 1 then
		self:CreateEyeGlow(Color(255,70,0,255))
		if self:IsOnFire() then
			self.AnimTbl_IdleStand = {IDLE_FIRE}
			self:SetRun(RUN_FIRE)
		else
			if self.IsSitting then
				self.AnimTbl_IdleStand = {IDLE_UPSET}
			else
				self.AnimTbl_IdleStand = {ACT_IDLE}
			end
			self:SetRun(ACT_WALK)
		end
		self.SoundTbl_Growl = {"cpthazama/witch/voice/mad/zombiefemale_growl1.wav","cpthazama/witch/voice/mad/zombiefemale_growl2.wav"}
	else
		self:CreateEyeGlow(Color(255,0,0,255))
		if self:IsOnFire() then
			self.AnimTbl_IdleStand = {IDLE_FIRE}
			self:SetRun(RUN_FIRE)
		else
			self.AnimTbl_IdleStand = {IDLE_ANGRY}
			if self.Aggro then
				self:SetRun(RUN)
			else
				self:SetRun(ACT_WALK)
			end
		end
		self.SoundTbl_Growl = {"cpthazama/witch/voice/mad/female_ls_d_madscream01.wav","cpthazama/witch/voice/mad/female_ls_d_madscream02.wav","cpthazama/witch/voice/mad/female_ls_d_madscream03.wav"}
	end
	if self.AggroIncrease > 0 then
		if !self.Aggro && CurTime() > self.ResetAggroT then
			self.AggroIncrease = 0
			self.AggroLevel = 0
		end
		if CurTime() > self.GrowlT && !self.Aggro then
			VJ_CreateSound(self,self.SoundTbl_Growl,75,100)
		end
	end
	if !self.Aggro then
		self.DisableChasingEnemy = true
		self.HasMeleeAttack = false
	else
		self.DisableChasingEnemy = false
		self.HasMeleeAttack = true
		if IsValid(self.AggroTarget) then
			self:SetEnemy(self.AggroTarget)
		else
			if !self.IsRunningAway then
				self:ResetAI()
			end
		end
	end
	if IsValid(self:GetEnemy()) then
		enemy = self:GetEnemy()
		dist = self:VJ_GetNearestPointToEntityDistance(enemy)
		if enemy:GetClass() == "obj_vj_bullseye" then return end
		if !self.Aggro then
			if !self.IsRunningAway && dist <= self.AwarenessDistance then
				self.AggroIncrease = self.AggroIncrease +1
				self.ResetAggroT = CurTime() +5
				local l = self.AggroIncrease
				if l > 9 && l < 40 then
					self.AggroLevel = 1
				elseif l >= 40 && l < 69 then
					self.AggroLevel = 2
				elseif l >= 70 then
					self:SetWitchHunter(enemy)
				end
			end
		else
			-- if self.Dead == false && self.Climbing == false && CurTime() > self.NextClimb then
				-- local anim = false
				-- local finalpos = self:GetPos()
				-- local tr5 = util.TraceLine({start = self:GetPos() + self:GetUp()*144, endpos = self:GetPos() + self:GetUp()*144 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end}) -- 144
				-- local tr4 = util.TraceLine({start = self:GetPos() + self:GetUp()*120, endpos = self:GetPos() + self:GetUp()*120 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end}) -- 120
				-- local tr3 = util.TraceLine({start = self:GetPos() + self:GetUp()*96, endpos = self:GetPos() + self:GetUp()*96 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end}) -- 96
				-- local tr2 = util.TraceLine({start = self:GetPos() + self:GetUp()*72, endpos = self:GetPos() + self:GetUp()*72 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end}) -- 72
				-- local tr1 = util.TraceLine({start = self:GetPos() + self:GetUp()*48, endpos = self:GetPos() + self:GetUp()*48 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end}) -- 48
				-- local tru = util.TraceLine({start = self:GetPos(), endpos = self:GetPos() + self:GetUp()*200, filter = self})

				-- if !IsValid(tru.Entity) then
					-- if IsValid(tr5.Entity) then
						-- local tr5b = util.TraceLine({start = self:GetPos() + self:GetUp()*160, endpos = self:GetPos() + self:GetUp()*160 + self:GetForward()*40, filter = function(ent) if (ent:GetClass() == "prop_physics") then return true end end})
						-- if !IsValid(tr5b.Entity) then
							-- anim = VJ_PICKRANDOMTABLE({"vjseq_climb144_03_inplace"})
							-- finalpos = tr5.HitPos
						-- end
					-- elseif IsValid(tr4.Entity) then
						-- anim = VJ_PICKRANDOMTABLE({"vjseq_climb120_00_inplace"})
						-- finalpos = tr4.HitPos
					-- elseif IsValid(tr3.Entity) then
						-- anim = VJ_PICKRANDOMTABLE({"vjseq_climb96_04a_inplace"})
						-- finalpos = tr3.HitPos
					-- elseif IsValid(tr2.Entity) then
						-- anim = VJ_PICKRANDOMTABLE({"vjseq_climb72_04_inplace"})
						-- finalpos = tr2.HitPos
					-- elseif IsValid(tr1.Entity) then
						-- anim = VJ_PICKRANDOMTABLE({"vjseq_climb48_01_inplace"})
						-- finalpos = tr1.HitPos
					-- end
				
					-- if anim != false then
						-- self:SetGroundEntity(NULL)
						-- self.Climbing = true
						-- self:VJ_ACT_PLAYACTIVITY(anim,true,false,true,0,{},function(vsched)
							-- vsched.RunCode_OnFinish = function()
								-- self:SetGroundEntity(NULL)
								-- self:SetPos(finalpos)
								-- self.Climbing = false
							-- end
						-- end)
					-- end
					-- self.NextClimb = CurTime() + 0.1
				-- end
			-- end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetWitchHunter(ent)
	self.AggroLevel = 3
	self.Aggro = true
	self.AggroTarget = ent
	local name = "Somebody"
	if ent:IsPlayer() then
		name = ent:Nick()
	elseif ent:IsNPC() then
		name = ent:GetName()
	end
	PrintMessage(HUD_PRINTCENTER,name .. " started the Witch!")
	self:SetRun(RUN)
	VJ_CreateSound(self,"cpthazama/witch/voice/attack/female_distantscream"..math.random(1,2)..".wav",95,100)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo,hitgroup)
	if dmginfo:GetInflictor() == self.AggroTarget then
		dmginfo:ScaleDamage(0.8)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTakeDamage_OnBleed(dmginfo,hitgroup)
	local ent = false
	if dmginfo:GetInflictor():IsNPC() or (dmginfo:GetInflictor():IsPlayer() && GetConVarNumber("ai_ignoreplayers") == 0) then
		ent = dmginfo:GetInflictor()
	end
	if ent && !self.Aggro then self:SetWitchHunter(ent) end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetAI()
	self.Aggro = false
	self.AggroTarget = NULL
	self:SetEnemy(NULL)
	self:SetLastPosition(self:GetPos())
	self.AggroLevel = 0
	self.AggroIncrease = 0
	if self.CanSit then
		self.IsSitting = true
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnKilledHunter(ent)
	self.IsRunningAway = true
	self:ResetAI()
	if CurTime() > self.NextRunAwayT then
		self:VJ_TASK_COVER_FROM_ENEMY("TASK_RUN_PATH")
		VJ_CreateSound(self,"cpthazama/witch/voice/retreat/horrified_"..math.random(1,4)..".wav",75,100)
		self.NextRunAwayT = CurTime() +3
	end
	timer.Simple(10,function()
		if IsValid(self) then
			self.IsRunningAway = false
			self:ResetAI()
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDoKilledEnemy(argent,attacker,inflictor)
	if attacker == self && argent == self.AggroTarget then
		self:OnKilledHunter(argent)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDeath()
	self:CreateEyeGlow(Color(255,0,0,255),true)
end
/*-----------------------------------------------
	*** Copyright (c) 2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/