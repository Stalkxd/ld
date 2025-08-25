AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/props_debris/concrete_chunk01a.mdl","models/props_debris/concrete_chunk01b.mdl","models/props_debris/concrete_chunk01c.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.DoesRadiusDamage = false
ENT.DoesDirectDamage = true
ENT.DirectDamage = 60
ENT.DirectDamageType = DMG_CRUSH

ENT.ShakeWorldOnDeath = true
ENT.ShakeWorldOnDeathRadius = 1250

ENT.SoundTbl_OnCollide = {"cpthazama/tank/hit/thrown_projectile_hit_01.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)
	phys:Wake()
	phys:SetMass(1)
	phys:SetBuoyancyRatio(0)
	phys:EnableDrag(false)

	-- ParticleEffect("tank_ground_pound",self:GetPos(),Angle(0,0,0))
	ParticleEffect("tank_rock_throw_ground_generic",self:GetPos(),Angle(0,0,0))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeathEffects(data,phys)
	ParticleEffect("tank_ground_pound",data.HitPos,Angle(0,0,0))
	ParticleEffect("tank_rock_throw_impact",data.HitPos,Angle(0,0,0))
	ParticleEffect("tank_rock_throw_ground_generic",data.HitPos,Angle(0,0,0))
	
	local tbl = {
		"models/props_debris/concrete_chunk02a.mdl",
		"models/props_debris/concrete_chunk03a.mdl",
		"models/props_debris/concrete_chunk04a.mdl",
		"models/props_debris/concrete_chunk05g.mdl",
		"models/props_debris/concrete_chunk08a.mdl",
		"models/props_debris/concrete_chunk09a.mdl",
	}
	for _,v in pairs(tbl) do
		-- local rand = VectorRand() *15
		-- rand.z = 5
		-- local p = ents.Create("prop_physics")
		-- p:SetModel(v)
		-- p:SetPos(data.HitPos +rand)
		-- p:SetAngles(self:GetAngles())
		-- p:Spawn()
		-- p:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
		-- p:GetPhysicsObject():SetVelocity(self:GetPhysicsObject():GetVelocity() /3)
		-- timer.Simple(15,function() SafeRemoveEntity(p) end)
		local rand = VectorRand() *15
		rand.z = 5
		local p = ents.Create("obj_vj_gib")
		p:SetModel(v)
		p:SetPos(data.HitPos +rand)
		p:SetAngles(self:GetAngles())
		p.BloodType = false
		p.CollideSound = {
			"physics/concrete/rock_impact_hard1.wav",
			"physics/concrete/rock_impact_hard2.wav",
			"physics/concrete/rock_impact_hard3.wav",
			"physics/concrete/rock_impact_hard4.wav",
			"physics/concrete/rock_impact_hard5.wav",
			"physics/concrete/rock_impact_hard6.wav"
		}
		p.Collide_Decal = ""
		p:Spawn()
		p:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
		p:GetPhysicsObject():SetVelocity(self:GetPhysicsObject():GetVelocity() /3)
		timer.Simple(15,function() SafeRemoveEntity(p) end)
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/