#define DEBUG
obj/KiAttacks/Energy_Wave
	icon='Beam1.dmi'
	icon_state="origin"
	Wave=1
	var/KiReq=0.2
	var/WaveMult=1
	var/ChargeRate=1
	var/MaxDistance=80
	var/MoveDelay=6
	var/Piercer=0
	var/Sleeper=2
	verb/Description()
		set category=null
		usr<<"A standard beam of energy, as far as other beams go this moves at an average speed, charges at an average rate, has average power, and not much energy drain, and average range"
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		usr.icon_state="Blast"
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon=usr.WaveIcon
				A.animate_movement=0
				A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
				A.density=0
				A.Pow=(usr.Pow+(kilevel/10))+(5*usr.PowMod)
				A.BP=(usr.BP*chargelvl)*0.1
				A.layer=MOB_LAYER+2
				A.KiSetting=usr.KiSet
				if(usr) A.owner=usr.name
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
						if(prob(10)&&usr.equipped&&A.BP<10000000) usr<<output("<font color=green>SCOUTER: [usr]'s energy level has risen to [A.BP/5]","default.battlewindow")
						if(chargelvl) usr<<"<[usr.SayColor]>[src] x[chargelvl]"
						sleep((usr.refire*15*ChargeRate*Sleeper)/usr.kimanip)
				else if(!streaming&&charging&&usr.blasting)
					usr.move=0
					charging=0
					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,usr.dir)
					walk(A,usr.dir,MoveDelay)
					var/distance=1
					if(A) distance=((A.Pow*kilevel-2)/50)
					if(distance>MaxDistance) distance=MaxDistance
					spawn(distance) del(A)
					streaming=1
					spawn while(streaming)
						sleep(Sleeper)
						if(usr.BPpcnt>150) sleep(Sleeper*2)
						if(prob(10)) usr.Blast_Gain()
						var/obj/B=new/obj/attack/blast/
						B.icon=usr.WaveIcon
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
						if(usr) B.owner=usr.name
						B.ownkey=usr.displaykey
						B.loc=locate(usr.x,usr.y,usr.z)
						step(B,usr.dir)
						spawn walk(B,usr.dir,MoveDelay)
						usr.Ki-=KiReq
						usr.move=0
				else
					charging=0
					streaming=0
					usr.icon_state=""
					usr.blasting=0
					chargelvl=0
					spawn(10) if(!usr.KO) usr.move=1
obj/Rift_Teleport/verb/Rift_Teleport()
	set category="Skills"
	var/image/I=image(icon='Black Hole.dmi',icon_state="full")
	switch(input("Person or Location?","",text) in list("Person","Location",))
		if("Location")
			var/xx=input("X Location?") as num
			var/yy=input("Y Location?") as num
			var/zz=input("Z Location?") as num
			oview(usr)<<"[usr] disappears into a  rift that disappears after they enter."
			spawn flick(I,usr)
			sleep(10)
			usr.loc=locate(xx,yy,zz)
			oview(usr)<<"[usr] appears out of a rift in time-space."
		else
			var/list/A=new/list
			for(var/mob/M) if(M.client) A.Add(M)
			var/Choice=input("Who?") in A
			oview(usr)<<"[usr] disappears into a rift that disappears after they enter."
			spawn flick(I,usr)
			sleep(10)
			for(var/mob/M) if(M==Choice) usr.loc=locate(M.x+rand(-1,1),M.y+rand(-1,1),M.z)
			oview(usr)<<"[usr] appears out of a rift in time-space."
obj/KiAttacks/var
	Wave
	chargelvl=0
	charging=0
	streaming
obj/var/WaveAttack
mob/var/WaveIcon='Mutant Aaya.dmi'
obj/KiAttacks/Shield
	icon='Shield Big.dmi'
	icon_state=""
	Click()
		set hidden=1
		if(!usr.blasting&&!usr.charging&&!usr.shielding&&usr.Ki>=((usr.MaxKi/2)/usr.shieldskill))
			usr.shielding=1
			usr.blasting=1
			usr.overlays+=usr.shieldcolor
		else
			usr.shielding=0
			usr.blasting=0
			usr.overlays-=usr.shieldcolor
mob/var/shielding
mob/var/shieldskill=1
mob/var/shieldcolor='Shield Big.dmi'
obj/KiAttacks/Power_Blitz
	icon='Shield Big.dmi'
	icon_state=""
	Wave=1
	var/KiReq=0.2
	var/WaveMult=5
	var/ChargeRate=1
	var/MaxDistance=160
	var/MoveDelay=9
	var/Piercer=0
	var/Sleeper=2
	verb/Description()
		set category=null
		usr<<"An attack special to Cyborg, it is powerful yet slow moving, but still doesnt drain much energy. Perfect for countering beam struggles."
	Click()
		var/BlitzIcon='Beam2.dmi'
		BlitzIcon+=rgb(usr.blastR,usr.blastG,usr.blastB)
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon=BlitzIcon
				A.animate_movement=0
				A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
				A.density=0
				A.Pow=(usr.Pow+(kilevel/10))+(5*usr.PowMod)
				A.BP=(usr.BP*chargelvl)*0.1
				A.layer=MOB_LAYER+2
				A.KiSetting=usr.KiSet
				if(usr) A.owner=usr.name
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
						B.icon=BlitzIcon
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
						if(usr) B.owner=usr.name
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
mob/var/tmp/hasenkumei
obj/GiveEnkumei/verb/GiveEnkumei(mob/M in oview(usr))
	set category="Other"
	if(!M.hasenkumei)
		M.hasenkumei=1
		M.contents+=new/obj/KiAttacks/Enkumei
		view(usr)<<"[usr] teaches [M] the Enkumei Dark Fire Wave."
	else usr<<"They already know it."
obj/KiAttacks/Enkumei
	icon='Enkumei.dmi'
	icon_state="origin"
	Wave=1
	var/KiReq=1
	var/WaveMult=20
	var/ChargeRate=0.5
	var/MaxDistance=160
	var/MoveDelay=4
	var/Piercer=0
	var/Sleeper=2
	verb/Description()
		set category=null
		usr<<"Probably one of the most forceful beams in the game, it also has average speed, good charge rate, good max range, and average everything else"
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon='Enkumei.dmi'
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
					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,usr.dir)
					walk(A,usr.dir,MoveDelay)
					var/distance=((A.Pow*kilevel-2)/50)
					if(distance>MaxDistance) distance=MaxDistance
					spawn(distance) del(A)
					streaming=1
					spawn while(streaming)
						sleep(Sleeper)
						if(usr.BPpcnt>150) sleep(Sleeper*2)
						if(prob(10)) usr.Blast_Gain()
						var/obj/B=new/obj/attack/blast/
						B.icon='Enkumei.dmi'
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