hook.Add("MapSweepersReady", "faction_Infected", function()

	jcms.factions.Infected = {
		name = "Infected",
		color = Color(0, 120, 0) -- Set faction colour here (affects portals and spawn-effects)
	}

	if SERVER then
		-- 		* jcms.NPC_DANGER_FODDER - fodder NPCs, such as fast zombies
		--		* jcms.NPC_DANGER_STRONG - unique NPCs, for example reapers and combine snipers
		-- 		* jcms.NPC_DANGER_BOSS	 - boss NPCs, for example gunships or antlion guards
		--		* jcms.NPC_DANGER_RAREBOSS - super-bosses that only spawn from Flashpoint portals and in Hell mission type

		jcms.npc_types.Infected_MaleZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_male", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 20, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_FemaleZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_female", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 20, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_SoldierZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 2, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.5, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.5, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_soldier", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 30, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_PoliceZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.75, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.75, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_police", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 25, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_HospitalZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.5, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.5, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_hospital", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 20, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_NurseZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.5, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.5, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_f_nurse", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 20, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_AirportZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.5, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 40, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.5, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_airport", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 20, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_WorkerZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.4, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 30, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.4, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_worker", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 30, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_MudZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.2, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 25, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.2, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_mudmen", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 30, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_CEDAZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.35, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 25, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.35, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_ceda", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 30, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_ClownZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 10, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_clown", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 30, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_SurvivorZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 1.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 10, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_fallsur", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 75, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_RiotZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 2.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 10, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_riot", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 110, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}
		
		jcms.npc_types.Infected_JimmyZombie = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_FODDER,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.001, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 1, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.001, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_com_m_jimmy", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 350, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

        jcms.npc_types.Infected_Spitter = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.05, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 3, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.05, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_spitter", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 125, -- How much J credits you get for killing this NPC

			portalScale = 1.2, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

        jcms.npc_types.Infected_Witch = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 7.5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.025, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 1, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.025, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_witch", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 400, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_Jockey = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.2, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 3, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.2, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_jockey", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 150, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_Hunter = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.1, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 2, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.1, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_hunter", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 200, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_Smoker = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.02, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 1, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.02, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_smoker", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 250, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

		jcms.npc_types.Infected_Spitter = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_STRONG,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.05, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 3, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.05, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_spitter", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 125, -- How much J credits you get for killing this NPC

			portalScale = 1, -- Scale of the glowing white circle portal effect before NPC spawns in.

		}

        jcms.npc_types.Infected_Tank = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_RAREBOSS,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.01, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 1, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.01, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d_tank", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 800, -- How much J credits you get for killing this NPC

			portalScale = 2, -- Scale of the glowing white circle portal effect before NPC spawns in.
			postSpawn = function(npc)
                npc:SetNWString("jcms_boss", "Infected_Tank")
            end

		}

        jcms.npc_types.Infected_Tank2 = {
			faction = "Infected",
			
			danger = jcms.NPC_DANGER_RAREBOSS,
			cost = 5, -- the 'cost' of spawning this npc. Small cost means more NPCs. Big cost means this NPC will spawn alone.
			swarmWeight = 0.01, -- rarity of this NPC. 1 means normal. 2 means twice as common. 0.1 means 10 times rarer than everyone else. 0 means never spawns.
			swarmLimit = 1, -- How many of these can spawn in a single wave.
			
			portalSpawnWeight = 0.01, -- rarity of this NPC spawning from an NPC Portal (the black-hole type structures around the map). Set to 0 to never spawn from portals.
			aerial = false, -- Set to true to spawn NPC midair on the Airgraph, for example like gunships
			episodes = false, -- Set to true if it requires HL2 Episodes Content

			anonymous = false, -- true means this NPC does not contribute to softcap and doesnt get tracked by director.
			isStatic = false, -- true means this NPC is immobile, like zombie spawners and polyps. 

			class = "npc_vj_l4d2_tank", -- IN-GAME entity name, for example npc_combine_s or npc_alyx 
			bounty = 800, -- How much J credits you get for killing this NPC

			portalScale = 2, -- Scale of the glowing white circle portal effect before NPC spawns in.
			postSpawn = function(npc)
                npc:SetNWString("jcms_boss", "Infected_Tank2")
            end

		}

	end

	if SERVER then
		-- These sounds play when a lot of NPCs are approaching. For example the Combine have Overwatch voice.
		jcms.director_bigSwarmPhrases.Infected = {
			["path/to/sound.mp3"] = 1,
			["path/to/another_sound.mp3"] = 0.5 -- 0.5 means this phrase is 2 times more rare than others
		}
	end

	if CLIENT then
		jcms.bestiary.Infected_MaleZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d1/common/male_01.mdl", 

			bounty = 20, 
			health = 65, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",
		}

		jcms.bestiary.Infected_WorkerZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_roadcrew.mdl", 

			bounty = 30, 
			health = 65, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",	
		}

		jcms.bestiary.Infected_MudZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_mud.mdl", 

			bounty = 30, 
			health = 65, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",	
		}

		jcms.bestiary.Infected_CEDAZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_ceda.mdl", 

			bounty = 30, 
			health = 65, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",	
		}

		jcms.bestiary.Infected_ClownZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_clown.mdl", 

			bounty = 30, 
			health = 65, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",	
		}

		jcms.bestiary.Infected_SurvivorZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_fallen_survivor.mdl", 

			bounty = 75, 
			health = 150, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",
		}

		jcms.bestiary.Infected_RiotZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_riot.mdl", 

			bounty = 110, 
			health = 250, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",
		}

		jcms.bestiary.Infected_JimmyZombie = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/common/common_male_jimmy.mdl", 

			bounty = 350, 
			health = 1000, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			seq = "idle_neutral_01",
		}

		jcms.bestiary.Infected_Jockey = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/jockey.mdl", 

			bounty = 150, 
			health = 325, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

		jcms.bestiary.Infected_Hunter = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/hunter.mdl", 

			bounty = 200, 
			health = 250, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

		jcms.bestiary.Infected_Smoker = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/smoker.mdl", 

			bounty = 250, 
			health = 150, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

		jcms.bestiary.Infected_Spitter = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/spitter.mdl", 

			bounty = 125, 
			health = 100, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

		jcms.bestiary.Infected_Witch = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d2/witch.mdl", 

			bounty = 400, 
			health = 1000, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

		jcms.bestiary.Infected_Tank = {

			faction = "Infected", 
			mdl = "models/cpthazama/l4d1/hulk.mdl", 

			bounty = 800, 
			health = 6000, -- Use "healthbar" addons or wikis to find out how much health an NPC has.
			
		}

	end

end)
