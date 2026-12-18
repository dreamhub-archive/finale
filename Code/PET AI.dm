mob/Pet
	Saiba
		icon='DBZ.dmi'
		icon_state="Raikenman"
		RecordBP=1200
		Base_BP=1200
		MaxBP=1200
		BP=1200
		HP=100
		MaxKi=5
		Ki=5
		Str=15
		Pow=1
		Spd=10
		End=3
		Offense=10
		Defense=1
		GravMastered=30
		MaxBPpcnt=105
		MaxAnger=105
		BPMod=4
		KiMod=4
		PowMod=0.1
		StrMod=4
		SpdMod=4
		EndMod=4
		OffenseMod=4
		DefenseMod=4
		HPRegen=0.5
		KiRegen=0.2
		GravMod=0.2
		ZenkaiMod=1
		movespeed=5
		pet=1
		Player=0
		monster=0
		attackable=1
		move=1
mob/var/pet
mob/var/petmaster
mob/var/petxp=0
mob/var/petlvl=1
mob/proc/Pokevolve()
	petxp+=rand(1,10)
	if(petxp>=(petlvl*petlvl*5))
		petxp-=petlvl*petlvl*5
		petlvl+=1
		view(src)<<"[src] Levels up!"
		RecordBP*=1.2
		zanzoskill+=10
	for(var/obj/items/Raikenman_Seed/A) if(originator==A)
		A.SXP=petxp
		A.SLVL=petlvl
		A.SBP=petlvl/10
		A.suffix="Level [A.SLVL]"
mob/proc/Pet_AI()
	spawn while(src)
		if(HP<=0)
			view(src)<<"[src] is defeated..."
			for(var/obj/items/Raikenman_Seed/A) if(originator==A)
				A.saibaout=0

			del(src)
		if(!KO)
			Pokevolve()
			if(!Target)
				var/dostuff=1
				for(var/mob/M in view(4,src)) if(petmaster==M)
					dostuff=0
					break
				if(dostuff)
					for(var/mob/M) if(petmaster==M)
						z=M.z
						if(prob(20)) step_rand(src)
						else step_towards(src,M)
			if(Target)
				step_towards(src,Target)
				//Blasts--------
				if(prob(petlvl**3))
					var/bcolor='12.dmi'
					bcolor+=rgb(50,250,50)
					var/obj/A=new/obj/attack/blast/
					spawn(Pow+50) if(A) del(A)
					A.loc=locate(x,y,z)
					A.icon=bcolor
					A.icon_state="12"
					A.density=0
					A.Pow=Pow
					A.BP=BP
					A.KiSetting=1
					A.owner=src
					step(A,dir)
					walk(A,dir,2)
					A.density=1
				//--------------
				var/confirmtarget=0
				for(var/mob/M)
					if(M.z==z&&Target==M)
						confirmtarget=1
						break
				if(!confirmtarget) Target=null
		sleep(movespeed)