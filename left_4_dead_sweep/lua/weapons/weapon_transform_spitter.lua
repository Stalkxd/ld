-- lua/weapons/weapon_transform_spitter.lua
AddCSLuaFile()

if not VJ then return end  -- Ensure VJ Base is loaded

SWEP.PrintName = "Spitter Transformer"
SWEP.Author = "Zad"
SWEP.Category = "L4D2"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Base = "weapon_base"
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"

function SWEP:PrimaryAttack()
    if not IsValid(self:GetOwner()) or not self:GetOwner():IsPlayer() then return end

    local ply = self:GetOwner()
    local pos = ply:GetPos()
    local ang = ply:GetAngles()

    -- Spawn the L4D2 Spitter NPC
    local npc = ents.Create("npc_vj_l4d2_spitter")
    if not IsValid(npc) then ply:ChatPrint("Failed to spawn Spitter NPC!") return end

    npc:SetPos(pos)
    npc:SetAngles(ang)
    npc:Spawn()
    npc:Activate()

    -- Activate Spitter-specific features
    npc:SetNW2Int("NextSpecialT", CurTime())

    -- Create and setup VJ Controller entity (based on VJ NPC Controller logic)
    local ent_controller = ents.Create("obj_vj_controller")
    if not IsValid(ent_controller) then ply:ChatPrint("Failed to create controller!") return end

    ent_controller.VJCE_Player = ply
    ent_controller:SetControlledNPC(npc)
    ent_controller:Spawn()
    ent_controller:StartControlling()

    -- Send HUD net message for Spitter (assuming a similar HUD net exists; adjust if needed)
    net.Start("vj_l4d2_spitter_hud")
        net.WriteBool(false)
        net.WriteEntity(npc)
    net.Send(ply)

    -- Hide player for "transformation" feel and disable collisions fully
    ply:StripWeapons()
    ply:SetNoDraw(true)
    ply:SetMoveType(MOVETYPE_NONE)
    ply:SetNotSolid(true)
    ply:SetCollisionGroup(COLLISION_GROUP_NONE)  -- No collisions with anything

    -- Local cleanup function to avoid scope issues
    local function StopTransformation(ply, npc, controller, hookID, isNPCDeath)
        if IsValid(controller) then
            controller:StopControlling()
            controller:Remove()
        end

        if IsValid(ply) then
            -- If NPC death, kill the player to prevent spamming
            if isNPCDeath then
                ply:Kill()
            else
                ply:SetNoDraw(false)
                ply:SetMoveType(MOVETYPE_WALK)
                ply:SetNotSolid(false)
                ply:SetCollisionGroup(COLLISION_GROUP_PLAYER)  -- Restore default collision group
                ply:Spawn()  -- Respawn/reset if not death
            end

            -- Clean up HUD
            net.Start("vj_l4d2_spitter_hud")
                net.WriteBool(true)
                net.WriteEntity(npc)
            net.Send(ply)
        end

        hook.Remove("EntityRemoved", hookID .. "_NPCDeath")
        hook.Remove("EntityRemoved", hookID .. "_ControllerDeath")
    end

    -- Hook for cleanup on NPC death
    local hookID = "TransformControl_" .. ply:SteamID()
    hook.Add("EntityRemoved", hookID .. "_NPCDeath", function(ent)
        if ent == npc then
            StopTransformation(ply, npc, ent_controller, hookID, true)  -- true for isNPCDeath
        end
    end)

    -- Hook for cleanup on controller removal (when controlling stops, not death)
    hook.Add("EntityRemoved", hookID .. "_ControllerDeath", function(ent)
        if ent == ent_controller then
            StopTransformation(ply, npc, ent_controller, hookID, false)  -- false for normal stop
        end
    end)

    self:SetNextPrimaryFire(CurTime() + 1)  -- Cooldown
end

function SWEP:Deploy()
    local ply = self:GetOwner()
    if IsValid(ply) then
        timer.Simple(0.1, function()
            if IsValid(self) and IsValid(ply) and ply:GetActiveWeapon() == self then
                self:PrimaryAttack()
                timer.Simple(0.1, function()
                    if IsValid(ply) then
                        ply:StripWeapon(self:GetClass())
                    end
                end)
            end
        end)
    end
    return true
end

function SWEP:OnRemove()
    local ply = self:GetOwner()
    if IsValid(ply) then
        local hookID = "TransformControl_" .. ply:SteamID()
        hook.Remove("EntityRemoved", hookID .. "_NPCDeath")
        hook.Remove("EntityRemoved", hookID .. "_ControllerDeath")
    end
end