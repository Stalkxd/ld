AddCSLuaFile()

ENT.Base = "base_nextbot"
ENT.Spawnable = false

if (CLIENT) then
	-- local CV_LerpV = Vector(0,0,0)
	-- local CV_LerpA = Angle(0,0,0)
	-- hook.Add("CalcView","VJ_L4D2_TerrorView",function(ply,pos,angles,fov)
		-- local terror = ply:GetNW2Entity("VJ_L4D2_Terror")
		-- local enabled = IsValid(terror)
		-- if enabled then
			-- if IsValid(ply:GetViewEntity()) && ply:GetViewEntity():GetClass() == "gmod_cameraprop" then
				-- return
			-- end
			-- local body = terror:GetNW2Entity("Body")
			-- local sPos,sAng = terror:GetBonePosition(terror:LookupBone("ValveBiped.Bip01_Spine2"))
			-- sPos = sPos +Vector(0,0,25)
			-- local dist = terror && terror:OBBMaxs().z or 75
			-- local tr = util.TraceHull({
				-- start = sPos,
				-- endpos = sPos +angles:Forward() *-dist,
				-- mask = MASK_SHOT,
				-- filter = {ply,terror,body,ply:GetNW2Entity("VJ_L4D2_TerrorAttacker")},
				-- mins = Vector(-8,-8,-8),
				-- maxs = Vector(8,8,8)
			-- })
			-- pos = tr.HitPos +tr.HitNormal *5
			-- CV_LerpV = LerpVector(FrameTime() *15,CV_LerpV,pos)
			-- CV_LerpA = LerpAngle(FrameTime() *15,CV_LerpA,(sPos -pos):Angle())

			-- local view = {}
			-- view.origin = CV_LerpV
			-- view.angles = CV_LerpA
			-- view.fov = fov
			-- return view
		-- end
	-- end)
	return
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Initialize()
	-- self.Owner = Entity(1)
	self:SetModel("models/cpthazama/l4d2/shared/anim_survivor.mdl")
	self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	-- self:SetCollisionGroup(COLLISION_GROUP_PLAYER)
	-- self:SetBModel(self.Owner:GetModel(),self.Owner)
	
	self:SetHealth(999999999)

	self.VJ_L4D2_JockeyControlled = true
	self.DespawnT = CurTime() +0.2
	self.Removing = false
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
local lastAngle = Angle(0,0,0)
function ENT:Think()
	self:NextThink(CurTime())
	
	local ent = self.Owner
	if IsValid(ent) then
		local terror = self.Attacker
		if IsValid(terror) then
			-- terror:SetLocalPos(self:GetLocalPos())
			terror:SetAngles(self:GetAngles())
			terror:SetPoseParameter("jockey_x",self:GetPoseParameter("move_x"))
			terror:SetPoseParameter("lean_x",self:GetPoseParameter("move_x"))
			terror:SetPoseParameter("jockey_y",self:GetPoseParameter("move_y"))
			terror:SetPoseParameter("lean_y",self:GetPoseParameter("move_y"))
		end
		if ent:Health() <= 0 then
			if ent:IsNPC() then ent:SetMaterial("") end
			if IsValid(terror) then terror:SetParent(NULL) end
		end
		ent:SetPos(self:GetPos())
		if ent:IsPlayer() then
			lastAngle = LerpAngle(FrameTime() *1,lastAngle,(ent:GetEyeTrace().HitPos -self:GetPos()):Angle())
			-- self:SetAngles(Angle(0,angle.y,0))
			self:SetAngles(Angle(0,lastAngle.y,0))
			ent:StripWeapons()
		end
		if (!IsValid(terror) or !IsValid(ent) or ent:Health() <= 0) && CurTime() > self.DespawnT then
			if IsValid(terror) then
				terror:SetParent(NULL)
				terror:SetPos(self:GetPos())
				terror:Detach()
			end
			self:Remove()
		end
	elseif !IsValid(ent) || (IsValid(ent) && ent:Health() <= 0) then
		if !self.Removing then
			if IsValid(terror) then
				terror:SetParent(NULL)
				terror:SetPos(self:GetPos())
				terror:Detach()
			end
			self.Removing = true
			timer.Simple(0.1,function()
				SafeRemoveEntity(self)
			end)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInjured(dmginfo)
	dmginfo:SetDamage(0)
end
---------------------------------------------------------------------------------------------------------------------------------------------
local lastPos = Vector(0,0,0)
function ENT:RunBehaviour()
	if GetConVarNumber("ai_disabled") == 1 then
		coroutine.yield()
		return
	end
	while (true) do
		local ply = self.Owner
		if IsValid(ply) then
			self:StartActivity(ACT_WALK)
			local speed = ply:IsPlayer() && ply:GetWalkSpeed() or 200
			self.loco:SetDesiredSpeed(speed)
			local w = ply:IsPlayer() && ply:KeyDown(IN_FORWARD) or math.random(1,30) == 1
			local a = ply:IsPlayer() && ply:KeyDown(IN_MOVELEFT) or math.random(1,30) == 1
			local s = ply:IsPlayer() && ply:KeyDown(IN_BACK) or math.random(1,30) == 1
			local d = ply:IsPlayer() && ply:KeyDown(IN_MOVERIGHT) or math.random(1,30) == 1
			local movePos = self:GetPos()
			if w then
				movePos = movePos +self:GetForward() *speed
			end
			if a then
				movePos = movePos +self:GetRight() *-speed
			end
			if s then
				movePos = movePos +self:GetForward() *-speed
			end
			if d then
				movePos = movePos +self:GetRight() *speed
			end
			if (!w && !a && !s && !d) then
				coroutine.yield()
			end
			if movePos != self:GetPos() then
				if movePos != lastPos then
					coroutine.yield()
				end
				self:MoveToPos(movePos,{repath=0.1})
				lastPos = movePos
				-- self.loco:FaceTowards(movePos)
				-- self.loco:Approach(movePos,1)
			end
		end
		coroutine.yield()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnLeaveGround(ent)
	self.LastGroundT = CurTime() +0.5
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnLandOnGround(ent)
	self.LastGroundT = self.LastGroundT or CurTime()
	if CurTime() > self.LastGroundT then -- Fell too high...
		local dmginfo = DamageInfo()
		dmginfo:SetAttacker(Entity(0))
		dmginfo:SetInflictor(Entity(0))
		dmginfo:SetDamage(150)
		dmginfo:SetDamageType(DMG_GENERIC)
		self.Owner:TakeDamageInfo(dmginfo,self)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	local ent = self.Owner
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