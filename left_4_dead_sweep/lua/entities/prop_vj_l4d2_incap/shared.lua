if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end

ENT.Base 			= "base_gmodentity"
ENT.Type 			= "anim"
ENT.PrintName 		= "VJ Prop Animatable"
ENT.Author 			= "DrVrej"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Purpose 		= "Used to make simple props and animate them, since prop_dynamic doesn't work properly in Garry's Mod."
ENT.Instructions 	= "Don't change anything."
ENT.Category		= "VJ Base"

ENT.Spawnable = false
ENT.AdminOnly = false
ENT.AutomaticFrameAdvance = true
//ENT.RenderGroup = RENDERGROUP_BOTH
---------------------------------------------------------------------------------------------------------------------------------------------
if (CLIENT) then
	function ENT:Draw()
		self:DrawModel()
		
		-- self:ManipulateBonePosition(self:LookupBone("ValveBiped.Bip01_Spine1"),Vector(0,-2,0))
	end

	function ENT:DrawTranslucent()
		self:Draw()
	end

	local CV_LerpV = Vector(0,0,0)
	local CV_LerpA = Angle(0,0,0)
	local CV_Vec1 = Vector(0,0,0)
	local CV_Vec2 = Vector(1,1,1)
	local CV_Ang1 = Angle(0,0,0)
	hook.Add("CalcView","VJ_L4D2_TerrorView",function(ply,pos,angles,fov)
		local terror = ply:GetNW2Entity("VJ_L4D2_Terror")
		local enabled = IsValid(terror)
		if enabled then
			if IsValid(ply:GetViewEntity()) && ply:GetViewEntity():GetClass() == "gmod_cameraprop" then
				return
			end
			local body = terror:GetNW2Entity("Body")
			local firstPerson = GetConVarNumber("vj_l4d2_firstperson") == 1
			local fpBone = body:LookupBone("ValveBiped.Bip01_Head1")
			local fpBoneT = terror:LookupBone("ValveBiped.Bip01_Head1")
			if firstPerson then
				local sPos,sAng = body:GetBonePosition(fpBone), select(2,body:GetBonePosition(fpBone))
				body:ManipulateBoneScale(fpBone,CV_Vec1)
				terror:ManipulateBoneAngles(fpBoneT,Angle(0,math.Clamp(-ply:EyeAngles().x,-40,65),math.Clamp(ply:EyeAngles().y,-40,40)))
				pos = sPos +body:GetForward() *3 +body:GetUp() *4

				CV_LerpV = pos
				CV_LerpA = LerpAngle(FrameTime() *45,CV_LerpA,ply:EyeAngles())
				-- CV_LerpA = LerpAngle(FrameTime() *45,CV_LerpA,sAng)
				
				local view = {}
				view.origin = CV_LerpV
				view.angles = CV_LerpA
				view.fov = fov
				return view
			end
			local sPos,sAng = terror:GetBonePosition(terror:LookupBone("ValveBiped.Bip01_Spine2"))
			sPos = sPos +Vector(0,0,25)
			body:ManipulateBoneScale(fpBone,CV_Vec2)
			terror:ManipulateBoneAngles(fpBoneT,Angle(0,math.Clamp(-ply:EyeAngles().x,-40,65),math.Clamp(ply:EyeAngles().y,-40,40)))
			local dist = terror && terror:OBBMaxs().z or 75
			local tr = util.TraceHull({
				start = sPos,
				endpos = sPos +angles:Forward() *-dist,
				mask = MASK_SHOT,
				filter = {ply,terror,body,ply:GetNW2Entity("VJ_L4D2_TerrorAttacker")},
				mins = Vector(-8,-8,-8),
				maxs = Vector(8,8,8)
			})
			pos = tr.HitPos +tr.HitNormal *5
			CV_LerpV = LerpVector(FrameTime() *15,CV_LerpV,pos)
			CV_LerpA = LerpAngle(FrameTime() *15,CV_LerpA,ply:EyeAngles())

			local view = {}
			view.origin = CV_LerpV
			view.angles = CV_LerpA
			view.fov = fov
			return view
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
if SERVER then
	function ENT:PlaySequence(seq,rate,cycle) -- Difference is this one won't run if the animation is already X
		if self:GetAnimation() == seq then return 0 end
		return self:PlayAnimation(seq,rate,cycle)
	end
---------------------------------------------------------------------------------------------------------------------------------------------
	function ENT:PlayAnimation(seq,rate,cycle)
		self:ResetSequence(seq or "idle")
		self:SetPlaybackRate(rate or 1)
		self:SetCycle(cycle or 0)
		return self:GetSequenceDuration(self,seq)
	end
---------------------------------------------------------------------------------------------------------------------------------------------
	function ENT:GetSequenceDuration(argent,actname)
		if isnumber(actname) then
			return argent:SequenceDuration(argent:SelectWeightedSequence(actname))
		elseif isstring(actname) then
			return argent:SequenceDuration(argent:LookupSequence(actname))
		end
		return 0
	end
---------------------------------------------------------------------------------------------------------------------------------------------
	function ENT:GetAnimation()
		return self:GetSequenceName(self:GetSequence())
	end
end