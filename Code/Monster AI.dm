mob/var/mob/Target
mob/Enemy/New()
	..()
	spawn Mob_AI()
	spawn Res=End
mob/proc/Mob_AI()
	if(Player)
		spawn while(Apeshit&&Apeshitskill<10)
			if(!KO)
				if(!Target)
					step_rand(src)
					for(var/mob/M in oview(src)) if(M.client&&!Target&&!M.KO)
						Target=M
						break
				if(Target)
					step_towards(src,Target)
					var/confirmtarget=0
					for(var/mob/M in oview(src))
						if(M.z==z&&M.Player&&Target==M)
							confirmtarget=1
							break
					if(!confirmtarget) Target=null
				//Blasts--------
				if(prob(kimanip*10))
					var/bcolor='12.dmi'
					bcolor+=rgb(blastR,blastG,blastB)
					var/obj/A=new/obj/attack/blast/
					spawn(Pow+50) if(A) del(A)
					A.loc=locate(x,y,z)
					A.icon=bcolor
					A.icon_state="12"
					A.density=1
					A.Pow=Pow
					A.BP=BP
					A.KiSetting=0
					A.owner=src
					if(client) A.ownkey=displaykey
					step(A,dir)
					walk(A,dir,2)
				//--------------
			sleep(refire/2)
	if(monster)
		spawn while(src)
			if(HP<=0&&!KO) spawn KO()
			if(name=="Guardian")
				if(!KO)
					if(!Target)
						for(var/mob/M in oview(3)) if(M.z==z&&M.Player&&!Target)
							if(!sim) Target=M
							else Target=targetmob
					if(Target)
						step_towards(src,Target)
						var/confirmtarget=0
						for(var/mob/M in oview(3))
							if(M.z==z&&M.Player&&Target==M)
								confirmtarget=1
								break
						if(!confirmtarget) Target=null
			else if(!KO)
				if(!Target)
					if(SeedSaiba) del(src)
					step_rand(src)
					for(var/mob/M in oview(6)) if(M.z==z&&M.Player&&!Target)
						if(!sim) Target=M
						else Target=targetmob
				if(Target)
					step_towards(src,Target)
					var/confirmtarget=0
					for(var/mob/M in oview(6))
						if(M.z==z&&M.Player&&Target==M)
							confirmtarget=1
							break
					if(!confirmtarget) Target=null
			if(Target) sleep(movespeed)
			else sleep(movespeed*rand(8,12))