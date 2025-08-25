ENT.Base 			= "npc_vj_creature_base"
ENT.Type 			= "ai"
ENT.PrintName 		= ""
ENT.Author 			= "Cpt. Hazama"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Purpose 		= "Spawn it and fight with it!"
ENT.Instructions 	= "Click on the spawnicon to spawn it."
ENT.Category		= "NPC"

ENT.VJ_L4D2_SpecialInfected = true
ENT.Shove_Forward = "Shoved_Backward_03"
ENT.Shove_Backward = "Shoved_Forward_01"
ENT.Shove_Left = "Shoved_Rightward_01"
ENT.Shove_Right = "Shoved_Leftward_01"

if CLIENT then
	net.Receive("vj_l4d2_witch_hud",function(len,pl)
		local delete = net.ReadBool()
		local ent = net.ReadEntity()
		if !IsValid(ent) then delete = true end
		hook.Add("HUDPaint","VJ_L4D2_Witch_HUD",function()
			local icon = "hud/l4d2/pz_charge_witch"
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
		if delete == true then hook.Remove("HUDPaint","VJ_L4D2_Witch_HUD") end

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
			if IsValid(ent) && ent:GetNW2Bool("isaggro") then
				tab_infected = {
					["$pp_colour_addr"] = 0.7,
					["$pp_colour_addg"] = 0.1,
					["$pp_colour_addb"] = 0,
					["$pp_colour_brightness"] = -0.4,
					["$pp_colour_contrast"] = 3,
					["$pp_colour_colour"] = 0.6,
					["$pp_colour_mulr"] = 0,
					["$pp_colour_mulg"] = 0,
					["$pp_colour_mulb"] = 0
				}
			end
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

	function ENT:OnRemove()
		local ply = LocalPlayer()
		local canStop = true
		for _,v in pairs(ents.FindByClass("npc_vj_l4d2_witch")) do
			if v != self then
				canStop = false
			end
		end
		if !canStop then return end
		ply.VJ_L4D2_WitchNextTrackT = 0
		ply.VJ_L4D2_WitchIdleTrack:FadeOut(2)
		ply.VJ_L4D2_WitchAngryTrack:FadeOut(2)
		ply.VJ_L4D2_WitchFireTrack:FadeOut(2)
	end

	function ENT:Think()
		local ply = LocalPlayer()
		local aggroLevel = self:GetNW2Int("aggro")
		local isAggro = self:GetNW2Bool("isaggro")
		if ply.VJ_L4D2_WitchEchoT == nil then ply.VJ_L4D2_WitchEchoT = 0 end
		if ply.VJ_L4D2_WitchTrack == nil then ply.VJ_L4D2_WitchTrack = 0 end
		if ply.VJ_L4D2_WitchNextTrackT == nil then ply.VJ_L4D2_WitchNextTrackT = 0 end
		if ply.VJ_L4D2_WitchIdleTrack == nil then
			ply.VJ_L4D2_WitchIdleTrack = CreateSound(ply,"cpthazama/music/special_witch_idle.wav")
			ply.VJ_L4D2_WitchIdleTrack:SetSoundLevel(0.2)
		end
		if ply.VJ_L4D2_WitchAngryTrack == nil then
			ply.VJ_L4D2_WitchAngryTrack = CreateSound(ply,"cpthazama/music/special_witch.wav")
			ply.VJ_L4D2_WitchAngryTrack:SetSoundLevel(0.2)
		end
		if ply.VJ_L4D2_WitchFireTrack == nil then
			ply.VJ_L4D2_WitchFireTrack = CreateSound(ply,"cpthazama/music/special_witch_fire.wav")
			ply.VJ_L4D2_WitchFireTrack:SetSoundLevel(0.2)
		end
		if CurTime() > ply.VJ_L4D2_WitchEchoT then
			local tb = {
				"cpthazama/witch/lost_little_witch_01a.wav",
				"cpthazama/witch/lost_little_witch_01b.wav",
				"cpthazama/witch/lost_little_witch_02a.wav",
				"cpthazama/witch/lost_little_witch_02b.wav",
				"cpthazama/witch/lost_little_witch_03a.wav",
				"cpthazama/witch/lost_little_witch_03b.wav",
				"cpthazama/witch/lost_little_witch_04a.wav",
				"cpthazama/witch/lost_little_witch_04b.wav",
			}
			local snd
			if aggroLevel > 0 then
				snd = "cpthazama/witch/loud_angry_little_witch_0" .. math.random(1,4) .. ".wav"
			else
				snd = VJ_PICK(tb)
			end
			ply:EmitSound(snd,0.2,100)
			ply.VJ_L4D2_WitchEchoT = CurTime() +SoundDuration(snd) +math.Rand(2,10)
		end
		
		local function WitchVolume()
			local dist = ply:GetPos():Distance(self:GetPos())
			local vol = 0
			if dist <= 1800 && dist > 1250 then
				vol = 10
			elseif dist <= 1250 && dist > 1000 then
				vol = 25
			elseif dist <= 1000 && dist > 500 then
				vol = 40
			elseif dist <= 500 then
				vol = 60
			end
			ply.VJ_L4D2_WitchIdleTrack:ChangeVolume(vol)
			ply.VJ_L4D2_WitchAngryTrack:ChangeVolume(vol)
			ply.VJ_L4D2_WitchFireTrack:ChangeVolume(vol)
		end

		if self:IsOnFire() then
			if ply.VJ_L4D2_WitchTrack != 3 then
				ply.VJ_L4D2_WitchTrack = 3
				ply.VJ_L4D2_WitchNextTrackT = CurTime()
			end
			if CurTime() > ply.VJ_L4D2_WitchNextTrackT then
				ply.VJ_L4D2_WitchIdleTrack:Stop()
				ply.VJ_L4D2_WitchAngryTrack:Stop()
				ply.VJ_L4D2_WitchFireTrack:Stop()
				ply.VJ_L4D2_WitchFireTrack:Play()
				ply.VJ_L4D2_WitchTrack = 3
				ply.VJ_L4D2_WitchNextTrackT = CurTime() +SoundDuration("cpthazama/music/special_witch_fire.wav")
			end
		elseif !self:IsOnFire() && isAggro then
			if ply.VJ_L4D2_WitchTrack != 2 then
				ply.VJ_L4D2_WitchTrack = 2
				ply.VJ_L4D2_WitchNextTrackT = CurTime()
			end
			if CurTime() > ply.VJ_L4D2_WitchNextTrackT then
				ply.VJ_L4D2_WitchIdleTrack:Stop()
				ply.VJ_L4D2_WitchAngryTrack:Stop()
				ply.VJ_L4D2_WitchFireTrack:Stop()
				ply.VJ_L4D2_WitchAngryTrack:Play()
				ply.VJ_L4D2_WitchTrack = 2
				ply.VJ_L4D2_WitchNextTrackT = CurTime() +SoundDuration("cpthazama/music/special_witch.wav")
			end
		elseif !self:IsOnFire() && !isAggro then
			if ply.VJ_L4D2_WitchTrack != 1 then
				ply.VJ_L4D2_WitchTrack = 1
				ply.VJ_L4D2_WitchNextTrackT = CurTime()
			end
			if CurTime() > ply.VJ_L4D2_WitchNextTrackT then
				ply.VJ_L4D2_WitchIdleTrack:Stop()
				ply.VJ_L4D2_WitchAngryTrack:Stop()
				ply.VJ_L4D2_WitchFireTrack:Stop()
				ply.VJ_L4D2_WitchIdleTrack:Play()
				ply.VJ_L4D2_WitchTrack = 1
				ply.VJ_L4D2_WitchNextTrackT = CurTime() +SoundDuration("cpthazama/music/special_witch_idle.wav")
			end
		end
		WitchVolume()

		-- hook.Add("HUDPaint","CPTBase_ChargerHUD",function()
			-- local ply = LocalPlayer()
			-- if !ply:GetNW2Bool("CPTBase_IsPossessing") then
				-- return
			-- end
			-- if ply:GetNW2Bool("CPTBase_IsPossessing") && ply:GetNW2Bool("CPTBase_PossessedNPC") != self then
				-- return
			-- end
			-- local icon = "hud/l4d2/pz_charge_witch"
			-- local size = 200
			-- local posX = ScrW() -size
			-- local posY = ScrH() -size +50
			-- local opp = self:GetNW2Int("NextSpecialAttackT") -CurTime()
			-- if self:GetNW2Int("NextSpecialAttackT") < CurTime() then
				-- opp = 1
			-- end
			
			-- local background = surface.GetTextureID("hud/l4d2/pz_charge_bg")
			-- surface.SetTexture(background)
			-- surface.SetDrawColor(255,255,255,255)
			-- surface.DrawTexturedRectRotated(posX,posY,size *1.25,size *1.25,0)

			-- local background = surface.GetTextureID(icon)
			-- surface.SetTexture(background)
			-- if opp != 1 then
				-- surface.SetDrawColor(255,255,255,255 /opp)
			-- else
				-- surface.SetDrawColor(255,255,255,math.abs(math.sin(CurTime() *3) *255))
			-- end
			-- surface.DrawTexturedRectRotated(posX,posY,size,size,0)
		-- end)

		-- hook.Add("RenderScreenspaceEffects","CPTBase_L4D_VisionNonGhost" .. self:EntIndex(),function()
			-- local ply = LocalPlayer()
			-- local tab_infected = {
				-- ["$pp_colour_addr"] = 0.8,
				-- ["$pp_colour_addg"] = 0.8,
				-- ["$pp_colour_addb"] = 0.1,
				-- ["$pp_colour_brightness"] = -1,
				-- ["$pp_colour_contrast"] = 0.6,
				-- ["$pp_colour_colour"] = 1.5,
				-- ["$pp_colour_mulr"] = 1,
				-- ["$pp_colour_mulg"] = 0.7,
				-- ["$pp_colour_mulb"] = 0
			-- }
			-- if ply:GetNW2Bool("CPTBase_IsPossessing") && ply:GetNW2Entity("CPTBase_PossessedNPC") == self then
				-- DrawColorModify(tab_infected)
			-- end
		-- end)
	end
end