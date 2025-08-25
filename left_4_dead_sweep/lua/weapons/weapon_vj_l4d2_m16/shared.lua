if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_base_ex"
SWEP.PrintName = "M16A2"
SWEP.Author = "Cpt. Hazama"
SWEP.Contact = "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose = "This weapon is made for Players and NPCs"
SWEP.Instructions = "Controls are like a regular weapon."
SWEP.Spawnable = true
SWEP.Category = "VJ Base - Left 4 Dead 2"
SWEP.ViewModel = "models/cpthazama/l4d2/weapons/v_rifle.mdl"
SWEP.WorldModel = "models/cpthazama/l4d2/weapons/w_rifle_m16a2.mdl"
SWEP.HoldType = "ar2"
SWEP.Slot = 2 -- Which weapon slot you want your SWEP to be in? (1 2 3 4 5 6) 
SWEP.SlotPos = 1 -- Which part of that slot do you want the SWEP to be in? (1 2 3 4 5 6)
SWEP.BobScale = 0 -- Default is 1, The scale of the viewmodel sway
SWEP.SwayScale = 0 -- Default is 1, The scale of the viewmodel sway
SWEP.UseHands = true
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = 33 -- Damage
SWEP.Primary.ClipSize = 50 -- Max amount of bullets per clip
SWEP.Primary.Delay = 0.1 -- Time until it can shoot again
SWEP.Primary.Ammo = "SMG1" -- Ammo type
SWEP.Primary.Automatic = true
SWEP.Primary.Sound = {"cpthazama/weapons/rifle_fire_1.wav"}
SWEP.Primary.DistantSound = {}
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle_flash"
SWEP.PrimaryEffects_ShellAttachment = "shell"
	-- Deployment Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.DelayOnDeploy = 0.5 -- Time until it can shoot again after deploying the weapon
SWEP.DeploySound = {"cpthazama/weapons/rifle_deploy_1.wav"}
	-- Reload Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.HasReloadSound = false -- Does it have a reload sound? Remember even if this is set to false, the animation sound will still play!
SWEP.Reload_TimeUntilAmmoIsSet = 1.4 -- Time until ammo is set to the weapon
SWEP.Reload_TimeUntilFinished = false -- How much time until the player can play idle animation, shoot, etc.
	-- Idle Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.HasIdleAnimation = true -- Does it have a idle animation?
SWEP.AnimTbl_Idle = {ACT_VM_IDLE}
SWEP.NextIdle_Deploy = 0.5 -- How much time until it plays the idle animation after the weapon gets deployed
SWEP.NextIdle_PrimaryAttack = 0.5 -- How much time until it plays the idle animation after attacking(Primary)

SWEP.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1}
SWEP.MeleeHitTime = 0.05
SWEP.MeleeHitDistance = 100
SWEP.MeleeHitRadius = 60
SWEP.MeleeAttackDamage = 5
SWEP.MeleeAttackDamageType = DMG_SLASH

SWEP.SoundTbl_MeleeAttack = {}
SWEP.SoundTbl_MeleeAttackHit = {"cpthazama/weapons/rifle_swing_hit_survivor1.wav","cpthazama/weapons/rifle_swing_hit_survivor2.wav"}
SWEP.SoundTbl_MeleeAttackHitWorld = {"cpthazama/weapons/rifle_swing_hit_world.wav"}
SWEP.SoundTbl_MeleeAttackMiss = {"WeaponFrag.Throw"}
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnMeleeHit(entities,hitType,owner)
	local function Flinch(v)
		v.NextL4DFlinchT = v.NextL4DFlinchT or 0
		if CurTime() < v.NextL4DFlinchT then return end
		local isCI = v.Zombie_CanPuke != nil
		v.Flinching = true
		v:StopAttacks(true)
		v.PlayingAttackAnimation = false
		local posF = (v:GetPos() +v:OBBCenter()) +v:GetForward() *115
		local posB = (v:GetPos() +v:OBBCenter()) +v:GetForward() *-115
		local posL = (v:GetPos() +v:OBBCenter()) +v:GetRight() *-115
		local posR = (v:GetPos() +v:OBBCenter()) +v:GetRight() *115
		local tbl = {posF,posB,posL,posR}
		local nearestDist = 9999999
		local cPos = nil
		for _,v in pairs(tbl) do
			if v:Distance(self:GetPos()) < nearestDist then
				nearestDist = v:Distance(self:GetPos())
				cPos = v
			end
		end
		if cPos == nil then return end
		if isCI && !v.Shove_Forward then
			v.Shove_Forward = "Shoved_Backward_01"
			v.Shove_Backward = "Shoved_Forward_01"
			v.Shove_Left = "Shoved_Rightward_01"
			v.Shove_Right = "Shoved_Leftward_01"
		end
		local anim = (cPos == posF && v.Shove_Forward) or (cPos == posB && v.Shove_Backward) or (cPos == posL && v.Shove_Left) or (cPos == posR && v.Shove_Right) or v.Shove_Forward or false
		if isCI then
			if anim == v.Shove_Forward then
				local tr = util.TraceHull({
					start = (v:GetPos() +v:OBBCenter()),
					endpos = posB,
					mask = MASK_SHOT,
					filter = {v},
					mins = v:OBBMins(),
					maxs = v:OBBMaxs()
				})
				if tr.Hit && tr.HitPos:Distance(v:GetPos() +v:OBBCenter()) <= 25 then
					anim = "Shoved_Backward_IntoWall_01"
				end
			elseif anim == v.Shove_Backward then
				local tr = util.TraceHull({
					start = (v:GetPos() +v:OBBCenter()),
					endpos = posF,
					mask = MASK_SHOT,
					filter = {v},
					mins = v:OBBMins(),
					maxs = v:OBBMaxs()
				})
				if tr.Hit && tr.HitPos:Distance(v:GetPos() +v:OBBCenter()) <= 25 then
					anim = "Shoved_Forward_IntoWall_02"
				end
			elseif anim == v.Shove_Left then
				local tr = util.TraceHull({
					start = (v:GetPos() +v:OBBCenter()),
					endpos = posR,
					mask = MASK_SHOT,
					filter = {v},
					mins = v:OBBMins(),
					maxs = v:OBBMaxs()
				})
				if tr.Hit && tr.HitPos:Distance(v:GetPos() +v:OBBCenter()) <= 25 then
					anim = "Shoved_Rightward_IntoWall_01"
				end
			elseif anim == v.Shove_Right then
				local tr = util.TraceHull({
					start = (v:GetPos() +v:OBBCenter()),
					endpos = posL,
					mask = MASK_SHOT,
					filter = {v},
					mins = v:OBBMins(),
					maxs = v:OBBMaxs()
				})
				if tr.Hit && tr.HitPos:Distance(v:GetPos() +v:OBBCenter()) <= 25 then
					anim = "Shoved_Leftward_IntoWall_02"
				end
			end
		end
		if !anim then return end
		if v.OnShoved then
			anim = v:OnShoved(anim,self.Owner)
		end
		v:VJ_ACT_PLAYACTIVITY(anim,true,false,false)
		local animdur = (v:DecideAnimationLength(anim,false))
		timer.Create("timer_act_flinching" .. v:EntIndex(),animdur,1,function() v.Flinching = false end)
		v.NextFlinchT = CurTime() +animdur
		v.NextL4DFlinchT = CurTime() +(animdur *0.25)
	end

	for _,v in pairs(entities) do
		if v:IsNPC() && (v.VJ_L4D2_SpecialInfected or v.Shove_Forward or v.Zombie_CanPuke != nil) && !v.VJ_NoFlinch && v:Health() > 0 then
			Flinch(v)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnReload()
	local function snd(t,s)
		local owner = self:GetOwner()
		timer.Simple(t,function()
			if IsValid(self) && IsValid(owner) && owner:GetActiveWeapon() == self then
				owner:EmitSound(s,60)
			end
		end)
	end
	snd(0.5,"cpthazama/weapons/rifle_clip_out_1.wav")
	snd(0.925,"cpthazama/weapons/rifle_clip_in_1.wav")
	snd(1.1,"cpthazama/weapons/rifle_clip_locked_1.wav")
	snd(1.6,"cpthazama/weapons/rifle_ready_1.wav")
end