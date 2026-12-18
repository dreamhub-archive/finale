mob/var
	ShinkenMastery=1
	ShinkenMod=1
	ShinkenBP
obj/Shinken/verb/Shinken()
	set category="Skills"
	if(usr.ShinkenBP) usr.ShinkenRevert()
	else if(!usr.ShinkenBP&&!usr.powerup&&!usr.KO)
		var/amount=input("Shinken multiple. (You have Shinken x[usr.ShinkenMastery] mastered)") as num
		if(amount<1) amount=1
		amount=round(amount)
		if(!usr.ShinkenBP)
			if(amount>=usr.ShinkenMastery*0.5)
				usr.overlays+='Aura Kaioken.dmi'
				view(usr)<<"A bright red aura bursts all around [usr]."
			else usr<<"You begin using Shinken, an aura does not appear because this level of Shinken is effortless to you."
			usr.ShinkenBP=1000*usr.ShinkenMastery*amount
			usr.Spd*=2
			usr.SpdMod*=2
			usr.Defense*=0.5
			usr.DefenseMod*=0.5
			usr.kimanip+=5
			usr.zanzoskill+=100
mob/proc/ShinkenRevert()
	src<<"You stop using Shinken."
	ShinkenBP=0
	Spd*=0.5
	SpdMod*=0.5
	Defense*=2
	DefenseMod*=2
	kimanip-=5
	zanzoskill-=100
	overlays-='Aura Kaioken.dmi'
mob/proc/Body_Parts()
	var/obj/items/A=new/obj/items/Head
	var/obj/items/B=new/obj/items/Limb
	var/obj/items/C=new/obj/items/Torso
	var/obj/items/D=new/obj/items/Guts
	var/obj/items/E=new/obj/items/Limb
	var/obj/items/F=new/obj/items/Limb
	var/obj/items/G=new/obj/items/Limb
	A.dir=pick(NORTH,SOUTH,EAST,WEST)
	B.dir=pick(NORTH,SOUTH,EAST,WEST)
	C.dir=pick(NORTH,SOUTH,EAST,WEST)
	D.dir=pick(NORTH,SOUTH,EAST,WEST)
	E.dir=pick(NORTH,SOUTH,EAST,WEST)
	F.dir=pick(NORTH,SOUTH,EAST,WEST)
	G.dir=pick(NORTH,SOUTH,EAST,WEST)
	A.name="[src]'s [A]"
	B.name="[src]'s [B]"
	C.name="[src]'s [C]"
	D.name="[src]'s [D]"
	E.name="[src]'s [E]"
	F.name="[src]'s [F]"
	C.name="[src]'s [G]"
	A.loc=loc
	B.loc=loc
	C.loc=loc
	D.loc=loc
	E.loc=loc
	F.loc=loc
	G.loc=loc
	A.x+=rand(-8,8)
	A.y+=rand(-8,8)
	B.x+=rand(-8,8)
	B.y+=rand(-8,8)
	C.x+=rand(-8,8)
	C.y+=rand(-8,8)
	D.x+=rand(-8,8)
	D.y+=rand(-8,8)
	E.x+=rand(-8,8)
	E.y+=rand(-8,8)
	F.x+=rand(-8,8)
	F.y+=rand(-8,8)
	G.x+=rand(-8,8)
	G.y+=rand(-8,8)
	Death()
obj/items
	Head
		New()
			..()
			pixel_y+=rand(-32,32)
			pixel_x+=rand(-32,32)
		icon='Body Parts.dmi'
		icon_state="Head"
		verb
			Eat()
				if(usr.dead==0)
					usr.Senzu+=1
					usr<<"You eat the [src] and die!"
					view(6)<<"[usr] eats the [src] and explodes!"
					usr.Body_Parts()
					del(src)
	Limb
		New()
			..()
			pixel_y+=rand(-32,32)
			pixel_x+=rand(-32,32)
		icon='Body Parts.dmi'
		icon_state="Limb"
		verb
			Eat()
				if(usr.dead==0)
					usr.Senzu+=1
					usr<<"You eat the [src] and die!"
					view(6)<<"[usr] eats the [src] and explodes!"
					usr.Body_Parts()
					del(src)
	Torso
		New()
			..()
			pixel_y+=rand(-32,32)
			pixel_x+=rand(-32,32)
		icon='Body Parts.dmi'
		icon_state="Torso"
		verb
			Eat()
				if(usr.dead==0)
					usr.Senzu+=1
					usr<<"You eat the [src] and die!"
					view(6)<<"[usr] eats the [src] and explodes!"
					usr.Body_Parts()
					del(src)
	Guts
		New()
			..()
			pixel_y+=rand(-32,32)
			pixel_x+=rand(-32,32)
		icon='Body Parts.dmi'
		icon_state="Guts"
		verb
			Eat()
				if(usr.dead==0)
					usr.Senzu+=1
					usr<<"You eat the [src] and die!"
					view(6)<<"[usr] eats the [src] and explodes!"
					usr.Body_Parts()
					del(src)
mob/var/ChargeState="1"
mob/proc/AddChargeOverlay()
	var/obj/I=new/obj
	I.layer=MOB_LAYER+99
	I.icon='BlastCharges.dmi'
	I.icon_state=ChargeState
	I.icon+=rgb(blastR,blastG,blastB)
	overlays+=I
	sleep(10)
	while(blasting) sleep(1)
	overlays-=I
	if(I) del(I)
mob/var/Samesamesaicon
obj/KiAttacks/Samesamesa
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
		usr<<"An attack far superior to the standard energy wave in power, but it moves a lot slower, and charges a lot slower, and drains a lot more energy"
	Click()
		for(var/obj/KiAttacks/A in usr.contents) if(A.Wave&&A!=src) if(A.charging|A.streaming|A.chargelvl) return
		spawn usr.AddChargeOverlay()
		if(!usr.med&&!usr.train&&!usr.KO)
			if(usr.Ki>=KiReq)
				var/obj/A=new/obj/attack/blast
				A.icon=usr.Samesamesaicon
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
						B.icon=usr.Samesamesaicon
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
obj/God_Revive/verb/God_Revive(mob/M in world)
	set category="Skills"
	if(!usr.dead)
		if(M==usr) usr<<"You cannot revive yourself."
		else if(M.dead)
			switch(input(usr,"This will revive one dead person and bring them back to your location, But it has a 25% chance of killing you as well.","",text) in list ("No","Yes",))
				if("Yes")
					usr<<"You revive [M] and bring them to your location!"
					M.dead=0
					M.overlays-='Halo.dmi'
					M<<"[usr] has brought you back to the living world!"
					M.loc=locate(usr.x,usr.y,usr.z)
					var/deathchance=rand(1,10)
					if(deathchance==2)
						view(6)<<"[usr] dies from his attempt to bring [M] back to life!"
						usr.Death()
		else usr<<"They are not dead."
	else usr<<"You must be alive to revive someone."

obj/Demon_Revive/verb/Demon_Revive(mob/M in world)
	set category="Skills"
	if(!usr.dead)
		if(M==usr) usr<<"You cannot revive yourself."
		else if(M.dead)
			switch(input(usr,"This will revive one dead person and bring them back to your location, But it has a 25% chance of killing you as well.","",text) in list ("No","Yes",))
				if("Yes")
					usr<<"You revive [M] and bring them to your location!"
					M.dead=0
					M.overlays-='Halo.dmi'
					M<<"[usr] has brought you back to the living world!"
					M.loc=locate(usr.x,usr.y,usr.z)
					var/deathchance=rand(1,10)
					if(deathchance==2)
						view(6)<<"[usr] dies from his attempt to bring [M] back to life!"
						usr.Death()
		else usr<<"They are not dead."
	else usr<<"You must be alive to revive someone."
//Changing of blasts...
mob/verb/ChangeBlasts()
	set category="Other"
	var/currentlyusing
	for(var/obj/A in contents) if(istype(A,/obj/blastchoice)) currentlyusing=1
	var/howmany=0
	if(!currentlyusing) while(howmany<38)
		sleep(1)
		howmany+=1
		var/obj/A=new/obj/blastchoice
		A.icon = 'AllBlasts.dmi'
		/*if(howmany==1) A.icon='1.dmi'
		if(howmany==2) A.icon='2.dmi'
		if(howmany==3) A.icon='3.dmi'
		if(howmany==4) A.icon='4.dmi'
		if(howmany==5) A.icon='5.dmi'
		if(howmany==6) A.icon='6.dmi'
		if(howmany==7) A.icon='7.dmi'
		if(howmany==8) A.icon='8.dmi'
		if(howmany==9) A.icon='9.dmi'
		if(howmany==10) A.icon='10.dmi'
		if(howmany==11) A.icon='11.dmi'
		if(howmany==12) A.icon='12.dmi'
		if(howmany==13) A.icon='13.dmi'
		if(howmany==14) A.icon='14.dmi'
		if(howmany==15) A.icon='15.dmi'
		if(howmany==16) A.icon='16.dmi'
		if(howmany==17) A.icon='17.dmi'
		if(howmany==18) A.icon='18.dmi'
		if(howmany==19) A.icon='19.dmi'
		if(howmany==20) A.icon='20.dmi'
		if(howmany==21) A.icon='21.dmi'
		if(howmany==22) A.icon='22.dmi'
		if(howmany==23) A.icon='23.dmi'
		if(howmany==24) A.icon='24.dmi'
		if(howmany==25) A.icon='25.dmi'
		if(howmany==26) A.icon='26.dmi'
		if(howmany==27) A.icon='27.dmi'
		if(howmany==28) A.icon='28.dmi'
		if(howmany==29) A.icon='29.dmi'
		if(howmany==30) A.icon='30.dmi'
		if(howmany==31) A.icon='31.dmi'
		if(howmany==32) A.icon='32.dmi'
		if(howmany==33) A.icon='33.dmi'
		if(howmany==34) A.icon='34.dmi'
		if(howmany==35) A.icon='35.dmi'
		if(howmany==36) A.icon='36.dmi'
		if(howmany==37) A.icon='37.dmi'
		if(howmany==38) A.icon='38.dmi'*/
		A.icon_state="[howmany]"
		contents+=A
mob/var/tmp/Blastchoice=0
mob/verb/ChangeAura()
	set category="Other"
	var/currentlyusing
	for(var/obj/A in contents) if(istype(A,/obj/aurachoice)) currentlyusing=1
	var/howmany=0
	if(!currentlyusing) while(howmany<8)
		sleep(1)
		howmany+=1
		var/obj/A=new/obj/aurachoice
		if(howmany==1) A.icon='SandAura.dmi'
		if(howmany==2) A.icon='CustomAura.dmi'
		if(howmany==3) A.icon='Aura Normal.dmi'
		if(howmany==4) A.icon='AuraKiia.dmi'
		if(howmany==5) A.icon='FlameAura.dmi'
		if(howmany==6) A.icon='SNj Elec.dmi'
		if(howmany==7) A.icon='Mutant Aura.dmi'
		if(howmany==8) A.icon='LightningAura.dmi'
		A.icon_state="[howmany]"
		contents+=A
mob/var/tmp/aurachoice=0
obj/aurachoice/Click()
	if(!usr.aurachoice)
		usr.aurachoice=0
		usr<<"Aura Chosen."
		usr.AURA=icon
		for(var/obj/A in usr.contents) if(istype(A,/obj/aurachoice)) if(A!=src) del(A)
		spawn(20) del(src)
obj/blastchoice/Click()
	if(!usr.Blastchoice)
		usr.Blastchoice+=1
		usr<<"First blast type chosen, choose a secondary."
		usr.BLASTICON=icon
		usr.BLASTSTATE=icon_state
	else
		usr.Blastchoice=0
		usr<<"Second blast type chosen. Done."
		usr.CBLASTICON=icon
		usr.CBLASTSTATE=icon_state
		for(var/obj/A in usr.contents) if(istype(A,/obj/blastchoice)) if(A!=src) del(A)
		spawn usr.ChangeBeams()
		spawn(20) del(src)
obj/beamchoice
	New()
		..()
		icon_state="head"
	Click()
		usr.WaveIcon=icon
		for(var/obj/beamchoice/A in usr.contents) if(A!=src) del(A)
		del(src)
mob/proc/ChangeBeams()
	var/howmany=0
	while(howmany<12)
		sleep(1)
		howmany+=1
		var/obj/A=new/obj/beamchoice
		if(howmany==1) A.icon='Beam1.dmi'
		if(howmany==2) A.icon='Beam2.dmi'
		if(howmany==3) A.icon='Beam3.dmi'
		if(howmany==4) A.icon='Beam4.dmi'
		if(howmany==5) A.icon='Makkankosappo4.dmi'
		if(howmany==6) A.icon='Enkumei.dmi'
		if(howmany==7) A.icon='Beam5.dmi'
		if(howmany==8) A.icon='Beam6.dmi'
		if(howmany==9) A.icon='Beam9.dmi'
		if(howmany==10) A.icon='Beam10.dmi'
		if(howmany==11) A.icon='Beam11.dmi'
		if(howmany==12) A.icon='Beam12.dmi'

		contents+=A
//---------------------
mob/var/tmp
	blasting=0
	charging=0
	firable=0
mob/var
	CBLASTICON='AllBlasts.dmi'
	kimanip=1 //governs all ki attacks.
	kimanipmod=1
	hasblast1
	hasblast2
	hasblast3
	hasblast4
	hasblast5
	hasblast6
	hasblast7
	hasblast8
	hasblast9
	hasblast10
	hasblast11
	hasblast14
	kinxt=10
	kinxtadd=1
obj/proc/Burnout() spawn(300) if(src) del(src)
mob/proc/Learn_Attack() //Lets a Player learn a new energy attack randomly per level
	//10% chance per level to learn a new one.
	var/chance=rand(1,10) //Last time I tested this I got all attacks by the time the total level
	//was 140 across all attacks.
	if(chance==10)
		var/whichone=rand(1,14)
		if(whichone==1&&!usr.hasblast1)
			usr.hasblast1=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/Blast
		else if(whichone==2&&!usr.hasblast2&&!usr.legendary)
			if(usr.Race=="Cyborg"|usr.Race=="Ancient Namekian"|usr.Race=="Kanassa-Jin"|usr.Race=="Human"|usr.Class=="Earth-Halfie"|usr.Race=="Changeling"|usr.Race=="Alien"|usr.Race=="Cyborg"|usr.Class=="Legendary"|usr.Race=="Bio-Android"|usr.Race=="Meta")
				if(usr.Class!="Reibi")
					usr.hasblast2=1
					usr<<"You have learned a new attack."
					usr.contents+=new/obj/KiAttacks/Shield
		else if(whichone==3&&!usr.hasblast3&&!usr.legendary) //Legendary cannot learn Shockwave
			usr.hasblast3=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/Shockwave
		else if(whichone==4&&!usr.hasblast4&&!usr.legendary) //Legendary cannot learn Guidebomb
			usr.hasblast4=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/Guide_Bomb
		else if(whichone==5&&!usr.hasblast5)
			if(usr.Race=="Cyborg"|usr.Race=="Reibi"|usr.Race=="Human"|usr.Race=="Namekian"|usr.Race=="Torndat"|usr.Race=="Alien"|usr.Race=="Changeling"|usr.Race=="Majin"|usr.Race=="Bio-Android"|usr.Race=="Demon"|usr.Race=="Android"|usr.Race=="Meta")
				usr.hasblast5=1
				usr<<"You have learned a new attack."
				usr.contents+=new/obj/KiAttacks/Piercer_Ray
		else if(whichone==6&&!usr.hasblast6)
			usr.hasblast6=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/Barrage
		else if(whichone==7&&!usr.hasblast7)
			usr.hasblast7=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/SpinBlast
		else if(whichone==8&&!usr.hasblast8)
			if(usr.Race=="Ancient Namekian"|usr.Race=="Kanassa-Jin"|usr.Race=="Reibi"|usr.Race=="Human"|usr.Race=="Namekian"|usr.Race=="Torndat"|usr.Race=="Alien"|usr.Race=="Changeling"|usr.Race=="God"|usr.Race=="Majin"|usr.Race=="Bio-Android")
				usr.hasblast8=1
				usr<<"You have learned a new attack."
				usr.contents+=new/obj/KiAttacks/Paralysis
		else if(whichone==9&&!usr.hasblast9) //Legendary cannot learn Explosion
			usr.hasblast9=1
			usr<<"You have learned a new attack."
			if(!usr.legendary) usr.contents+=new/obj/KiAttacks/Explosion
			else
				var/obj/KiAttacks/BusterBarrage/A=new/obj/KiAttacks/BusterBarrage
				A.REFIRE/=2
				usr.contents+=A
		else if(whichone==10&&!usr.hasblast10)
			usr.hasblast10=1
			usr<<"You have learned a new attack."
			usr.contents+=new/obj/KiAttacks/Energy_Wave
		else if(whichone==11&&!usr.hasmegaburst)
			if(Race=="Ancient Namekian"|Race=="Kanassa-Jin"|Race=="Human"|Race=="Namekian"|Race=="Alien"|Race=="Majin"|Race=="Spicer"|Race=="Meta")
				if(Class!="Reibi")
					hasmegaburst=1
					contents+=new/obj/KiAttacks/MegaBurst
					usr<<"You have learned a new attack."
		else if(whichone==12&&!usr.hashomingfinisher)
			if(Race=="Kanassa-Jin"|Race=="Human"|Race=="Namekian"|Race=="Alien")
				if(Class!="Reibi")
					hashomingfinisher=1
					contents+=new/obj/KiAttacks/HomingFinisher
					usr<<"You have learned a new attack."
		else if(whichone==14&&!usr.hasblast14)
			if(Race=="Namekian"|Race=="Ancient Namekian"|Race=="Changling"&&Class=="Koola Type"|Race=="Demon"|Race=="Meta")
				usr.hasblast14=1
				usr<<"You have learned a new attack."
				contents+=new/obj/KiAttacks/Eye_Beams
mob/var/Frozen
obj/TimeFreeze/verb/Freeze()
	set category="Skills"
	usr.overlays+='TimeFreeze.dmi'
	spawn(10) usr.overlays-='TimeFreeze.dmi'
	for(var/mob/A in oview(usr)) if(!A.Frozen&&A.client)
		sleep(10)
		usr.Ki*=0.5
		A.Frozen=1
		missile('TimeFreeze.dmi',usr,A)
		A.overlays+='TimeFreeze.dmi'
mob/var
	tmp/usingExplosion
	Explosionon
obj/KiAttacks
	suffix="Level 0 (0/0)"
	Explosion
		icon='Explosion.dmi'
		icon_state=""
		var/setting=1
		verb/Settings()
			set category=null
			usr<<"This is used to set the Explosion radius, by default it is the max level. Set the level of destructions between 1 and the max level. (current is [setting])"
			setting=input("") as num
			if(setting<1) setting=1
			if(setting>kilevel) setting=kilevel
		verb/Description()
			set category=null
			usr<<"This attack causes an Explosion on the ground, the high the level the bigger the Explosion"
		Click()
			if(!usr.Explosionon)
				usr<<"Explosion activated, click the ground to trigger."
				usr.Explosionon=1
			else
				usr<<"Explosion deactivated."
				usr.Explosionon=0
obj/var/mega
obj/Bump(turf/M)
	if(mega)
		if(istype(M,/turf))
			if(src.BP>=(M.Resistance+100)*100)
				M.Destroy()
obj/KiAttacks/MegaBurst
	icon='MegaBurst.dmi'
	icon_state="centerorigin"
	var/MainIcon='MegaBurst.dmi'
	verb/Description()
		set category=null
		usr<<"This attack packs huge single hit power, but takes a while to charge and is easy to dodge, it is very big though and very draining."
	Click()
		if(usr.Ki<200)
			usr<<"You do not have enough energy (2000 energy is needed.)"
			return
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=200&&!usr.blasting)
			kixp+=30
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
			usr.blasting=1
			usr.move=0
			var/bicon=usr.bursticon
			bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
			var/image/I=image(icon=bicon,icon_state=usr.burststate)
			usr.overlays+=I
			var/MasterIcon=MainIcon
			MasterIcon+=rgb(usr.blastR,usr.blastG,usr.blastB)
			sleep(usr.refire*5)
			var/amount=50
			var/distance=10
			while(amount)
				var/obj/A=new/obj
				A.KiSetting=usr.KiSet
				A.layer=MOB_LAYER+1
				A.icon=MasterIcon
				A.icon_state="center"
				//positioning / appearance
				A.loc=locate(usr.x,usr.y,usr.z)
				if(amount<=40&&amount>30)
					A.icon_state="outer1" //Middle Right
					if(usr.dir==NORTH) A.x+=1
					if(usr.dir==SOUTH) A.x-=1
					if(usr.dir==EAST) A.y-=1
					if(usr.dir==WEST) A.y+=1
					if(amount==40) A.icon_state="outer1head"
					else if(amount==31)
						A.icon=turn(A.icon,180)
						A.icon_state="outer1origin"
				else if(amount<=30&&amount>20)
					A.icon_state="outer2" //Outer Right
					if(usr.dir==NORTH) A.x+=2
					if(usr.dir==SOUTH) A.x-=2
					if(usr.dir==EAST) A.y-=2
					if(usr.dir==WEST) A.y+=2
					if(amount==30) A.icon_state="outer2head"
					else if(amount==21)
						A.icon=turn(A.icon,180)
						A.icon_state="outer2origin"
				else if(amount<=20&&amount>10)
					A.icon_state="outer1" //Middle Left
					if(usr.dir==NORTH) A.x-=1
					if(usr.dir==SOUTH) A.x+=1
					if(usr.dir==EAST) A.y+=1
					if(usr.dir==WEST) A.y-=1
					if(amount==20) A.icon_state="outer3head"
					else if(amount==11)
						A.icon=turn(A.icon,180)
						A.icon_state="outer3origin"
				else if(amount<=10)
					A.icon_state="outer2" //Outer Left
					if(usr.dir==NORTH) A.x-=2
					if(usr.dir==SOUTH) A.x+=2
					if(usr.dir==EAST) A.y+=2
					if(usr.dir==WEST) A.y-=2
					if(amount==10) A.icon_state="outer4head"
					else if(amount==1)
						A.icon=turn(A.icon,180)
						A.icon_state="outer4origin"
				//---
				A.density=0
				spawn(50) if(A) del(A)
				var/distance2=distance-1
				while(distance)
					step(A,usr.dir)
					if(amount==50) A.icon_state="centerorigin"
					else if(amount==41)
						A.icon=turn(A.icon,180)
						A.icon_state="centerorigin"
					distance-=1
				distance=distance2
				if(!distance) distance=10
				amount-=1
				if(usr.BP>=10000000)
					for(var/turf/T in view(1,A))
						if(!T.Water)
							if(BP>=(T.Resistance+100)*10)
								T.Destroy()
				for(var/mob/M in view(0,A)) if(M!=usr)
					var/dmg1=(usr.Pow*100)/M.End
					var/dmg2=((usr.BP+1)/(M.BP+1))*10
					var/dmg3=dmg1+dmg2
					var/dmg=dmg3
					M.HP-=dmg
			usr.overlays-=I
			spawn(50) usr.move=1
			usr.blasting=0
			usr.Ki-=200
mob/var/bursticon='Burst.dmi'
mob/var/burststate=""
obj/var/mob/target
obj/KiAttacks/HomingFinisher
	var/maxdistance=30
	icon='28.dmi'
	icon_state="28"
	verb/Description()
		set category=null
		usr<<"This sends out many small energy balls surrounding your opponent, then sends them all flying at them at once. If all of them hit it is an extremely powerful attack, the higher the level the more balls are fired"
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
			var/balls=round(usr.kimanip+(kilevel/10))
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
obj/KiAttacks/Spirit_Bomb
	var/SizeSetting=0
	icon='Sbomb.dmi'
	icon_state="Formed"
	verb/Description()
		set category=null
		usr<<"This is probably -the- strongest single hit attack in the game. This attack has the highest chance to take out Majins, Bios, Immortals, and other such beings, since a strong 1 hit attack is needed to finish them for good. It takes a while to build up and drains ALL of your ki, and travels slowly, but if you can make it hit its absolutely devastating, it is also unblockable. Its size grows with its power at certain points."
	verb/Settings()
		set category=null
		SizeSetting=input("Enter the size from stages 0 to 2, the bigger it is the longer it takes to charge, but stage 2 is 50% stronger than stage 1, and stage 3 is 125% stronger than stage 1, that is if they are direct hits. The outside parts of the center are always a stage below the core.") as num
		if(SizeSetting<0) SizeSetting=1
		if(SizeSetting>2) SizeSetting=2
		SizeSetting=round(SizeSetting)
	Click()
		if(!usr.KO&&!usr.med&&!usr.train&&!usr.blasting)
			if(usr.Ki>=(usr.MaxKi*0.9))
				usr.blasting=1
				usr.icon_state="Planet Destroyer"
				spawn(50) usr.icon_state=""
				kixp+=30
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
				usr.Ki-=(usr.MaxKi*0.9)
				usr.Pow+=(0.015*usr.PowMod)
				usr.move=0
				usr.MaxKi+=(0.015*usr.KiMod)
				var/icon/bcolor=new('SBomb.dmi')
				bcolor.Blend(rgb(0,0,0,200),ICON_ADD)
				var/obj/A=new/obj/attack/blast
				A.KiSetting=1
				A.density=1
				A.loc=locate(usr.x,(usr.y+1),usr.z)
				A.icon=bcolor
				usr<<"You feel the life force of the Planet flood into the Spirit Bomb!"
				flick("Forming",A)
				A.icon_state="Formed"
				sleep(60)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				A.deflectable=0
				A.shockwave=1
				A.kilevel=kilevel
				A.Pow=((usr.Pow*50)+(kilevel*5))
				A.BP=usr.BP
				for(var/mob/M) if(M.client&&M.med&&SizeSetting&&M.z==usr.z)
					M.overlays+='SBombGivePower.dmi'
					A.BP+=(M.BP/10)
					M.Ki*=0.9
					M<<"You feel a tenth of your energy slip away (A Spirit Bomb was charged just now on this Planet)."
					spawn(30) M.overlays-='SBombGivePower.dmi'
					spawn while(prob(60))
						var/obj/Z=new/obj
						Z.icon='Spirit.dmi'
						Z.loc=locate(M.x,M.y,M.z)
						step_rand(Z)
						walk(Z,NORTH)
						spawn(50) if(Z) del(Z)
						sleep(1)
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				A.mega=1
				if(SizeSetting)
					A.icon=null
					var/scale=64
					var/xtiles=(scale*0.03125)
					var/ytiles=xtiles
					var/disposition=48
					if(SizeSetting==1)
						var/amount=2
						while(amount)
							amount-=1
							var/obj/B=new/obj/attack/blast
							B.density=1
							B.deflectable=0
							B.shockwave=1
							B.kilevel=kilevel
							B.Pow=A.Pow
							B.BP=A.BP*1
							B.KiSetting=A.KiSetting
							B.owner=A.owner
							B.ownkey=A.ownkey
							B.mega=1
							if(amount==2)
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x-1,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y+2,usr.z)
							else
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x+1,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y,usr.z)
							B.y-=1
							walk(B,usr.dir,(usr.refire/4))
						A.BP*=1.5
						var/icon/I=new(bcolor)
						I.Scale(scale,scale)
						while(ytiles>0)
							sleep(1)
							A.overlays+=image(icon=I,icon_state="Formed [xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition,layer=MOB_LAYER+1)
							xtiles-=1
							if(!xtiles)
								ytiles-=1
								xtiles=(scale*0.03125)
						sleep(20)
					else
						var/amount=4
						while(amount)
							amount-=1
							var/obj/B=new/obj/attack/blast
							B.density=1
							B.deflectable=0
							B.shockwave=1
							B.kilevel=kilevel
							B.Pow=A.Pow
							B.BP=A.BP*1.5
							B.KiSetting=A.KiSetting
							B.owner=A.owner
							B.ownkey=A.ownkey
							B.mega=1
							if(amount==4)
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x+2,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y-1,usr.z)
							if(amount==3)
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x-2,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y+3,usr.z)
							if(amount==2)
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x-1,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y+2,usr.z)
							else
								if(usr.dir==NORTH|usr.dir==SOUTH) B.loc=locate(usr.x+1,usr.y+1,usr.z)
								else B.loc=locate(usr.x,usr.y,usr.z)
							B.y-=1
							walk(B,usr.dir,(usr.refire/4))
						scale=128
						disposition=80
						xtiles=(scale*0.03125)
						ytiles=xtiles
						A.BP*=2.25
						var/icon/I=new(bcolor)
						I.Scale(scale,scale)
						while(ytiles>0)
							sleep(1)
							A.overlays+=image(icon=I,icon_state="Formed [xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition,layer=MOB_LAYER+1)
							xtiles-=1
							if(!xtiles)
								ytiles-=1
								xtiles=(scale*0.03125)
					sleep(20)
				A.y-=1
				walk(A,usr.dir,(usr.refire/4))
				spawn while(A)
					if(A.mega)
						for(var/turf/T in view(1,A))
							if(prob(30))
								if(BP>=(T.Resistance+10)*100)
									T.Destroy()
					sleep(usr.refire/2)
				sleep(60)
				usr.blasting=0
				usr.move=1
				if(A)
					new /obj/BigCrater(locate(A.x,A.y,A.z))
					del(A)
			else usr<<"You need 90% Energy to do this."
mob/var/tmp/Guiding //Using a guided ability or not...
obj/KiAttacks/Guide_Bomb
	icon='30.dmi'
	icon_state="30"
	verb/Description()
		set category=null
		usr<<"You can move this bomb around once its fired by pressing the directional keys, if you can make it hit then it is a very powerful attack that will also send your opponent flying."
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

obj/KiAttacks/Barrage
	icon='18.dmi'
	icon_state="18"
	verb/Description()
		set category=null
		usr<<"At first this may just appear to be the basic ki attack, but the higher the level is the more blasts it fires at once beside each other."
	Click()
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=3&&!usr.blasting)
			usr.blasting=1
			usr.Ki-=3
			usr.Blast_Gain()
			kixp+=1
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
			usr.kimanip+=(0.002*usr.kimanipmod)
			var/bicon=usr.BLASTICON
			bicon+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/amount=7
			while(amount)
				var/obj/A=new/obj/attack/blast
				if(prob(((kilevel-2)*(kilevel-2))/50))
					A.icon=bicon
					A.Burnout()
					A.Pow=((usr.Pow*2)+(kilevel/10))
					A.BP=usr.BP
					A.icon_state=usr.BLASTSTATE
					A.owner=usr
					A.ownkey=usr.displaykey
					A.loc=locate(usr.x,usr.y,usr.z)
					A.dir=usr.dir
					A.KiSetting=usr.KiSet
					A.density=0
					if(amount==5)
						step(A,turn(usr.dir,45))
						if(A) A.dir=usr.dir
					if(amount==4)
						step(A,turn(usr.dir,-45))
						if(A) A.dir=usr.dir
					if(amount==3) step(A,usr.dir)
					if(amount==2) step(A,turn(usr.dir,45))
					if(amount==1) step(A,turn(usr.dir,-45))
					if(amount==6&&usr&&A)
						step(A,usr.dir)
						if(A) step(A,turn(usr.dir,45))
						if(A) step(A,A.dir)
					if(amount==7&&usr&&A)
						step(A,usr.dir)
						if(A) step(A,turn(usr.dir,-45))
						if(A) if(A.dir) step(A,A.dir)
				else if(A)
					A.icon=bicon
					A.Burnout()
					A.Pow=((usr.Pow*2)+(kilevel/10))
					A.BP=usr.BP
					A.icon_state=usr.BLASTSTATE
					A.owner=usr
					A.ownkey=usr.displaykey
					A.loc=locate(usr.x,usr.y,usr.z)
					A.dir=usr.dir
					A.KiSetting=usr.KiSet
					A.density=0
					step(A,usr.dir)
				if(A) A.density=1
				if(A) walk(A,A.dir,2)
				amount-=1
			sleep(usr.refire*0.2)
			usr.blasting=0


obj/KiAttacks/SpinBlast
	icon='18.dmi'
	icon_state="18"
	verb/Description()
		set category=null
		usr<<"This is exactly like barrage, except you spin around while doing it. The higher the level the more blasts fired."
	Click()
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=3&&!usr.blasting)
			usr.blasting=1
			usr.Ki-=3
			usr.Blast_Gain()
			kixp+=1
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
			usr.kimanip+=(0.002*usr.kimanipmod)
			var/bicon=usr.BLASTICON
			bicon+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/amount=7
			while(amount)
				var/obj/A=new/obj/attack/blast
				if(prob(((kilevel-2)*(kilevel-2))/50))
					A.icon=bicon
					A.Burnout()
					A.Pow=((usr.Pow*2)+(kilevel/10))
					A.BP=usr.BP
					A.icon_state=usr.BLASTSTATE
					A.owner=usr
					A.ownkey=usr.displaykey
					A.loc=locate(usr.x,usr.y,usr.z)
					A.dir=usr.dir
					A.KiSetting=usr.KiSet
					A.density=0
					if(amount==5)
						step(A,turn(usr.dir,45))
						if(A) A.dir=usr.dir
					if(amount==4)
						step(A,turn(usr.dir,-45))
						if(A) A.dir=usr.dir
					if(amount==3) step(A,usr.dir)
					if(amount==2) step(A,turn(usr.dir,45))
					if(amount==1) step(A,turn(usr.dir,-45))
					if(amount==6)
						step(A,usr.dir)
						if(A) step(A,turn(usr.dir,45))
						if(A) step(A,A.dir)
					if(amount==7)
						step(A,usr.dir)
						if(A) step(A,turn(usr.dir,-45))
						if(A) step(A,A.dir)
				else
					A.icon=bicon
					A.Burnout()
					A.Pow=((usr.Pow*2)+(kilevel/10))
					A.BP=usr.BP
					A.icon_state=usr.BLASTSTATE
					A.owner=usr
					A.ownkey=usr.displaykey
					A.loc=locate(usr.x,usr.y,usr.z)
					A.dir=usr.dir
					A.KiSetting=usr.KiSet
					A.density=0
					step(A,usr.dir)
				if(A) A.density=1
				if(A) walk(A,A.dir,2)
				amount-=1
			usr.dir=turn(usr.dir,45)
			sleep(usr.refire*0.2)
			usr.blasting=0
obj/KiAttacks
	suffix="Level 0 (0/0)"
	Shockwave
		icon='18.dmi'
		icon_state="18"
		verb/Description()
			set category=null
			usr<<"A simple fast firing attack that is used to knock your opponent backwards, its power and drain is average. It is invisible to most People but certain races that have high speed or very good senses can see them and dodge them easier."
		Click()
			if(!usr.med&&!usr.train)
				if(!usr.KO&&usr.Ki>=0.25&&!usr.blasting)
					usr.blasting=1
					kixp+=2.7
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
					usr.kimanip+=(0.002*usr.kimanipmod)
					usr.Ki-=0.5
					var/bcolor=usr.BLASTICON
					bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
					var/obj/A=new/obj/attack/blast/
					A.loc=locate(usr.x,usr.y,usr.z)
					A.invisibility=1
					A.Burnout()
					A.icon=bcolor
					A.icon_state=usr.BLASTSTATE
					A.density=1
					A.kilevel=kilevel
					A.shockwave=1
					A.Pow=(usr.Pow+(kilevel/10))
					A.BP=usr.BP
					A.KiSetting=usr.KiSet
					A.owner=usr
					A.ownkey=usr.displaykey
					walk(A,usr.dir,5)
					spawn(usr.refire)
					usr.blasting=0
mob/var
	BLASTICON='12.dmi'
	BLASTSTATE="12"
obj/KiAttacks/Basic
	icon='18.dmi'
	icon_state="18"
	verb/Description()
		set category=null
		usr<<"The most basic of all energy attacks, it is a single low powered, low drain, straight blast that at first fires very slowly, but once it is levelled up enough it becomes the fastest ki attack in the game."
	Click()
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=0.25&&!usr.blasting)
			usr.blasting=1
			kixp+=1
			if(prob(50)) usr.Blast_Gain()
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
			usr.kimanip+=(0.002*usr.kimanipmod)
			usr.Ki-=0.25
			var/bcolor=usr.BLASTICON
			bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/obj/A=new/obj/attack/blast
			A.loc=locate(usr.x,usr.y,usr.z)
			A.icon=bcolor
			A.icon_state=usr.BLASTSTATE
			A.density=1
			A.Pow=usr.Pow
			A.BP=usr.BP
			A.KiSetting=usr.KiSet
			A.owner=usr
			A.ownkey=usr.displaykey
			A.dir=usr.dir
			A.Burnout()
			walk(A,usr.dir)
			var/reload=round((usr.refire/(kilevel-1))*5)
			if(reload<2) reload=2
			reload=round(reload)
			spawn(reload) usr.blasting=0
mob/var
	CBLASTSTATE
	Cblastpower=1
obj
	KiAttacks
		Blast
			icon='18.dmi'
			icon_state="18"
			verb/Description()
				set category=null
				usr<<"A simple charged basic attack, it drains more and moves slightly slower but its power is drastically higher."
			Click()
				set hidden=1
				set category="Skills"
				if(usr.med==0 && usr.train==0)
					if(usr.KO==0&& usr.Ki>=4 && usr.blasting==0)
						usr.blasting=1

						kixp+=16*usr.Cblastpower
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
						usr.Ki-=4+usr.Cblastpower

						var/bicon=usr.bursticon
						bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
						var/image/I=image(icon=bicon,icon_state=usr.burststate)
						usr.overlays+=I
						spawn(50) usr.overlays-=I
						spawn(50) usr.overlays-=I
						spawn(50) usr.overlays-=I
						sleep(usr.refire*usr.Cblastpower)

						var/bcolor=usr.CBLASTICON
						bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)

						var/obj/A=new/obj/attack/blast/
						A.Burnout()
						A.icon=bcolor
						A.icon_state=usr.CBLASTSTATE
						A.loc=locate(usr.x,usr.y,usr.z)
						A.density=1
						A.Pow=(usr.Pow+(kilevel/10))*16*usr.Cblastpower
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
		Paralysis
			icon='Burst.dmi'
			icon_state=""
			verb/Description()
				set category=null
				usr<<"This attack doesnt really do any damage unless the opponent is pretty weak, but if it makes contact it can paralyze the opponent for up to 60 seconds, it cannot be deflected or blocked but it is rather slow."
			Click()
			//verb/Paralysis() //ki -5
				set hidden=1
				set category="Skills"
				if(!usr.med&&!usr.train)
					if(!usr.KO&&usr.Ki>=5&&!usr.blasting)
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
						usr.kimanip+=(0.032*usr.kimanipmod)
						usr.Ki-=5

						var/bicon=usr.bursticon
						bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
						var/image/I=image(icon=bicon,icon_state=usr.burststate)
						usr.overlays+=I
						spawn(5) usr.overlays-=I
						sleep(usr.refire)

						var/bcolor='KiHead.dmi'
						bcolor+=rgb(usr.blastR,usr.blastG,usr.blastB)

						var/obj/A=new /obj/attack/blast/
						A.Burnout()
						A.deflectable=0
						A.paralysis=1
						A.icon=bcolor
						A.icon_state="Paralysis"
						A.loc=locate(usr.x,usr.y,usr.z)
						A.density=1
						A.Pow=(usr.Pow+(kilevel/10))
						A.BP=1000
						A.dir=usr.dir
						A.KiSetting=usr.KiSet
						A.owner=usr
						A.ownkey=usr.displaykey
						A.dir=usr.dir
						walk(A,usr.dir,2)

						usr.Blast_Gain()
						usr.Blast_Gain()
						usr.Blast_Gain()
						usr.Blast_Gain()

						spawn(usr.refire*6)
						usr.blasting=0
mob/proc/deflectmessage() view(9)<<"[src] deflects the blast!"
mob/proc/reflectmessage() view(9)<<"<font color=red>[src] reflects the blast!"
mob/var
	paralyzed
	paralysistime=0
obj/var/ownkey
mob/proc/Nova()
	for(var/turf/A in view(1,src)) if(prob(70))
		A.overlays.Add('Explosion.dmi')
		spawn(5) A.overlays.Remove('Explosion.dmi')
obj/attack/blast
	New()
		..()
		spawn if(src) if(WaveAttack) KHH()
	proc/KHH()
		//Beams
		while(src)
			sleep(2)
			//making the end of the trail look a certain way...
			if(icon_state!="struggle") //new
				var/confirmback
				var/confirmfront
				for(var/obj/attack/M in oview(1,src))
					if(M!=src) if(M.owner==owner)
						if(dir==NORTH)
							if(M.y==y-1) confirmback=1
							if(M.y==y+1) confirmfront=1
						if(dir==SOUTH)
							if(M.y==y-1) confirmfront=1
							if(M.y==y+1) confirmback=1
						if(dir==EAST)
							if(M.x==x-1) confirmback=1
							if(M.x==x+1) confirmfront=1
						if(dir==WEST)
							if(M.x==x-1) confirmfront=1
							if(M.x==x+1) confirmback=1
				if(!confirmback&&confirmfront)
					layer=MOB_LAYER+1
					icon_state="end"
				else if(!confirmfront)
					var/confirm
					for(var/obj/attack/A in view(0,src))
						if(A.owner==owner) if(A!=src) if(A.icon_state!="head") confirm=1
					for(var/obj/attack/A in view(0,src))
						if(A.owner==owner) if(A!=src) if(A.icon_state=="head") confirm=0
					if(confirm)
						layer=MOB_LAYER+2
						icon_state="head"
					else if(confirm==0)
						layer=MOB_LAYER+1
						icon_state="tail"
				else
					layer=MOB_LAYER+1
					icon_state="tail"
			//---------------------------------
			for(var/obj/buildables/M in view(1,src)) del(M)
			for(var/mob/M in view(0,src))
				icon_state="struggle"
				layer=MOB_LAYER+2
				density=1
				if(dir==NORTH) y-=1
				if(dir==SOUTH) y+=1
				if(dir==EAST) x-=1
				if(dir==WEST) x+=1
				if(!M.attackable) del(src)
				else
					/*var/dmg1=(Pow/M.Res)
					var/dmg2=((BP+1)/(M.BP+1))
					var/dmg3=(dmg1*dmg2)
					var/dmg=dmg3*/
					var/ForcePower=((Pow*usr.PowMod)+(BP)+1)*(rand(8,11)/10)
					var/ResistancePower=((M.Res*M.ResMod)+(M.BP)+1)
					var/dmg=((ForcePower+1)/(ResistancePower+1))
					M.HP-=dmg*4 //times 4 because the other formula was too high, and regular damage is too low.
					//The beam knocks the person farther and farther away...
					if(M.client&&prob((BP*100)/((M.BP*M.ResMod)+1)))
						M.dir=turn(dir,180)
						M.icon_state="KB"
						step(M,dir)
					//---------------------------------
					if(M.HP<=0)
						if(M.Player)
							if(M.Race=="Majin"|M.Race=="Reibi") if(BP>M.Base_BP*1000) M.buudead=1
							if(M.Race=="Bio-Android") if(BP>(M.Base_BP*350)) M.buudead=1
							if(M.immortal) if(BP>M.Base_BP*1000) M.buudead=1
							if(M.CanRegen) if(BP>M.Base_BP*100) M.buudead=1
							if(M.DeathRegen) if(BP>M.Base_BP*(350*(M.DeathRegen+1))) M.buudead=1
							if(BP>=500000) new /obj/destroyed(locate(M.x,M.y,M.z))
							if(KiSetting&&owner!=M)
								if(M.buudead||!M.immortal&&M.Race!="Majin"&&M.Race!="Bio-Android"&&M.Race!="Reibi"&&!M.CanRegen&&!M.DeathRegen)
									if(piercer) M.buudead=0
									for(var/mob/Q) if(owner==Q) for(var/obj/Contact/A in Q.contents) if(A.name=="[M.name] ([M.displaykey])")
										if(A.relation=="Good"|A.relation=="Very Good"|A.relation=="Rival/Good")
											Q<<"[A.name] contact deleted. Obviously, if you're killing your friends they must not actually be your friends."
											del(A)
									M.Death()
							else if(!M.KO) M.KO()
						if(M.monster) del(M)
					walk(src,0)
					spawn(1) del(src)
			for(var/obj/attack/M in view(0,src))
				if(M.dir!=dir)
					if(!M.WaveAttack) del(M)
					else if(M)
						if(M!=src)
							if(M.owner!=owner)
								walk(src,0)
								walk(src,dir,5)
								if(M.WaveAttack) M.icon_state="struggle"
								var/ABP=(Pow*BP)*rand(1,10)
								var/BBP=(M.Pow*M.BP)*rand(1,10)
								if(ABP>BBP)	del(M)
			for(var/obj/M in view(0,src)) //OBJ STRUGGLING...
				if(M.density)
					icon_state="struggle"
					spawn(1) del(src)
			for(var/turf/M in view(0,src)) if(M.density&&!M.Water)
				if(BP>=(M.Resistance+10)*100&&M.name!="Dirt") M.Destroy()
				else
					icon_state="struggle"
					spawn(1) del(src)
	Bump(mob/M)
		if(!WindmillShuriken)
			if(istype(M,/obj/buildables)) del(M)
			if(istype(M,/mob))
				for(var/obj/attack/blast/Z in view(1,src)) if(icon=='deathball.dmi'&&Z.icon=='deathball.dmi') if(Z!=src) del(Z)
				if(M.attackable)
					/*var/dmg1=(Pow/M.Res)
					var/dmg2=(BP+1)/(M.BP+1)*0.1
					var/dmg3=(dmg1+dmg2)
					var/dmg4=(dmg3*100)/37 //3%
					var/dmg=dmg4/4*2*/
					var/ForcePower=((Pow)+(BP)+1)*(rand(8,11)/10)
					var/ResistancePower=((M.Res*M.ResMod)+(M.BP))
					var/dmg=((ForcePower+1)/(ResistancePower+1))+((BP+1)/(M.BP+1))
					var/deflectchance=20*(((M.Defense*M.BP)+1)/((Pow+1)*(BP+1)))
					if(!deflectable) deflectchance*=0.1
					if(M.shielding&&!mega) deflectchance=100
					if(M.KO) deflectchance=0
					if(paralysis)
						M.paralyzed=1
						if(!M.paralysistime) M.paralysistime=(((Pow/M.Res)*5)+5)
						if(M.paralysistime>60) M.paralysistime=60
						M<<"<font color=Purple>You have been paralyzed! ([M.paralysistime] seconds)"
					if(prob(deflectchance)&&M.Ki>=5&&M.DRenabled)
						if(M.Race=="Android"&&owner!=M||M.Race=="Cyborg"&&owner!=M)
							view(M)<<"[M] absorbs the blast!"
							M.Ki+=100
							del(src)
						else if(prob(20))
							M.Ki-=5
							view(M)<<"[M] reflects the blast!"
							density=0
							var/obj/A=new/obj/attack/blast
							A.icon=icon
							A.KiSetting=0
							A.icon_state=icon_state
							A.loc=locate(M.x,M.y,M.z)
							A.density=1
							A.Pow=Pow
							A.BP=BP
							A.dir=M.dir
							walk(A,M.dir)
							if(M.zanzoskill>=100&&owner) for(var/mob/Z in view(M))
								if(Z.name==owner)
									spawn flick('Zanzoken.dmi',M)
									if(Z.dir==NORTH|Z.dir==NORTHEAST) M.loc=locate(Z.x,Z.y-1,Z.z)
									if(Z.dir==SOUTH|Z.dir==NORTHWEST) M.loc=locate(Z.x,Z.y+1,Z.z)
									if(Z.dir==EAST|Z.dir==SOUTHEAST) M.loc=locate(Z.x-1,Z.y,Z.z)
									if(Z.dir==WEST|Z.dir==SOUTHWEST) M.loc=locate(Z.x+1,Z.y,Z.z)
									M.dir=Z.dir
							del(src)
						else
							M.Ki-=5
							view(M)<<"[M] deflects the blast!"
							density=0
							var/obj/A=new/obj/attack/blast
							A.icon=icon
							A.KiSetting=0
							A.icon_state=icon_state
							A.loc=locate(M.x,M.y,M.z)
							A.density=1
							A.Pow=Pow
							A.BP=BP
							A.dir=M.dir
							walk(A,pick(NORTH,SOUTH,EAST,WEST,NORTHWEST,SOUTHWEST,NORTHEAST,NORTHWEST))
							if(M.zanzoskill>=100&&owner) for(var/mob/Z in view(M))
								if(Z.name==owner)
									spawn flick('Zanzoken.dmi',M)
									if(Z.dir==NORTH|Z.dir==NORTHEAST) M.loc=locate(Z.x,Z.y-1,Z.z)
									if(Z.dir==SOUTH|Z.dir==NORTHWEST) M.loc=locate(Z.x,Z.y+1,Z.z)
									if(Z.dir==EAST|Z.dir==SOUTHEAST) M.loc=locate(Z.x-1,Z.y,Z.z)
									if(Z.dir==WEST|Z.dir==SOUTHWEST) M.loc=locate(Z.x+1,Z.y,Z.z)
									M.dir=Z.dir
							del(src)
					else //new
						M.HP-=dmg
						if(piercer)
							density=0
							spawn(1) density=1
						if(M.dir==dir&&M.Apeshit)
							view(M)<<"[owner] blasts [M]'s tail off!"
							M<<"[owner] blasts your tail off!"
							M.Tail=0
							M.Apeshit_Revert()
							M.overlays-='Tail.dmi'
							M.underlays-='Tail.dmi'
							M.Str/=1.1
							M.StrMod/=1.1
							M.End/=1.1
							M.EndMod/=1.1
							M.Spd*=1.1
							M.SpdMod*=1.1
						if(mega) new/obj/BigCrater(locate(x,y,z))
						if(M.HP<=0)
							if(M.Player)
								if(!M.KO) M<<"You have been defeated by [owner]'s blast!"
								if(M.Race=="Majin"|M.Race=="Reibi") if(BP>M.Base_BP*1000) M.buudead=1
								if(M.Race=="Bio-Android") if(BP>(M.Base_BP*350)) M.buudead=1
								if(M.immortal) if(BP>M.Base_BP*5000) M.buudead=1
								if(M.CanRegen) if(BP>M.Base_BP*100) M.buudead=1
								if(M.DeathRegen) if(BP>M.Base_BP*(350*(M.DeathRegen+1))) M.buudead=1
								if(BP>=500000) new /obj/destroyed(locate(M.x,M.y,M.z))
								if(KiSetting|piercer)
									if(M.buudead||!M.immortal&&M.Race!="Majin"&&M.Race!="Bio-Android"&&M.Race!="Reibi"&&!M.CanRegen&&!M.DeathRegen)
										if(owner!=usr)
											view(M)<<"[M] was killed by [owner]([ownkey])!"
											if(piercer) M.buudead=0
											for(var/mob/Q) if(owner==Q) for(var/obj/Contact/A in Q.contents) if(A.name=="[M.name] ([M.displaykey])")
												if(A.relation=="Good"|A.relation=="Very Good"|A.relation=="Rival/Good")
													Q<<"[A.name] contact deleted. Obviously, if you're killing your friends they must not actually be your friends."
													del(A)
											M.Death()
										else M.KO()
								else M.KO()
							if(M.monster)
								view(M)<<"[M] was killed by [owner]([ownkey])!"
								if(BP>=500) new/obj/destroyed(locate(M.x,M.y,M.z))
								del(M)
								if(!piercer) del(src)
						if(shockwave)
							var/kbdist=round(5+(kilevel/5))
							if(kbdist>20) kbdist=20
							M.dir=turn(dir,180)
							while(kbdist)
								if(BP>100000)
									for(var/turf/Z in get_step(M,M.dir))
										if(BP>(Z.Resistance+100)*100)
											Z.Destroy()
								if(BP>1000000)
									for(var/turf/T in view(1,M))
										if(BP>(T.Resistance+100)*100)
											T.Destroy()
								step_away(M,src)
								sleep(1)
								kbdist-=1
						if(!piercer) del(src)
				else if(!piercer) del(src)
			if(istype(M,/obj/attack))
				if(M.dir!=dir|M.owner!=owner) //New line...
					if(BP<100000 && BP>10000) new/obj/destroyed(locate(M.x,M.y,M.z))
					if(BP>=100000) new/obj/BigCrater(locate(M.x,M.y,M.z))
					del(M)
					del(src)
			if(istype(M,/turf)&&!istype(M,/turf/Other/Stars))
				if(M.density&&BP>10000)
					var/amount=0
					for(var/turf/T in view(0,M))
						T.opacity=0
						T.density=0
					for(var/obj/build/A in view(0,M))
						amount+=1
						if(amount>3) del(A)
					var/turf/Q=M
					if((Q.Resistance+100)*100<=BP)
						Q.Destroy()
				if(!piercer) del(src)
			if(istype(M,/obj/Clone_Machine))
				var/obj/Clone_Machine/A=M
				A.Health-=Pow*0.00001
				if(A.Health<=0)
					A.icon_state="Crushed Healing Tank"
					A.density=0
			if(istype(M,/obj/items/Simulator))
				var/obj/items/Simulator/A=M
				A.Health-=Pow*0.00001
				if(A.Health<=0)
					view(M)<<"The [M] has been destroyed."
					del(M)
			if(istype(M,/obj/Core_Computer))
				view(M)<<"The Core Computer has been destroyed."
				for(var/mob/Meta/Q)
					if(Q.client) Q.Load()
					else del(Q)
				del(M)
			else if(!piercer) del(src)
			if(!piercer) del(src)
		//Windmill Shurikens...
		else
			if(istype(M,/mob))
				if(M.attackable)
					var/ForcePower=((Pow)+(BP))*(rand(8,11)/10)
					var/ResistancePower=((M.Res*M.ResMod)+(M.BP))
					var/dmg=((ForcePower)/(ResistancePower))+(BP/M.BP)
					M.HP-=dmg
					if(M.HP<=0)
						if(M.Player) M.KO()
						else
							view(M)<<"[M] was killed by [owner]([ownkey])!"
							del(M)
			var/sdir=rand(1,8)
			if(sdir==1) walk(src,NORTH)
			if(sdir==2) walk(src,SOUTH)
			if(sdir==3) walk(src,EAST)
			if(sdir==4) walk(src,WEST)
			if(sdir==5) walk(src,NORTHEAST)
			if(sdir==6) walk(src,NORTHWEST)
			if(sdir==7) walk(src,SOUTHEAST)
			if(sdir==8) walk(src,SOUTHWEST)
obj/var/shockwave
obj/destroyed
	icon='Craters.dmi'
	icon_state="small crater"
obj/BigCrater
	icon='Craters.dmi'
	icon_state="Center"
	New()
		..()
		var/image/A=image(icon='Craters.dmi',icon_state="N",pixel_y=32)
		var/image/B=image(icon='Craters.dmi',icon_state="S",pixel_y=-32)
		var/image/C=image(icon='Craters.dmi',icon_state="E",pixel_x=32)
		var/image/D=image(icon='Craters.dmi',icon_state="W",pixel_x=-32)
		var/image/E=image(icon='Craters.dmi',icon_state="NE",pixel_y=32,pixel_x=32)
		var/image/F=image(icon='Craters.dmi',icon_state="NW",pixel_y=32,pixel_x=-32)
		var/image/G=image(icon='Craters.dmi',icon_state="SE",pixel_y=-32,pixel_x=32)
		var/image/H=image(icon='Craters.dmi',icon_state="SW",pixel_y=-32,pixel_x=-32)
		overlays.Add(A,B,C,D,E,F,G,H)
obj/var
	Pow
	BP
	kinxt
	firstfire
	KiSetting=1 //kill
	owner
	kixp=0
	kilevel=2
	piercer
	paralysis
mob/var/owner
obj/Move()
	..()
	if(istype(src,/obj/attack/blast))
		for(var/turf/T in view(1,src))
			if(prob(Pow/100)&&BP>10000)
				if(!istype(T,/turf/Other/Stars))
					if(BP>=(T.Resistance+100)*10)
						T.Destroy()