/*--------------------------------------------------
	=============== Autorun File ===============
	*** Copyright (c) 2012-2019 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
------------------ Addon Information ------------------
local PublicAddonName = "Left 4 Dead 2: Special Infected SNPCs"
local AddonName = "Left 4 Dead 2: Special Infected"
local AddonType = "SNPC"
local AutorunFile = "autorun/vj_l4d2_si_spawn.lua"
-------------------------------------------------------
local VJExists = file.Exists("lua/autorun/vj_base_autorun.lua","GAME")
if VJExists == true then
	include('autorun/vj_controls.lua')
	
	local vCat = "Left 4 Dead"
	VJ.AddNPC("Boomer","npc_vj_l4d_boomer",vCat)
	VJ.AddNPC("Hunter","npc_vj_l4d_hunter",vCat)
	VJ.AddNPC("Smoker","npc_vj_l4d_smoker",vCat)
	VJ.AddNPC("Tank","npc_vj_l4d_tank",vCat)

	local vCat = "Left 4 Dead 2"
	VJ.AddCategoryInfo(vCat,{Icon = "vj_icons/l4d2.png"})
	VJ.AddNPC("Boomer","npc_vj_l4d2_boomer",vCat)
	VJ.AddNPC("Boomette","npc_vj_l4d2_boomette",vCat)
	VJ.AddNPC("Charger","npc_vj_l4d2_charger",vCat)
	VJ.AddNPC("Hunter","npc_vj_l4d2_hunter",vCat)
	VJ.AddNPC("Jockey","npc_vj_l4d2_jockey",vCat)
	VJ.AddNPC("Smoker","npc_vj_l4d2_smoker",vCat)
	VJ.AddNPC("Spitter","npc_vj_l4d2_spitter",vCat)
	VJ.AddNPC("Tank","npc_vj_l4d2_tank",vCat)
	VJ.AddNPC("Witch","npc_vj_l4d2_witch",vCat)

	VJ.AddClientConVar("vj_l4d2_firstperson",1)
	
	VJ.AddParticle("particles/vj_l4d_tank.pcf",{
		"tank_rock_throw_impact",
		"tank_rock_throw_rock",
	})
	
	VJ.AddParticle("particles/vj_l4d_boomer.pcf",{
		"boomer_explode",
		"boomer_vomit",
	})
	
	VJ.AddParticle("particles/vj_l4d_spitter.pcf",{
		"spitter_areaofdenial", -- Impact
		"spitter_areaofdenial_base_refract", -- Other oozes
		"spitter_drool",
		"spitter_projectile",
		"spitter_projectile_explode",
		"spitter_slime_trail",
	})

	VJ.AddParticle("particles/vj_l4d_charger.pcf",{
		"charger_motion_blur",
		"charger_wall_impact",
	})

	VJ.AddParticle("particles/vj_l4d_common.pcf",{
		"balloon", -- Attach to hand
		"blood_spray_clown",
		"infected_drool",
		"infected_vomit",
	})

	VJ.AddParticle("particles/vj_l4d_hunter.pcf",{
		"hunter_motion_blur"
	})

	VJ.AddParticle("particles/vj_l4d_witch.pcf",{
		"witch_eye_glow",
		"witch_eye_glow_b",
	})

	VJ.AddParticle("particles/vj_l4d_smoker.pcf",{
		"smoker_tongue",
		"tongue_wrap",
		"smoker_tongue_fall",
	})

	VJ.AddParticle("particles/vj_l4d_smokernew.pcf",{
		"vj_l4d_smoker_spores",
	})
	
	VJ.AddParticle("particles/vj_l4d_smokerdeath.pcf",{
		"smoker_smokecloud",
	})
	
	if CLIENT then
		hook.Add("PopulateToolMenu","VJ_L4D2_SIMenu",function()
			spawnmenu.AddToolMenuOption("DrVrej", "SNPC Configures","Left 4 Dead 2 - Special Infected","Left 4 Dead 2 - Special Infected","","",function(Panel)
				local DefaultBox = {Options = {},CVars = {},Label = "#Presets",MenuButton = "1",Folder = "Main Settings"}
				DefaultBox.Options["#Default"] = {
					vj_l4d2_firstperson = "0",
					vj_l4d_ghost = "0",
				}
				Panel:AddControl("ComboBox",DefaultBox)
				Panel:AddControl("CheckBox",{Label = "First-Person Special Attacks?",Command = "vj_l4d2_firstperson"})
				Panel:AddControl("CheckBox",{Label = "Special Infected Start Ghosted?",Command = "vj_l4d_ghost"})
			end,{})
		end)

		hook.Add("ShouldDisableLegs","DisableLegsOnTerror",function() -- Add support for shitty mod, thanks Drago
			if IsValid(LocalPlayer():GetNW2Entity("VJ_L4D2_Terror")) then
				return true
			end
		end)
	end

	hook.Add("SetupMove","VJ_L4D2_Grabbed",function(ply,mv,cmd)
		if ply.VJ_L4D2_IsGrabbed == true or ply.VJ_L4D2_ChargerPummeled == true then
			mv:SetMaxClientSpeed(1)
			mv:SetUpSpeed(1)
		end
	end)

	hook.Add("ShouldCollide","VJ_L4D2_ShouldCollide",function(ent1,ent2)
		if ent1.VJ_L4D2_Jockey && ent2.VJ_L4D2_JockeyControlled == true or ent2.VJ_L4D2_Jockey && ent1.VJ_L4D2_JockeyControlled == true then
			return false
		end
		if ent1.VJ_L4D2_Charger && ent2.VJ_L4D2_ChargerPummeled == true or ent2.VJ_L4D2_Charger && ent1.VJ_L4D2_ChargerPummeled == true then
			return false
		end
		return true
	end)

	hook.Add("StartCommand","VJ_L4D2_Jockey",function(ply,cmd)
		if ply.VJ_L4D2_JockeyControlled == true && ply:Alive() && GetConVarNumber("ai_ignoreplayers") == 0 then
			if CurTime() > ply.VJ_L4D2_JockeyT then
				ply.VJ_L4D2_JockeyDir1 = math.Rand(-ply:GetWalkSpeed(),ply:GetWalkSpeed())
				ply.VJ_L4D2_JockeyDir2 = math.Rand(-ply:GetWalkSpeed(),ply:GetWalkSpeed())
				ply.VJ_L4D2_JockeyT = CurTime() +math.Rand(1,3)
			end
			cmd:ClearMovement()
			cmd:ClearButtons()
			cmd:SetForwardMove(ply.VJ_L4D2_JockeyDir1)
			cmd:SetSideMove(ply.VJ_L4D2_JockeyDir2)
			local r = math.random(1,4)
			cmd:SetButtons(IN_FORWARD or r == 2 && IN_MOVELEFT or r == 3 && IN_MOVERIGHT or r == 4 && IN_BACK)
		end
		-- if (ply.VJ_L4D2_ChargerPummeled == true or ply.VJ_L4D2_IsGrabbed == true) && ply:Alive() then
			-- cmd:ClearMovement()
			-- cmd:ClearButtons()
		-- end
	end)
	
	hook.Add("RenderScreenspaceEffects","VJ_L4D2_ScreenEffects",function()
		local ply = LocalPlayer()
		if ply:GetNW2Bool("VJ_L4D2_BoomerBile") then
			if CurTime() > ply.VJ_L4D2_BoomerBileT then
				ply.VJ_L4D2_BoomerBileAmount = ply.VJ_L4D2_BoomerBileAmount -0.10
				ply.VJ_L4D2_BoomerBileT = CurTime() +1
			end
			DrawMaterialOverlay("models/shadertest/shader4",ply.VJ_L4D2_BoomerBileAmount)
		else
			ply.VJ_L4D2_BoomerBileT = CurTime() +5.7
			ply.VJ_L4D2_BoomerBileAmount = 0.45
		end
	end)

	hook.Add("CreateEntityRagdoll","VJ_L4D2_CorpseFix",function(owner,ent)
		if ent.IsVJBaseCorpse then
			if ent:GetMaterial() == "nodraw" then
				ent:SetMaterial(nil)
			end
		end
	end)

	local ENT = FindMetaTable("Entity")

	if SERVER then
		util.AddNetworkString("vj_l4d2_chat")
	end
	
	net.Receive("vj_l4d2_chat",function(len,pl)
		local color = net.ReadVector()
		local text = net.ReadString()
		
		chat.AddText(Color(color.x,color.y,color.z),text)
	end)

	function ENT:L4D2_CreateBloodEffects(ent,pos,upDir)
		local function Decal(pos,upDir)
			local tr = util.TraceLine({start = pos, endpos = upDir && pos +Vector(0,0,75) or pos +VectorRand() *50})
			local trNormalP = tr.HitPos +tr.HitNormal
			local trNormalN = tr.HitPos -tr.HitNormal
			util.Decal("VJ_Blood_Red",trNormalP,trNormalN)
			for _ = 1, 3 do
				if math.random(1,2) == 1 then
					util.Decal(IsValid(ent) && ent.CustomBlood_Decal && VJ_PICK(ent.CustomBlood_Decal) or "VJ_Blood_Red",trNormalP +Vector(math.random(-50,50),math.random(-50,50),0),trNormalN)
				end
			end
		end
		for i = 1,3 do
			Decal(pos,upDir)
			ParticleEffect(IsValid(ent) && ent.CustomBlood_Particle && VJ_PICK(ent.CustomBlood_Particle) or "blood_impact_red_01",pos,Angle(0,0,0))
		end
	end

	function ENT:SetTerror_Bot(attacker,pos,ang)
		if IsValid(self:GetNW2Entity("VJ_L4D2_Terror")) then return end
		local foundBone = (self:LookupBone("ValveBiped.Bip01_Pelvis") != nil)
		if !foundBone then return end

		local ent = ents.Create("npc_vj_l4d2_terror")
		ent:SetBModel(self:GetModel(),self)
		ent:SetPos(pos or self:GetPos())
		ent:SetAngles(ang or self:GetAngles())
		ent:Spawn()
		ent.Owner = self
		ent.Attacker = attacker
		self:SetNW2Entity("VJ_L4D2_Terror",ent)
		self:SetNW2Entity("VJ_L4D2_TerrorAttacker",attacker)
		
		if self:IsPlayer() then
			-- self:SetNoTarget(true)
			self:DrawShadow(false)
			self:SetNoDraw(true)
			self:SetMoveType(MOVETYPE_NOCLIP)
			self:DrawViewModel(false)
			self:DrawWorldModel(false)
			local weps = {}
			for _, v in pairs(self:GetWeapons()) do
				weps[#weps +1] = v:GetClass()
			end
			ent.SpawnData = {
				[1] = weps,
				[2] = (IsValid(self:GetActiveWeapon()) && self:GetActiveWeapon():GetClass()) or ""
			}
			self:StripWeapons()
			if !game.SinglePlayer() then
				net.Start("vj_l4d2_chat")
					net.WriteVector(Vector(255,0,0))
					net.WriteString("*** " .. self:Nick() .. " was incacipated by a " .. attacker:GetName() .. "! ***")
				net.Send(self)
			end
		elseif self:IsNPC() then
			self:DrawShadow(false)
			self:SetNoDraw(true)
			self:SetMaterial("nodraw")
			self.VJ_LastCollision = self:GetCollisionGroup()
			self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
			-- self.VJ_NoTarget = true
			if self.SetState then
				self:SetState(VJ_STATE_FREEZE)
			end
			ent.SpawnData = {
				[1] = (IsValid(self:GetActiveWeapon()) && self:GetActiveWeapon():GetClass()) or ""
			}
			SafeRemoveEntity(self:GetActiveWeapon())
		end
		
		return ent
	end

	function ENT:SetTerror(attacker,pos,ang)
		if IsValid(self:GetNW2Entity("VJ_L4D2_Terror")) then return end
		local foundBone = (self:LookupBone("ValveBiped.Bip01_Pelvis") != nil)
		if !foundBone then return end
		
		local ent = ents.Create("prop_vj_l4d2_incap")
		ent:SetBModel(self:GetModel(),self)
		ent:SetPos(pos or self:GetPos())
		ent:SetAngles(ang or self:GetAngles())
		ent:Spawn()
		ent.Owner = self
		ent.Attacker = attacker
		self:SetNW2Entity("VJ_L4D2_Terror",ent)
		self:SetNW2Entity("VJ_L4D2_TerrorAttacker",attacker)
		
		if self:IsPlayer() then
			-- self:SetNoTarget(true)
			self:DrawShadow(false)
			self:SetNoDraw(true)
			self:SetMoveType(MOVETYPE_NOCLIP)
			self:DrawViewModel(false)
			self:DrawWorldModel(false)
			local weps = {}
			for _, v in pairs(self:GetWeapons()) do
				weps[#weps +1] = v:GetClass()
			end
			ent.SpawnData = {
				[1] = weps,
				[2] = (IsValid(self:GetActiveWeapon()) && self:GetActiveWeapon():GetClass()) or ""
			}
			self:StripWeapons()
			if !game.SinglePlayer() then
				net.Start("vj_l4d2_chat")
					net.WriteVector(Vector(255,0,0))
					net.WriteString("*** " .. self:Nick() .. " was incacipated by a " .. attacker:GetName() .. "! ***")
				net.Send(self)
			end
		elseif self:IsNPC() then
			self:DrawShadow(false)
			self:SetNoDraw(true)
			self:SetMaterial("nodraw")
			self.VJ_LastCollision = self:GetCollisionGroup()
			self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
			-- self.VJ_NoTarget = true
			if self.SetState then
				self:SetState(VJ_STATE_FREEZE)
			end
			ent.SpawnData = {
				[1] = (IsValid(self:GetActiveWeapon()) && self:GetActiveWeapon():GetClass()) or ""
			}
			SafeRemoveEntity(self:GetActiveWeapon())
		end
		
		return ent
	end
	
	function ENT:GetTerror()
		return self:GetNW2Entity("VJ_L4D2_Terror")
	end

	local NPC = FindMetaTable("NPC")
	function NPC:SetGhost(bGhost)
		self:SetNoDraw(bGhost)
		self:DrawShadow(!bGhost)
		self.VJ_NoTarget = bGhost
		self.HasMeleeAttack = !bGhost
		self.DisableChasingEnemy = bGhost
		self.GhostMode = bGhost
		self.HasSounds = !bGhost
		self.NextGhostRunT = 0
		self:SetNW2Bool("Ghost",bGhost)
		if bGhost then
			self:EmitSound("cpthazama/music/ghost.wav",60,100)
			self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
			self.VJ_L4D2_DeGhostT = CurTime() +2
			if self.HasSlimeSpot then self.HasSlimeSpot = false end
			self:StopParticles()
		else
			self:EmitSound("cpthazama/music/ghost_spawn.wav",60,100)
			self:SetCollisionGroup(COLLISION_GROUP_NPC)
			if self.OnSpawn then self:OnSpawn() end
		end
	end

	function NPC:CanUnGhost()
		local canSpawn = true
		for _,v in pairs(ents.GetAll()) do
			if (v:IsNPC() && v != self) || v:IsPlayer() && !v:IsFlagSet(65536) && GetConVarNumber("ai_ignoreplayers") == 0 && !v.IsControlingNPC then
				if v.VJ_NPC_Class && VJ_HasValue(v.VJ_NPC_Class,"CLASS_ZOMBIE") then
					canSpawn = true
				else
					if v:Visible(self) then
						if v:GetPos():Distance(self:GetPos()) < 500 then
							canSpawn = false
						end
					end
				end
			end
		end
		return canSpawn
	end

	function NPC:GhostAI()
		self:SetNW2Int("NextSpecialT",CurTime() +2)
		self:SetNW2Float("NextSpecialT",CurTime() +2)
		if CurTime() > self.NextGhostRunT then
			self:VJ_TASK_COVER_FROM_ENEMY("TASK_RUN_PATH")
			self.NextGhostRunT = CurTime() +1
		end
		local canSpawn = self:CanUnGhost()
		if canSpawn && CurTime() > self.VJ_L4D2_DeGhostT then
			self:SetGhost(false)
		end
	end
	
	VJ.AddConVar("vj_l4d_ghost",0)

-- !!!!!! DON'T TOUCH ANYTHING BELOW THIS !!!!!! -------------------------------------------------------------------------------------------------------------------------
	AddCSLuaFile(AutorunFile)
	VJ.AddAddonProperty(AddonName,AddonType)
else
	if (CLIENT) then
		chat.AddText(Color(0,200,200),PublicAddonName,
		Color(0,255,0)," was unable to install, you are missing ",
		Color(255,100,0),"VJ Base!")
	end
	timer.Simple(1,function()
		if not VJF then
			if (CLIENT) then
				VJF = vgui.Create("DFrame")
				VJF:SetTitle("ERROR!")
				VJF:SetSize(790,560)
				VJF:SetPos((ScrW()-VJF:GetWide())/2,(ScrH()-VJF:GetTall())/2)
				VJF:MakePopup()
				VJF.Paint = function()
					draw.RoundedBox(8,0,0,VJF:GetWide(),VJF:GetTall(),Color(200,0,0,150))
				end
				
				local VJURL = vgui.Create("DHTML",VJF)
				VJURL:SetPos(VJF:GetWide()*0.005, VJF:GetTall()*0.03)
				VJURL:Dock(FILL)
				VJURL:SetAllowLua(true)
				VJURL:OpenURL("https://sites.google.com/site/vrejgaming/vjbasemissing")
			elseif (SERVER) then
				timer.Create("VJBASEMissing",5,0,function() print("VJ Base is Missing! Download it from the workshop!") end)
			end
		end
	end)
end