hook.Add("MapSweepersReady", "faction_hunter_playerclass", function()
    local class = {}
    jcms.class_Add("npc_vj_l4d2_common_infectedh", class)  -- Assuming a common infected entity name; adjust if needed

    class.faction = "Infected"
    class.mdl = "models/cpthazama/l4d2/common_male01.mdl"  -- Example L4D2 common infected model; replace as needed
    class.footstepSfx = "NPC_MetroPolice.Footstep"  -- Placeholder, replace with zombie footstep sound if available
    class.deathSound = "npc/zombie/zombie_die1.wav"  -- Example zombie death sound

    class.health = 250  -- Adjusted for zombie class
    class.shield = 0  -- No shield for zombies
    class.shieldRegen = 0
    class.shieldDelay = 0

    class.damage = 0.2  -- Damage multiplier
    class.hurtMul = 1.1  -- Damage TAKEN multiplier (zombies take more damage)
    class.hurtReduce = 0  -- No reduction
    class.speedMul = 0.9  -- Slightly slower than infantry

    function class.OnSpawn(ply)
        ply.jcms_bounty = 300  -- Lower bounty for common zombie
        ply.VJ_NPC_Class = "CLASS_ZOMBIE"  -- Set VJ Base NPC class for relationships

        -- Give the weapon_transform
        if weapons.GetStored("weapon_transform_spitter") then
            local transformer3 = ply:Give("weapon_transform_spitter", false)
            if IsValid(transformer3) then
                print("Gave weapon_transform to " .. ply:Nick())
            else
                print("Failed to give weapon_transform to " .. ply:Nick())
            end
        else
            print("weapon_transform not found - ensure the weapon is installed")
        end
    end

    if SERVER then
        function class.PrimaryAttack(ply, wep)
            -- Not needed as the NPC uses the transform weapon
        end
    end

    if CLIENT then
        class.color = Color(50, 100, 50)  -- Greenish for zombies
        class.colorAlt = Color(100, 150, 100)  -- Lighter green accent

        function class.HUDOverride(ply)
            local col = Color(50, 100, 50)
            local colAlt = Color(100, 150, 100)
            local sw, sh = ScrW(), ScrH()

            local weapon = ply:GetActiveWeapon()
            cam.Start2D()
                jcms.hud_npc_DrawTargetIDs(col, colAlt)
                jcms.hud_npc_DrawHealthbars(ply, col, colAlt)
                jcms.hud_npc_DrawCrosshair(ply, weapon, col, colAlt, colAlt)
                jcms.hud_npc_DrawSweeperStatus(col, colAlt)
                jcms.hud_npc_DrawObjectives(col, colAlt)
                jcms.hud_npc_DrawDamage(col, colAlt)
            cam.End2D()
            surface.SetAlphaMultiplier(1)
        end

        function class.TranslateActivity(ply, act)
            -- No custom animations needed as per instructions
            return
        end

        function class.ColorMod(ply, cm)
            jcms.colormod["$pp_colour_addr"] = 0
            jcms.colormod["$pp_colour_addg"] = 0.05
            jcms.colormod["$pp_colour_addb"] = 0

            jcms.colormod["$pp_colour_mulr"] = 0
            jcms.colormod["$pp_colour_mulg"] = 0.1
            jcms.colormod["$pp_colour_mulb"] = 0

            jcms.colormod["$pp_colour_contrast"] = 1.0
            jcms.colormod["$pp_colour_brightness"] = -0.05
            jcms.colormod["$pp_colour_colour"] = 0.8  -- Desaturated for zombie feel
        end
    end
end)