obj/KiAttacks/Final_Flash
	icon='Final Flash.dmi'
	icon_state="origin"
	Wave=1
	var/KiReq=10
	var/WaveMult=50
	var/ChargeRate=10
	var/MaxDistance=240
	var/MoveDelay=12
	var/Piercer=0
	var/Sleeper=12
	var/Size=64
	verb/Description()
		set category=null
		usr<<"Probably the -most- powerful beam in the game, and the largest. But it sacrifices a lot to get its high power. It drains a lot of energy, moves extremely slow, and charges extremely slow"
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon='Final Flash.dmi'
				A.animate_movement=0
				A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
				A.density=0
				A.Pow=(usr.Pow+(kilevel/10))+(5*usr.PowMod)
				A.BP=(usr.BP*chargelvl)*0.1
				A.layer=MOB_LAYER+2
				A.KiSetting=usr.KiSet
				A.owner=usr.name
				A.ownkey=usr.displaykey
				A.WaveAttack=1
				A.piercer=Piercer
				if(!charging&&!usr.blasting)
					charging=1
					usr.blasting=1
					usr.move=0
					spawn(10) while(charging|streaming|usr.blasting)
						sleep(1)
						if(prob(10))
							kixp+=1
							if(!firstfire)
								firstfire=1
								kinxt=usr.kinxt
							if(kixp>=kinxt)
								kixp-=kinxt
								kilevel+=1
								kinxt+=usr.kinxtadd
								usr.Learn_Attack()
								usr<<"<font color=yellow>[src] level +1"
							suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
						if(usr.KO|usr.Ki<KiReq)
						 charging=0
						 streaming=0
						 usr.blasting=0
						 chargelvl=0
						 spawn(10) if(!usr.KO) usr.move=1
						 usr<<"You lose the energy you were charging."
					spawn while(charging&&!streaming)
						if(chargelvl>=1) if(A) A.BP=((usr.BP*chargelvl)*4)
						chargelvl+=1
						usr.Ki-=1
						if(prob(10)) for(var/mob/M in oview(usr)) if(M.equipped&&A.BP<10000000) M<<"<font color=green>SCOUTER: [usr]'s energy level has risen to [A.BP/5]"
						if(prob(10)&&usr.equipped&&A.BP<10000000) usr<<"<font color=green>SCOUTER: [usr]'s energy level has risen to [A.BP/5]"
						if(chargelvl) usr<<"<[usr.SayColor]>[src] x[chargelvl]"
						sleep((usr.refire*15*ChargeRate*Sleeper)/usr.kimanip)
				else if(!streaming&&charging&&usr.blasting)
					usr.move=0
					charging=0

					var/scale=Size
					var/xtiles
					var/ytiles
					var/disposition
					if(scale==32) disposition=32
					if(scale==64) disposition=48
					if(scale==128) disposition=80
					if(scale==256) disposition=144
					if(scale==512) disposition=272
					if(Size>32)
						scale=Size
						xtiles=(scale*0.03125)
						ytiles=xtiles
						var/icon/I=new(A.icon)
						I.Scale(scale,scale)
						while(ytiles>0)
							if(prob(20)) sleep(1)
							A.overlays+=image(icon=I,icon_state="[A.icon_state] [xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
							xtiles-=1
							if(!xtiles)
								ytiles-=1
								xtiles=(scale*0.03125)
						A.icon=null

					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,usr.dir)
					walk(A,usr.dir,MoveDelay)
					var/distance=((A.Pow*kilevel-2)/50)
					if(distance>MaxDistance) distance=MaxDistance
					spawn(distance) del(A)
					streaming=1
					spawn while(streaming)
						sleep(Sleeper)
						if(prob(10)) usr.Blast_Gain()
						var/obj/B=new/obj/attack/blast/
						B.icon='Final Flash.dmi'
						B.animate_movement=0
						B.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
						B.layer=MOB_LAYER+3
						B.icon_state="origin"
						B.density=0
						B.WaveAttack=1
						B.piercer=Piercer
						B.Pow=(usr.Pow+(kilevel/10))+(5*usr.PowMod)
						distance=((B.Pow*kilevel-2)/50)
						if(distance>MaxDistance) distance=MaxDistance
						spawn(distance) del(B)
						B.BP=(usr.BP*chargelvl)*0.1*WaveMult*ChargeRate
						B.KiSetting=usr.KiSet
						spawn(MoveDelay) if(B) B.layer=MOB_LAYER+1
						B.owner=usr.name
						B.ownkey=usr.displaykey

						if(Size>32)
							xtiles=(scale*0.03125)
							ytiles=xtiles
							var/icon/Z=new(B.icon)
							Z.Scale(scale,scale)
							while(ytiles>0)
								if(prob(20)) sleep(1)
								B.overlays+=image(icon=Z,icon_state="[B.icon_state] [xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
								xtiles-=1
								if(!xtiles)
									ytiles-=1
									xtiles=(scale*0.03125)
							B.icon=null

						B.loc=locate(usr.x,usr.y,usr.z)
						step(B,usr.dir)
						spawn walk(B,usr.dir,MoveDelay)
						usr.Ki-=KiReq
						usr.move=0
				else
					charging=0
					streaming=0
					usr.blasting=0
					chargelvl=0
					spawn(10) if(!usr.KO) usr.move=1