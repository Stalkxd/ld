AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/spitball_large.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.DoesRadiusDamage = false -- Should it do a blast damage when it hits something?
ENT.RadiusDamageRadius = 0 -- How far the damage go? The farther away it's from its enemy, the less damage it will do | Counted in world units
ENT.RadiusDamage = 0 -- How much damage should it deal? Remember this is a radius damage, therefore it will do less damage the farther away the entity is from its enemy
ENT.RadiusDamageUseRealisticRadius = true -- Should the damage decrease the farther away the enemy is from the position that the projectile hit?
ENT.RadiusDamageType = DMG_ACID -- Damage type
ENT.SoundTbl_Idle = {"vj_acid/acid_idle1.wav"}
ENT.SoundTbl_OnCollide = {"cpthazama/spitter/spitter_miss_01.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)
	phys:Wake()
	phys:SetMass(1)
	phys:EnableGravity(true)
	phys:EnableDrag(false)
	phys:SetBuoyancyRatio(0)
	if self.Count == nil then
		self:SetCount(25)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCount(i)
	self.Count = i
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	ParticleEffectAttach("spitter_projectile",PATTACH_ABSORIGIN_FOLLOW,self,0)
	self:SetNoDraw(false)
end
---------------------------------------------------------------------------------------------------------------------------------------------
local function CreateSplashZone(pos,owner,time)
	local spawnparticle = ents.Create("info_particle_system")
	spawnparticle:SetKeyValue("effect_name","spitter_areaofdenial_base_refract")
	spawnparticle:SetPos(pos)
	spawnparticle:Spawn()
	spawnparticle:Activate()
	spawnparticle:Fire("Start","",0)
	spawnparticle:Fire("Kill","",time)
	local splash = ents.Create("prop_vj_animatable")
	splash:SetModel("models/spitball_small.mdl")
	splash:SetPos(pos)
	splash:Spawn()
	splash:SetNoDraw(true)
	splash:DrawShadow(false)
	splash:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	splash.NextDMGT = CurTime()
	splash.NextSNDT = CurTime()
	function splash:Think()
		if CurTime() > self.NextSNDT then
			sound.Play("cpthazama/spitter/swarm/spitter_acid_fadeout.wav",pos,65,100)
			self.NextSNDT = CurTime() +SoundDuration("cpthazama/spitter/swarm/spitter_acid_fadeout.wav") -0.2
		end
		if CurTime() > self.NextDMGT then
			for _,v in pairs(ents.FindInSphere(pos,60)) do
				if v:IsNPC() or v:IsPlayer() then
					if v.VJ_NPC_Class && VJ_HasValue(v.VJ_NPC_Class,"CLASS_ZOMBIE") then
						//
					else
						if !IsValid(owner) then
							owner = Entity(0)
						end
						local dmginfo = DamageInfo()
						dmginfo:SetDamage(2)
						dmginfo:SetAttacker(owner)
						dmginfo:SetInflictor(owner)
						dmginfo:SetDamageType(DMG_ACID)
						v:TakeDamageInfo(dmginfo)
						if v:IsPlayer() then
							-- v:SetNW2Bool("VJ_L4D2_SpitterMusic",true)
							if v.VJ_L4D2_SpitterTheme == nil then
								v.VJ_L4D2_SpitterTheme = CreateSound(v,"cpthazama/music/special_spitter.wav")
								v.VJ_L4D2_SpitterTheme:SetSoundLevel(45)
								v.VJ_L4D2_SpitterTheme:Play()
								local time = SoundDuration("cpthazama/music/special_spitter.wav") /2
								timer.Simple(time -3,function()
									if IsValid(v) then
										v.VJ_L4D2_SpitterTheme:FadeOut(3)
									end
								end)
								timer.Simple(time +0.1,function()
									if IsValid(v) then
										v.VJ_L4D2_SpitterTheme = nil
									end
								end)
							end
						end
					end
				end
			end
			self.NextDMGT = CurTime() +0.5
		end
	end
	timer.Simple(time,function()
		if IsValid(splash) then
			splash:Remove()
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeathEffects(data,phys)
	ParticleEffect("spitter_projectile_explode",self:GetPos(),Angle(0,0,0),nil)
	local tr = util.TraceHull({
		start = data.HitPos,
		endpos = self:GetPos() -Vector(0,0,300),
		-- mask = CONTENTS_SOLID,
		filter = {self,data.HitEntity},
		mins = Vector(-8,-8,0),
		maxs = Vector(8,8,8)
	})
	local owner = self:GetOwner()
	if tr.Hit then
		ParticleEffect("spitter_areaofdenial",tr.HitPos,Angle(0,0,0),nil)
		for i = 1,self.Count do
			local dDist = 80 +(i *10)
			local pos = tr.HitPos
			timer.Simple(i *0.2,function()
				local pPos = pos +Vector(math.Rand(-dDist /2,dDist /2),math.Rand(-dDist /2,dDist /2),0)
				local tr = util.TraceLine({
					start = pPos,
					endpos = pPos +Vector(0,0,-100),
					-- mask = CONTENTS_SOLID,
					filter = {self,data.HitEntity}
				})
				if tr.Hit then
					CreateSplashZone(tr.HitPos,owner,math.Rand(8,10))
				end
			end)
		end
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/