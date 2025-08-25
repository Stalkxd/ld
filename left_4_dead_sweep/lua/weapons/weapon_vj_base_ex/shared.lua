if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
SWEP.IsVJBaseWeapon_Ex = true
--// This is just being placed here as the VJ Base - Extension mod is not yet ready for release! \\--
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------ Core & Information-Related Variables ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_base"
SWEP.PrintName = "VJ Weapon Base"
SWEP.Author = "Cpt. Hazama + DrVrej"
SWEP.Contact = "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose = "This weapon is made for Players and NPCs"
SWEP.Instructions = "Controls are like a regular weapon."
-- SWEP.Category = "VJ Base"
-- SWEP.Spawnable = false
-- SWEP.AdminOnly = false
SWEP.HoldType = "ar2"

	--== New Content ==--
SWEP.HasViewModelPoseParameters = true
SWEP.ViewModelOffset = {
	Pos = Vector(0,0,0),
	Ang = Angle(0,0,0)
}

SWEP.SecondaryAttackMode = 2 -- 0 = None, 1 = Zoom, 2 = Melee, 3 = Custom

SWEP.ZoomPosition = {
	Pos = Vector(-2,2,-5),
	Ang = Angle(0,0,0)
}
SWEP.ZoomLevels = {
	[0] = {fov = 75, speed = 0.5},
	[1] = {fov = 40, speed = 0.5},
	[2] = {fov = 25, speed = 0.5},
	[3] = {fov = 10, speed = 0.5},
}

SWEP.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1}
SWEP.MeleeHitTime = 0.25
SWEP.MeleeHitDistance = 100
SWEP.MeleeHitRadius = 75
SWEP.MeleeAttackDamage = 10
SWEP.MeleeAttackDamageType = DMG_SLASH

SWEP.SoundTbl_MeleeAttack = {}
SWEP.SoundTbl_MeleeAttackHit = {}
SWEP.SoundTbl_MeleeAttackHitWorld = {}
SWEP.SoundTbl_MeleeAttackMiss = {}

	--== Don't touch these ==--
SWEP.MeleeAttacking = false
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:SetupDataTables()
	self:NetworkVar("Bool",0,"Zoomed")
	self:NetworkVar("Float",0,"ZoomLevel")
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:ZoomCode()
	local zoomData = self.ZoomLevels
	local oldLevel = self:GetZoomLevel()
	local calcLevel = self:GetZoomLevel() +1
	local newLevel = (calcLevel > #zoomData && 0) or calcLevel
	local newData = self.ZoomLevels[newLevel]
	self:SetZoomLevel(newLevel)
	if newLevel != 0 then
		self:GetOwner():SetFOV(newData.fov,newData.speed)
	end
	self:OnZoom(oldLevel,newLevel)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnZoom(oldLevel,newLevel) end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:GetNearestPoint(argent,SameZ)
	if !IsValid(argent) then return end
	SameZ = SameZ or false -- Should the Z of the pos be the same as the NPC's?
	local myNearestPoint = self:GetOwner():EyePos()
	local NearestPositions = {MyPosition=Vector(0,0,0), EnemyPosition=Vector(0,0,0)}
	local Pos_Enemy, Pos_Self = argent:NearestPoint(myNearestPoint + argent:OBBCenter()), self:NearestPoint(argent:GetPos() + self:OBBCenter())
	Pos_Enemy.z, Pos_Self.z = argent:GetPos().z, myNearestPoint.z
	if SameZ == true then
		Pos_Enemy = Vector(Pos_Enemy.x,Pos_Enemy.y,self:SetNearestPointToEntityPosition().z)
		Pos_Self = Vector(Pos_Self.x,Pos_Self.y,self:SetNearestPointToEntityPosition().z)
	end
	NearestPositions.MyPosition = Pos_Self
	NearestPositions.EnemyPosition = Pos_Enemy
	return NearestPositions
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:DealDamage(v)
	local applyDmg = DamageInfo()
	applyDmg:SetDamage(self.MeleeAttackDamage)
	applyDmg:SetDamageType(self.MeleeAttackDamageType)
	applyDmg:SetDamagePosition(self:GetNearestPoint(v).MyPosition)
	applyDmg:SetDamageForce(self:GetForward() *((applyDmg:GetDamage() +100) *70))
	applyDmg:SetInflictor(self)
	applyDmg:SetAttacker(self:GetOwner())
	v:TakeDamageInfo(applyDmg,self:GetOwner())
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnMeleeHit(entities,hitType,owner) end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnMeleeHit(entities)
	local owner = self:GetOwner()
	local hitType = 0
	if #entities <= 0 then
		local tr = util.TraceLine({
			start = owner:GetShootPos(),
			endpos = owner:GetShootPos() +owner:GetAimVector() *self.MeleeHitDistance,
			filter = {owner,self}
		})
		if tr.Hit then
			VJ_CreateSound(self,self.SoundTbl_MeleeAttackHitWorld,78)
			hitType = 1
		else
			VJ_CreateSound(self,self.SoundTbl_MeleeAttackMiss,70)
			hitType = 2
		end
	else
		VJ_CreateSound(self,self.SoundTbl_MeleeAttackHit,75)
		hitType = 3
	end
	self:CustomOnMeleeHit(entities,hitType,owner)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:MeleeCode()
	if self.Reloading then return end
	if self.MeleeAttacking then return end
	local owner = self:GetOwner()
	local anim = VJ_PICK(self.AnimTbl_MeleeAttack)
	local t = VJ_GetSequenceDuration(owner:GetViewModel(),anim)
	self:SendWeaponAnim(anim)
	owner:SetAnimation(PLAYER_ATTACK1)
	self:SetNextPrimaryFire(CurTime() +t)
	timer.Simple(t,function()
		if IsValid(self) then
			self.MeleeAttacking = false
			self:DoIdleAnimation()
		end
	end)
	self.MeleeAttacking = true
	if SERVER then
		timer.Simple(self.MeleeHitTime,function()
			if IsValid(self) && IsValid(self:GetOwner()) && self:GetOwner() == owner then
				local tbl = {}
				for _,v in pairs(ents.FindInSphere(owner:GetShootPos(),self.MeleeHitDistance)) do
					if v:IsNPC() && owner:Visible(v) && v != self && v != owner then
						local inCone = (owner:GetAimVector():Angle():Forward():Dot(((v:GetPos() +v:OBBCenter()) - owner:GetShootPos()):GetNormalized()) > math.cos(math.rad(self.MeleeHitRadius)))
						if inCone then
							table.insert(tbl,v)
							self:DealDamage(v)
						end
					end
				end
				self:OnMeleeHit(tbl)
			end
		end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnThink() end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomSecondaryAttack(mode) end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:SecondaryAttack()
	local mode = self.SecondaryAttackMode
	if mode == 0 then
		return false
	end
	if mode == 1 then
		self:ZoomCode()
	elseif mode == 2 then
		self:MeleeCode()
	else
		self:CustomSecondaryAttack(mode)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local moveX = 0
function SWEP:Think()
	self:RunWorldModelThink()
	self:CustomOnThink()
	self:OnThink()

	local owner = self:GetOwner()
	if owner:IsPlayer() then
		if self:GetZoomLevel() == 0 then
			owner:SetFOV(GetConVarNumber("fov_desired"),0.1)
		end
		self:SetZoomed(self:GetZoomLevel() > 0)
		self.Primary.Cone = (self:GetZoomed() && 1) or 10
		if CLIENT then
			if IsValid(owner) && IsValid(owner:GetViewModel()) && self.HasViewModelPoseParameters then
				local vm = owner:GetViewModel()
				moveX = Lerp(FrameTime() *100,moveX,owner:GetVelocity():Length() > 0 && 1 or 0)
				-- moveX = Lerp(FrameTime() *5,moveX,owner:GetVelocity():Length() > 0 && owner:GetPoseParameter("move_x") or 0)
				moveX = math.Clamp(moveX,-1,1)
				-- if moveX <= 0.25 && moveX >= -0.25 then moveX = 0 end

				vm:SetPoseParameter("ver_aims",-(owner:GetPoseParameter("aim_pitch")))
				vm:SetPoseParameter("move_x",moveX)
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
if (CLIENT) then
	function SWEP:GetViewModelPosition(pos,ang)
		if !self:GetZoomed() then
			local newPos = self.ViewModelOffset.Pos
			local newAng = self.ViewModelOffset.Ang
			if newPos != Vector(0,0,0) then pos = newPos end
			if newAng != Angle(0,0,0) then ang = newAng end
			return pos,ang
		end

		local aimPos = self.ZoomPosition.Pos
		local aimAng = self.ZoomPosition.Ang

		ang:RotateAroundAxis(ang:Right(),aimAng.x)
		ang:RotateAroundAxis(ang:Up(),aimAng.y)
		ang:RotateAroundAxis(ang:Forward(),aimAng.z)
		pos = pos +aimPos.x *ang:Right()
		pos = pos +aimPos.y *ang:Up()
		pos = pos +aimPos.z *ang:Forward()

		return pos,ang
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:DecideBulletPosition()
	local owner = self:GetOwner()
	if !IsValid(owner) then return nil end
	if !owner:IsNPC() then return owner:GetShootPos() end
	local customPos = self:CustomBulletSpawnPosition()
	if customPos != false then
		return customPos
	end
	if self.NPC_BulletSpawnAttachment != "" && self:LookupAttachment(self.NPC_BulletSpawnAttachment) != 0 && self:LookupAttachment(self.NPC_BulletSpawnAttachment) != -1 then
		hascustom = true
		return self:GetAttachment(self:LookupAttachment(self.NPC_BulletSpawnAttachment)).Pos
	end
	local getmuzzle;
	//local numattachments = self:GetAttachments()
	local numattachments = #self:GetAttachments()
	if (IsValid(self)) then
		for i = 1,numattachments do
			if self:GetAttachments()[i].name == "muzzle" then
				getmuzzle = "muzzle" break
			elseif self:GetAttachments()[i].name == "muzzleA" then
				getmuzzle = "muzzleA" break
			elseif self:GetAttachments()[i].name == "muzzle_flash" then
				getmuzzle = "muzzle_flash" break
			elseif self:GetAttachments()[i].name == "muzzle_flash1" then
				getmuzzle = "muzzle_flash1" break
			elseif self:GetAttachments()[i].name == "muzzle_flash2" then
				getmuzzle = "muzzle_flash2" break
			elseif self:GetAttachments()[i].name == "ValveBiped.muzzle" then
				getmuzzle = "ValveBiped.muzzle" break
			else
				getmuzzle = false
			end
		end
		if (getmuzzle == false) or getmuzzle == nil then
			if owner:LookupBone("ValveBiped.Bip01_R_Hand") != nil then
				return owner:GetBonePosition(owner:LookupBone("ValveBiped.Bip01_R_Hand"))
			else
				return owner:EyePos()
			end
		end
		return self:GetAttachment(self:LookupAttachment(getmuzzle)).Pos
	end
end