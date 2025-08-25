if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
AddCSLuaFile("shared.lua")
include("shared.lua")
/*--------------------------------------------------
	=============== VJ Prop Animatable Entity ===============
	*** Copyright (c) 2012-2021 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to make simple props and animate them, since prop_dynamic doesn't work properly in Garry's Mod...
--------------------------------------------------*/
if !SERVER then return end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetMainBone()
	return select(1,self:GetBonePosition(self:LookupBone("ValveBiped.Bip01_Spine1")))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Initialize()
	self:SetSolid(SOLID_OBB)
	-- self:SetCollisionGroup(COLLISION_GROUP_PLAYER)
	self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	self:SetModel("models/cpthazama/l4d2/shared/anim_survivor.mdl")

	self.GettingUp = false
	self.CanDoGetUp = true
	self.GetUpAnimations = {
		"GetUpFrom_Incap",
		"GetUpFrom_Incap_04",
		"GetUpFrom_Incap_05",
		"GetUpFrom_Pounced",
		"GetUpFrom_TankPunch",
	}

	self.DespawnT = CurTime() +0.2
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetBModel(mdl,ent)
	if IsValid(self.Bonemerge) then
		self.Bonemerge:SetModel(mdl)
		self.Bonemerge:SetParent(self)
		self.Bonemerge:SetSkin(ent && ent:GetSkin() or 0)
		if ent then
			for i = 0,18 do
				self.Bonemerge:SetBodygroup(i,ent:GetBodygroup(i))
			end
		end
		return
	end
	local body = ents.Create("prop_vj_animatable")
	body:SetModel(mdl)
	body:SetPos(self:GetPos())
	body:SetAngles(self:GetAngles())
	body:AddEffects(EF_BONEMERGE)
	body:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	body:SetOwner(self)
	body:Spawn()
	body:SetParent(self)
	body:SetSkin(ent && ent:GetSkin() or 0)
	if ent then
		for i = 0,18 do
			body:SetBodygroup(i,ent:GetBodygroup(i))
		end
	end
	self:SetNW2Entity("Body",body)
	
	self.Bonemerge = body
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:NextThink(CurTime())
	
	local ent = self.Owner
	if IsValid(ent) then
		local terror = self.Attacker
		if ent:Health() <= 0 then
			if ent:IsNPC() then ent:SetMaterial("") end
			SafeRemoveEntity(self)
		end
		if terror.OverrideIncapOwnerPos then
			terror:OverrideIncapOwnerPos(self,ent)
		else
			-- ent:SetPos(self:GetPos() -(ent:OBBMaxs() /2))
			ent:SetPos(self:GetPos())
		end
		if IsValid(terror) then
			if terror.OverrideIncapPos then
				terror:OverrideIncapPos(self)
			else
				self:SetPos(terror:GetPos())
				local ang = terror:GetAngles()
				-- ang.y = ang.y /2
				ang.y = ang.y +180
				self:SetAngles(ang)
			end
		end
		if ent:IsPlayer() then
			ent:StripWeapons()
		end
		if (!IsValid(terror) or IsValid(terror) && terror.TongueState && terror.TongueState == 0) && !self.GettingUp && CurTime() > self.DespawnT then
			self:EndIncap()
		end
	else
		SafeRemoveEntity(self)
	end
	return true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:EndIncap(time)
	local t = self:PlayAnimation(VJ_PICK(self.GetUpAnimations))
	if !self.CanDoGetUp then t = 0 end
	self.GettingUp = true
	local ang = self:GetAngles()
	self:SetAngles(Angle(0,ang.y,0))
	timer.Simple(time or t,function()
		if IsValid(self) then
			self:Remove()
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	local ent = self.Owner
	if IsValid(self.Attacker) then
		self.Attacker.NextIdleTime = 0
		self.Attacker:SetState()
		self.Attacker:StopMoving()
		self.Attacker:VJ_TASK_IDLE_STAND()
	end
	if IsValid(ent) then
		if ent:IsPlayer() then
			-- ent:UnSpectate()
			-- ent:KillSilent()
			-- ent:Spawn()
			for _, v in pairs(self.SpawnData[1]) do
				ent:Give(v)
			end
			ent:SelectWeapon(self.SpawnData[2])
			ent:SetMoveType(MOVETYPE_WALK)
			ent:SetPos(self:GetPos())
			ent:SetAngles(self:GetAngles())
			local ang = ent:EyeAngles()
			ang.y = self:GetAngles().y
			ent:SetEyeAngles(ang)
			ent:SetNoDraw(false)
			ent:DrawShadow(true)
			-- ent:SetNoTarget(false)
			ent:DrawViewModel(true)
			ent:DrawWorldModel(true)
		else
			ent:SetNoDraw(false)
			ent:DrawShadow(true)
			ent:SetPos(self:GetPos() +Vector(0,0,2))
			ent:SetAngles(self:GetAngles())
			-- ent.VJ_NoTarget = false
			ent:SetMaterial("")
			ent:SetCollisionGroup(ent.VJ_LastCollision)
			if ent.SetState then
				ent:SetState()
			end
			if self.SpawnData[1] then
				ent:Give(self.SpawnData[1])
			end
		end
	end
end
/*--------------------------------------------------
	=============== VJ Prop Animatable Entity ===============
	*** Copyright (c) 2012-2021 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to make simple props and animate them, since prop_dynamic doesn't work properly in Garry's Mod...
--------------------------------------------------*/
