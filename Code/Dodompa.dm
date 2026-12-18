mob/var/Chaos_Rayicon='Dodompa.dmi'
obj/KiAttacks/Chaos_Ray
	icon='Beam4.dmi'
	icon_state="origin"
	Wave=1
	var/KiReq=1
	var/WaveMult=4
	var/ChargeRate=0.5
	var/MaxDistance=50
	var/MoveDelay=4
	var/Piercer=0
	var/Sleeper=2
	verb/Description()
		set category=null
		usr<<"This is the attack taught by the Crane Hermit, it is meant to be a counter move to the Samesamesa. It packs 25% less punch per charge than Samesamesa but it charges about 4x faster giving it an edge if used early before the Samesamesa can charge up. It moves very fast but its range isnt so great, its drain isnt very bad either"
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon=usr.Chaos_Rayicon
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
						if(prob(10)) for(var/mob/M in oview(usr)) if(M.equipped&&A.BP<10000000) M<<output("<font color=green>SCOUTER: [usr]'s energy level has risen to [A.BP/5]","default.battlewindow")
						if(prob(10)&&usr.equipped&&A.BP<10000000) usr<<"<font color=green>SCOUTER: [usr]'s energy level has risen to [A.BP/5]"
						if(chargelvl) usr<<"<[usr.SayColor]>[src] x[chargelvl]"
						sleep((usr.refire*15*ChargeRate*Sleeper)/usr.kimanip)
				else if(!streaming&&charging&&usr.blasting)
					usr.move=0
					charging=0
					A.loc=locate(usr.x,usr.y,usr.z)
					var/distance=((A.Pow*kilevel-2)/50)
					step(A,usr.dir)
					walk(A,usr.dir,MoveDelay)
					if(distance>MaxDistance) distance=MaxDistance
					spawn(distance) del(A)
					streaming=1
					spawn while(streaming)
						sleep(Sleeper)
						if(prob(10)) usr.Blast_Gain()
						var/obj/B=new/obj/attack/blast/
						B.icon=usr.Chaos_Rayicon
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
obj/Taiyoken/verb/Taiyoken()
	set category="Skills"
	if(!usr.blasting)
		usr.blasting=1
		usr.Ki*=0.7
		var/distance=round(usr.kimanip*2)
		if(distance>15) distance=15
		if(distance<1) distance=1
		for(var/turf/A in view(distance,usr))
			var/image/I=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
			A.overlays+=I
			spawn(5) A.overlays-=I
		sleep(5)
		for(var/mob/A in view(distance,usr))
			A<<"You are blinded by [usr]'s Taiyoken"
			A.sight=1
			sleep(600)
			A.sight=0
		sleep(usr.refire*5)
		usr.blasting=0
		usr.sight=0