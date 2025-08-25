ENT.Base 			= "npc_vj_creature_base"
ENT.Type 			= "ai"
ENT.PrintName 		= ""
ENT.Author 			= "Cpt. Hazama"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Purpose 		= "Spawn it and fight with it!"
ENT.Instructions 	= "Click on the spawnicon to spawn it."
ENT.Category		= "NPC"

ENT.VJ_L4D2_SpecialInfected = true
ENT.Shove_Forward = "Shoved_Backward"
ENT.Shove_Backward = "Shoved_Forward"
ENT.Shove_Left = "Shoved_Rightward"
ENT.Shove_Right = "Shoved_Leftward"

ENT.VJ_L4D2_Jockey = true

function ENT:SetupDataTables()
	self:NetworkVar("Bool",0,"IsAttached")
	self:NetworkVar("Entity",0,"AttachPerson")
end

if CLIENT then
	net.Receive("vj_l4d2_jockey_hud",function(len,pl)
		local delete = net.ReadBool()
		local ent = net.ReadEntity()
		if !IsValid(ent) then delete = true end
		hook.Add("HUDPaint","VJ_L4D2_Jockey_HUD",function()
			local icon = "hud/l4d2/pz_charge_jockey"
			local size = 200
			local posX = ScrW() -size
			local posY = ScrH() -size +50
			local opp = IsValid(ent) && ent:GetNW2Int("NextSpecialT") -CurTime() or 0
			if IsValid(ent) && ent:GetNW2Int("NextSpecialT") < CurTime() then
				opp = 1
			end

			surface.SetMaterial(Material("hud/l4d2/bg.png"))
			surface.SetDrawColor(Color(255,255,255,255))
			surface.DrawTexturedRect(0,0,ScrW(),ScrH())
			
			local background = surface.GetTextureID("hud/l4d2/pz_charge_bg")
			surface.SetTexture(background)
			surface.SetDrawColor(255,255,255,255)
			surface.DrawTexturedRectRotated(posX,posY,size *1.25,size *1.25,0)

			local background = surface.GetTextureID(icon)
			surface.SetTexture(background)
			if opp != 1 then
				surface.SetDrawColor(255,255,255,255 /opp)
			else
				surface.SetDrawColor(255,255,255,math.abs(math.sin(CurTime() *3) *255))
			end
			surface.DrawTexturedRectRotated(posX,posY,size,size,0)
		end)
		if delete == true then hook.Remove("HUDPaint","VJ_L4D2_Jockey_HUD") end

		hook.Add("RenderScreenspaceEffects","VJ_L4D2_Vision",function()
			local tab_infected = {
				["$pp_colour_addr"] = 0.4,
				["$pp_colour_addg"] = 0.375,
				["$pp_colour_addb"] = 0,
				["$pp_colour_brightness"] = -0.4,
				["$pp_colour_contrast"] = 2.55,
				["$pp_colour_colour"] = 0.6,
				["$pp_colour_mulr"] = 0,
				["$pp_colour_mulg"] = 0,
				["$pp_colour_mulb"] = 0
			}
			local tab_ghost = {
				["$pp_colour_addr"] = 0.1,
				["$pp_colour_addg"] = 0.6,
				["$pp_colour_addb"] = 0.8,
				["$pp_colour_brightness"] = -0.3,
				["$pp_colour_contrast"] = 0.8,
				["$pp_colour_colour"] = 1,
				["$pp_colour_mulr"] = 0.5,
				["$pp_colour_mulg"] = 0.5,
				["$pp_colour_mulb"] = 1
			}
			if IsValid(ent) && ent:GetNW2Bool("Ghost") then
				DrawColorModify(tab_ghost)
			else
				DrawColorModify(tab_infected)
			end
		end)
		if delete == true then hook.Remove("RenderScreenspaceEffects","VJ_L4D2_Vision") end

		hook.Add("PreDrawHalos","VJ_L4D2_Halo",function()
			if IsValid(ent) && !ent:GetNW2Float("NextSpecialT") then return end
			local tbGhost = {}
			local tbFriends = {}
			local tbEnemies = {}
			for _,v in pairs(ents.GetAll()) do
				if v:IsNPC() or v:IsPlayer() then
					if v:IsNPC() && (string.find(v:GetClass(),"npc_vj_l4d2") or string.find(v:GetClass(),"npc_vj_l4d")) then
						if IsValid(v) && v:GetNW2Bool("Ghost") then
							table.insert(tbGhost,v)
						else
							table.insert(tbFriends,v)
						end
					else
						if v:GetClass() != "obj_vj_bullseye" then
							table.insert(tbEnemies,v)
						end
					end
				end
			end
			halo.Add(tbGhost,Color(0,0,140),4,4,3,true,true)
			halo.Add(tbFriends,Color(255,75,0),4,4,3,true,true)
			halo.Add(tbEnemies,Color(80,200,0),4,4,3,true,true)
		end)
		if delete == true then hook.Remove("PreDrawHalos","VJ_L4D2_Halo") end
	end)

	net.Receive("vj_l4d2_jockey_music",function(len,pl)
		local stop = net.ReadBool()
		local ply = net.ReadEntity()
		hook.Add("Think","VJ_L4D2_Jockey_Music",function()
			local light = DynamicLight(ply:EntIndex())
			if (light) then
				light.Pos = LocalPlayer():GetPos() +Vector(0,0,20)
				light.r = 255
				light.g = 90
				light.b = 0
				light.Brightness = 0
				light.Size = 300
				light.Decay = 0
				light.DieTime = CurTime() +0.1
				light.Style = 0
			end
			if ply.VJ_L4D2_JockeyNextTrackT == nil then ply.VJ_L4D2_JockeyNextTrackT = 0 end
			if ply.VJ_L4D2_JockeyTrack == nil then
				ply.VJ_L4D2_JockeyTrack = CreateSound(ply,"cpthazama/music/special_jockey.wav")
				ply.VJ_L4D2_JockeyTrack:SetSoundLevel(0)
				ply.VJ_L4D2_JockeyTrack:ChangeVolume(40)
			end
			if CurTime() > ply.VJ_L4D2_JockeyNextTrackT then
				ply.VJ_L4D2_JockeyTrack:Stop()
				ply.VJ_L4D2_JockeyTrack:Play()
				ply.VJ_L4D2_JockeyNextTrackT = CurTime() +SoundDuration("cpthazama/music/special_jockey.wav")
			end
			if ply:Health() <= 0 or !ply:Alive() then
				ply.VJ_L4D2_JockeyNextTrackT = 0
				ply.VJ_L4D2_JockeyTrack:Stop()
			end
		end)
		if stop == true then
			if ply.VJ_L4D2_JockeyNextTrackT then ply.VJ_L4D2_JockeyNextTrackT = 0 end
			if ply.VJ_L4D2_JockeyTrack then ply.VJ_L4D2_JockeyTrack:Stop() end
			hook.Remove("Think","VJ_L4D2_Jockey_Music")
		end
	end)

	function ENT:Think()
		local ply = LocalPlayer()
		if ply.VJ_L4D2_JockeyEchoT == nil then ply.VJ_L4D2_JockeyEchoT = 0 end
		local ghost = self:GetNW2Bool("Ghost")
		local track = "cpthazama/bacteria/jockeybacteria.wav"
		if ghost then
			track = "cpthazama/bacteria/jockeybacterias.wav"
		end
		if CurTime() > ply.VJ_L4D2_JockeyEchoT then
			ply:EmitSound(track,0.2,100)
			ply.VJ_L4D2_JockeyEchoT = CurTime() +SoundDuration(track) +math.Rand(25,45)
		end
		
		-- local lastAttach = self:GetAttachPerson()
		-- if !IsValid(self:GetAttachPerson()) && IsValid(lastAttach) && lastAttach == ply && ply.VJ_L4D2_JockeyTrack && ply.VJ_L4D2_JockeyTrack:IsPlaying() then
			-- ply.VJ_L4D2_JockeyTrack:Stop()
		-- end
		-- if ply == self:GetAttachPerson() then
			-- local light = DynamicLight(ply:EntIndex())
			-- if (light) then
				-- light.Pos = LocalPlayer():GetPos() +Vector(0,0,20)
				-- light.r = 255
				-- light.g = 90
				-- light.b = 0
				-- light.Brightness = 0
				-- light.Size = 300
				-- light.Decay = 0
				-- light.DieTime = CurTime() +0.1
				-- light.Style = 0
			-- end
			-- if ply.VJ_L4D2_JockeyNextTrackT == nil then ply.VJ_L4D2_JockeyNextTrackT = 0 end
			-- if ply.VJ_L4D2_JockeyTrack == nil then
				-- ply.VJ_L4D2_JockeyTrack = CreateSound(ply,"cpthazama/music/special_jockey.wav")
				-- ply.VJ_L4D2_JockeyTrack:SetSoundLevel(0)
				-- ply.VJ_L4D2_JockeyTrack:ChangeVolume(40)
			-- end
			-- if CurTime() > ply.VJ_L4D2_JockeyNextTrackT then
				-- ply.VJ_L4D2_JockeyTrack:Stop()
				-- ply.VJ_L4D2_JockeyTrack:Play()
				-- ply.VJ_L4D2_JockeyNextTrackT = CurTime() +SoundDuration("cpthazama/music/special_jockey.wav")
			-- end
			-- if ply:Health() <= 0 or !ply:Alive() then
				-- ply.VJ_L4D2_JockeyNextTrackT = 0
				-- ply.VJ_L4D2_JockeyTrack:Stop()
			-- end
		-- end
	end

	function ENT:OnRemove()
		-- local ply = LocalPlayer()
		-- if IsValid(self:GetAttachPerson()) then
			-- self:GetAttachPerson().VJ_L4D2_JockeyNextTrackT = 0
			-- if self:GetAttachPerson().VJ_L4D2_JockeyTrack then self:GetAttachPerson().VJ_L4D2_JockeyTrack:Stop() end
		-- end
	end
end