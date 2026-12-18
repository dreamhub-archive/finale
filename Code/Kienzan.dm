mob/Admin3/verb/BrickSomeone(mob/M in world)
	set category="Admin"
	M.Bricks()
mob/Admin3/verb/BrickStorm()
	set category="Admin"
	var/obj/A=new/obj/attack/blast
	var/obj/B=new/obj/attack/blast
	var/obj/C=new/obj/attack/blast
	var/obj/D=new/obj/attack/blast
	var/obj/E=new/obj/attack/blast
	var/obj/F=new/obj/attack/blast
	var/obj/G=new/obj/attack/blast
	var/obj/H=new/obj/attack/blast
	var/obj/I=new/obj/attack/blast
	//---
	A.icon='Brick.dmi'
	B.icon='Brick.dmi'
	C.icon='Brick.dmi'
	D.icon='Brick.dmi'
	E.icon='Brick.dmi'
	F.icon='Brick.dmi'
	G.icon='Brick.dmi'
	H.icon='Brick.dmi'
	I.icon='Brick.dmi'
	//---
	A.loc=locate(x,y,z) //Center
	B.loc=locate(x,y+4,z) //Northern
	C.loc=locate(x,y-4,z) //Southern
	D.loc=locate(x+4,y,z) //Eastern
	E.loc=locate(x-4,y,z) //Western
	F.loc=locate(x-4,y+4,z) //Northwestern
	G.loc=locate(x+4,y+4,z) //Northeastern
	H.loc=locate(x-4,y-4,z) //Southwestern
	I.loc=locate(x+4,y-4,z) //Southeastern
	//---
	var/direction=input("Which direction?") as text
	A.name=direction
	B.name=direction
	C.name=direction
	D.name=direction
	E.name=direction
	F.name=direction
	G.name=direction
	H.name=direction
	I.name=direction
	//---
	spawn A.Brick_Storm()
	spawn B.Brick_Storm()
	spawn C.Brick_Storm()
	spawn D.Brick_Storm()
	spawn E.Brick_Storm()
	spawn F.Brick_Storm()
	spawn G.Brick_Storm()
	spawn H.Brick_Storm()
	spawn I.Brick_Storm()
	//---
	spawn(50) A.density=1
	spawn(50) B.density=1
	spawn(50) C.density=1
	spawn(50) D.density=1
	spawn(50) E.density=1
	spawn(50) F.density=1
	spawn(50) G.density=1
	spawn(50) H.density=1
	spawn(50) I.density=1
obj/proc/Brick_Storm()
	step(src,NORTHEAST)
	sleep(1)
	step(src,SOUTHEAST)
	sleep(1)
	step(src,SOUTHWEST)
	sleep(1)
	step(src,NORTHWEST)
	sleep(1)
	step(src,"[name]")
	step(src,"[name]")
	spawn(1) Brick_Storm()
mob/proc/Bricks()
	var/mob/A=new/mob/Shop(locate(x-10,y-10,z))
	missile('Brick.dmi',A,src)
	view(src)<<"[src] is hit by a brick and gets knocked out!"
	KO()
	sleep(rand(150,300))
	view(src)<<"[src] is hit by a brick and dies!"
	Death()
	spawn(100) del(A)
mob/var/farmerkwest
mob/Farmer_with_Shotgun
	icon='Farmer.dmi'
	name="Farmer with Shotgun"
	density=1
	verb/Talk()
		set src in oview(1)
		if(!usr.farmerkwest)
			usr.farmerkwest=1
			usr<<"[src]: i'll pay you 1000000 zenni if you get me a magical rice ball that is hidden 30 steps west of me! It grants you any wish if you eat it so dont eat it give it to me!"
			sleep(10)
			usr<<"[src]: HEY!"
			sleep(20)
			usr<<"[src]: ..."
			sleep(40)
			usr<<"[src]: Legend has it that... It will make you a super Saiyan 4... So... Make sure not to eat it... Ok, thats it..."
			new/obj/items/Rice(locate(x-30,y,z))
		else usr.Farmer()
mob/Doctor
	icon='Doctor.dmi'
	name="Doctor"
mob/Nurse
	icon='Nurse.dmi'
	name="Nurse"
mob/Fat_Albert
	icon='Fat Albert.dmi'
	name="Fat Albert"
obj/items/Rice
	icon='Rice.dmi'
	verb/Eat()
		usr.Farmer()
		del(src)
mob/proc/Farmer()
	for(var/mob/M) if(M.name=="Farmer with Shotgun")
		move=0
		KO=1
		M.loc=locate(x+6,y,z)
		view(usr)<<"Farmer with shotgun appears!"
		sleep(rand(30,60))
		view(usr)<<"Farmer with shotgun: ....................."
		sleep(rand(30,60))
		view(usr)<<"*POW POW POW POW POW*"
		missile('Bullet.dmi',M,usr)
		sleep(10)
		sight=1
		loc=locate(164,206,33)
		sleep(rand(30,60))
		sight=0
		view(usr)<<"Nurse: Doctor this isnt good..."
		sleep(rand(30,60))
		view(usr)<<"Doctor: I know... It... Looks like we may have to take drastic measures..."
		sleep(rand(30,60))
		view(usr)<<"Nurse: ........."
		sleep(rand(30,60))
		view(usr)<<"Doctor: Nurse. Hand me my chainsaw."
		sleep(rand(60,120))
		for(var/mob/B) if(B.z==z)
			if(B.name=="Fat Albert")
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				sleep(1)
				step(B,EAST)
				view(usr)<<"<font size=3>HAY HAY HAY!"
				sleep(rand(30,60))
				view(usr)<<"Nurse: ......"
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
				sleep(1)
				step(B,WEST)
		for(var/mob/C in oview(usr))
			if(C.name=="Nurse")
				for(var/mob/A in oview(usr))
					if(A.name=="Doctor")
						missile('Chainsaw.dmi',C,A)
		sleep(rand(30,60))
		sight=1
		icon='Wheelchair.dmi'
		sleep(rand(60,120))
		sight=0
		loc=locate(50,50,13)
		KO=0
		move=1
		usr<<"You wake up and find yourself in a wheelchair, your legs are chopped off..."
/*
Unblockable
Has a chance to decrease the opponents ki as well because of limb damage.
Drains a static amount of the usr's ki plus an additional 10%
Moves in a zig-zag pattern to confuse targets and make it harder to dodge
*/
obj/var/deflectable=1
obj/KiAttacks/Kienzan
	icon='Kienzan.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"This attack is very powerful and is unblockable, it drains a large chunk of your energy AND a percentage of your energy, which makes it more powerful but it will always have significant drain because of that. It moves in a zig-zag pattern to confuse the opponent so they dont know which way to move in order to dodge."
	verb/Teach(mob/M in view(1,usr))
		set category=null
		if(M.Race!="Namekian"&&M.Race!="Ancient Namekian"&&M.Race!="God"&&M.Race!="Kanassa-Jin")
			if(usr.kimanip>=12)
				if(M.kimanip>=6)
					var/hasit
					for(var/obj/KiAttacks/Kienzan/A in M.contents) hasit=1
					if(!hasit)
						view(12,usr)<<"[usr] teaches [M] the Kienzan disc."
						M.contents+=new/obj/KiAttacks/Kienzan
					else usr<<"They already have this."
				else usr<<"Their ki manipulation isnt high enough to learn this."
			else usr<<"Your ki manipulation isnt high enough to teach this."
		else usr<<"[M.Race]'s cannot learn this.."
	Click()
		if(usr.Ki<100+(usr.MaxKi*0.1)) usr<<"You do not have enough energy for this powerful attack."
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=100+(usr.MaxKi*0.1)&&!usr.blasting)
			usr.blasting=1
			usr.move=0
			kixp+=16
			if(!firstfire)
				firstfire=1
				kinxt=usr.kinxt
			while(kixp>=kinxt)
				kixp-=kinxt
				kilevel+=1
				kinxt+=usr.kinxtadd
				usr.Learn_Attack()
				usr<<"<font color=yellow>[src] level +1"
			suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
			usr.kimanip+=(0.032*usr.kimanipmod)
			usr.Ki-=100+(usr.MaxKi*0.1)
			var/bicon=usr.bursticon
			bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
			var/image/I=image(icon='Kienzan.dmi')
			I.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
			I.pixel_y+=18
			usr.overlays+=I
			sleep(usr.refire)
			usr.overlays-=I
			var/bcolor='Kienzan.dmi'
			bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/obj/A=new/obj/attack/blast
			spawn if(A) A.Burnout()
			spawn if(A) A.ZigZag()
			A.icon=bcolor
			A.loc=locate(usr.x,usr.y,usr.z)
			A.density=1
			A.Pow=(usr.Pow+(kilevel/10))*45
			A.BP=usr.BP
			A.dir=usr.dir
			A.KiSetting=usr.KiSet
			A.owner=usr
			A.ownkey=usr.displaykey
			A.deflectable=0
			A.dir=usr.dir
			step(A,usr.dir)
			walk(A,usr.dir,2)
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.blasting=0
			usr.move=1
obj/proc/ZigZag()
	spawn while(src)
		if(dir==NORTH|dir==SOUTH)
			if(src) pixel_x+=16
			sleep(1)
			if(src) pixel_x-=16
			sleep(1)
			if(src) pixel_x-=16
			sleep(1)
			if(src) pixel_x+=16
		else if(dir==EAST|dir==WEST)
			if(src) pixel_y+=16
			sleep(1)
			if(src) pixel_y-=16
			sleep(1)
			if(src) pixel_y-=16
			sleep(1)
			if(src) pixel_y+=16
		else sleep(1)
obj/KiAttacks/Kill_Driver
	icon='BasenioBlast.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"The Baseniojin racial ability, it is just a ring of energy that when making contact with an opponent will cause them a bit of damage but also stun the opponent, it is far superior to the typical paralysis attack that some other races have. Also t cannot be deflected and will send whoever it hits flying."
	Click()
		if(usr.Ki<50)
			usr<<"You do not yet have enough energy."
			return
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=50&&!usr.blasting)
				usr.blasting=1
				kixp+=16
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.05*usr.kimanipmod)
				usr.Ki-=50
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				sleep(usr.refire)
				var/bcolor=usr.CBLASTICON
				bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
				var/obj/A=new/obj/attack/blast
				A.Burnout()
				A.paralysis=1
				A.deflectable=0
				A.shockwave=1
				A.icon='BasenioBlast.dmi'
				A.loc=locate(usr.x,usr.y,usr.z)
				A.density=1
				A.Pow=(usr.Pow+(kilevel/10))*20
				A.BP=usr.BP
				A.dir=usr.dir
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				A.dir=usr.dir
				step(A,usr.dir)
				walk(A,usr.dir,2)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0
obj/KiAttacks/Electric_Slime
	icon='BasenioBlast.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"The Rage Shenron ability, it is just a ring of energy that when making contact with an opponent will cause them a bit of damage but also stun the opponent, it is far superior to the typical paralysis attack that some other races have. Also it cannot be deflected and will send whoever it hits flying."
	Click()
		if(usr.Ki<50)
			usr<<"You do not yet have enough energy."
			return
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=50&&!usr.blasting)
				usr.blasting=1
				kixp+=16
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.05*usr.kimanipmod)
				usr.Ki-=50
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				sleep(usr.refire)
				var/bcolor=usr.CBLASTICON
				bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
				var/obj/A=new/obj/attack/blast
				A.Burnout()
				A.paralysis=1
				A.deflectable=0
				A.shockwave=1
				A.icon='BasenioBlast.dmi'
				A.loc=locate(usr.x,usr.y,usr.z)
				A.density=1
				A.Pow=(usr.Pow+(kilevel/10))*20
				A.BP=usr.BP
				A.dir=usr.dir
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				A.dir=usr.dir
				step(A,usr.dir)
				walk(A,usr.dir,2)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0

obj/KiAttacks/Nouva_Star
	icon='deathball.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"The Nouva Shenron ability, it is a large blast of fire sent at the foe, which usually incinterates them."
	Click()
		if(usr.Ki<50)
			usr<<"You do not yet have enough energy."
			return
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=50&&!usr.blasting)
				usr.blasting=1
				kixp+=16
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.05*usr.kimanipmod)
				usr.Ki-=50
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(20) usr.overlays-=I
				spawn(10) usr.overlays-=I
				spawn(10) usr.overlays-=I
				sleep(usr.refire)
				var/bcolor=usr.CBLASTICON
				bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
				var/obj/A=new/obj/attack/blast
				A.Burnout()
				A.paralysis=1
				A.deflectable=0
				A.shockwave=1
				A.icon='deathball.dmi'
				A.loc=locate(usr.x,usr.y,usr.z)
				A.density=1
				A.Pow=(usr.Pow+(kilevel/10))*20
				A.BP=usr.BP
				A.dir=usr.dir
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				A.dir=usr.dir
				step(A,usr.dir)
				walk(A,usr.dir,2)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0

obj/KiAttacks/Negative_Karma_Ball
	icon='deathball.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"The Syn Shenron ability, it is a large blast of negative karma sent at the foe, which usually deals massive damage to them, instantly destroying them most of the time."
	Click()
		if(usr.Ki<50)
			usr<<"You do not yet have enough energy."
			return
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=50&&!usr.blasting)
				usr.blasting=1
				kixp+=16
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.05*usr.kimanipmod)
				usr.Ki-=50
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(20) usr.overlays-=I
				spawn(10) usr.overlays-=I
				spawn(10) usr.overlays-=I
				sleep(usr.refire)
				var/bcolor=usr.CBLASTICON
				bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
				var/obj/A=new/obj/attack/blast
				A.Burnout()
				A.paralysis=1
				A.deflectable=0
				A.shockwave=1
				A.icon='deathball.dmi'
				A.loc=locate(usr.x,usr.y,usr.z)
				A.density=1
				A.Pow=(usr.Pow+(kilevel/10))*20
				A.BP=usr.BP
				A.dir=usr.dir
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				A.dir=usr.dir
				step(A,usr.dir)
				walk(A,usr.dir,2)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0

obj/KiAttacks/Eis_Beam
	icon='galacticgun.dmi'
	icon_state="origin"
	Wave=1
	var/KiReq=1
	var/WaveMult=5
	var/ChargeRate=2
	var/MaxDistance=120
	var/MoveDelay=9
	var/Piercer=0
	var/Sleeper=2
	verb/Description()
		set category=null
		usr<<"Eis Shenrons Eis Beam, an attack far superior to the standard energy wave in power, but it moves a lot slower, and charges a lot slower, and drains a lot more energy, it is also a purplish beam that resembles Galic Gun, except that it is made entirely of ice."
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon=usr.Glacticgunicon
				A.animate_movement=0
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
					var/distance=((A.Pow*kilevel-2)/50)
					if(distance>MaxDistance) distance=MaxDistance
					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,usr.dir)
					walk(A,usr.dir,MoveDelay)
					spawn(distance) del(A)
					streaming=1
					spawn while(streaming)
						sleep(Sleeper)
						if(usr.BPpcnt>130) sleep(Sleeper*2)
						if(prob(10)) usr.Blast_Gain()
						var/obj/B=new/obj/attack/blast/
						B.icon=usr.Glacticgunicon
						B.animate_movement=0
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

obj/KiAttacks/Pollute_Bomb
	icon='30.dmi'
	icon_state="30"
	verb/Description()
		set category=null
		usr<<"You can move this bomb around once its fired by pressing the directional keys, if you can make it hit then it is a very powerful attack that will also send your opponent flying. It is used by Haze Shenron, and it spreads pollution."
	Click()
		if(!usr.KO&&!usr.med&&!usr.train&&!usr.blasting&&!usr.Guiding)
			if(usr.Ki>=5)
				usr.blasting=1
				usr.Guiding=1
				kixp+=20
				usr.icon_state="Planet Destroyer"
				spawn(50) usr.icon_state=""
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.02*usr.kimanipmod)
				usr.Ki-=5
				usr.Pow+=(0.005*usr.PowMod)
				usr.move=0
				usr.MaxKi+=(0.005*usr.KiMod)
				var/bcolor='30.dmi'
				bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
				var/obj/A=new/obj/attack/blast/
				A.loc=locate(usr.x,(usr.y+1),usr.z)
				A.icon=bcolor
				A.icon_state="30"
				sleep(20)
				if(A)
					A.density=1
					A.kilevel=kilevel
					A.Pow=(((usr.Pow*5)+(kilevel/2)))*10
					A.BP=usr.BP
					A.KiSetting=usr.KiSet
					A.shockwave=1
					A.owner=usr
					A.ownkey=usr.displaykey
				usr.move=1
				usr.blasting=0
				usr.Blast_Gain()
				usr.Blast_Gain()
				sleep(usr.refire/8)
				if(A)
					A.density=0
					step(A,usr.dir)
					if(A) A.density=1
				while(A)
					sleep(usr.refire/10)
					step(A,usr.dir)
				usr.Guiding=0
				if(A) del(A)
			else usr<<"You dont have enough energy."

obj/KiAttacks/Hurricane_Fury
	var/maxdistance=30
	icon='28.dmi'
	icon_state="28"
	verb/Description()
		set category=null
		usr<<"This sends out many small energy balls surrounding your opponent, then sends them all flying at them at once. If all of them hit it is an extremely powerful attack, the higher the level the more balls are fired. This Hurricane of Blasts was used by Oceanus Shenron."
	Click()
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=200&&!usr.blasting)
			usr.blasting=1
			var/mob/M=input("Who?") as null|mob in view(usr)
			kixp+=30
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			if(!firstfire)
				firstfire=1
				kinxt=usr.kinxt
			while(kixp>=kinxt)
				kixp-=kinxt
				kilevel+=1
				kinxt+=usr.kinxtadd
				usr.Learn_Attack()
				usr<<"<font color=yellow>[src] level +1"
			suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
			usr.kimanip+=(0.01*usr.kimanipmod)
			var/bcolor='28.dmi'
			bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/balls=round(usr.kimanip+(kilevel/10)/100)
			if(balls<1) balls=1
			while(balls)
				balls-=1
				var/obj/A=new/obj/attack/blast/
				A.target=M
				A.loc=locate(usr.x,usr.y,usr.z)
				var/random2=rand(1,16)
				if(random2==1) step(A,NORTH)
				if(random2==2) step(A,SOUTH)
				if(random2==3) step(A,EAST)
				if(random2==4) step(A,WEST)
				if(random2==5) step(A,NORTHWEST)
				if(random2==6) step(A,NORTHEAST)
				if(random2==7) step(A,SOUTHWEST)
				if(random2==8) step(A,SOUTHEAST)
				spawn flick("Attack",usr)
				A.icon='28.dmi'
				A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
				A.icon_state="28"
				A.Pow=usr.Pow*3
				A.BP=usr.BP*3
				A.KiSetting=usr.KiSet
				A.owner=usr.name
				A.ownkey=usr.displaykey
				spawn(600) if(A) del(A)
				var/distance=rand(1,maxdistance)
				var/randomdirection=rand(1,8)
				while(distance)
					distance-=1
					if(A)
						if(prob(5)) sleep(1)
						if(randomdirection==1) step(A,NORTH)
						if(randomdirection==2) step(A,SOUTH)
						if(randomdirection==3) step(A,EAST)
						if(randomdirection==4) step(A,WEST)
						if(randomdirection==5) step(A,NORTHWEST)
						if(randomdirection==6) step(A,NORTHEAST)
						if(randomdirection==7) step(A,SOUTHWEST)
						if(randomdirection==8) step(A,SOUTHEAST)
			usr.Ki-=200
			var/sleeptime=usr.refire*10/(kilevel/10)/usr.kimanip
			if(sleeptime>300) sleeptime=300
			if(sleeptime<usr.refire*5) sleeptime=usr.refire*5
			sleep(sleeptime)
			for(var/obj/attack/blast/C) if(C.z==usr.z&&C.owner==usr.name)
				C.density=1
				if(C.target) spawn walk_towards(C,C.target,1)
			usr.blasting=0
		else usr<<"This requires atleast 2000 energy to use."