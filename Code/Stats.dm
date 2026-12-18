mob/var/viewstats=1
mob/var
	restriction=1
	hasnav=0
mob/verb/ViewStats()
	set hidden = 1
mob/var/CurrentAnger="Calm"
mob/var
	AATarget
var/World_Stat_Cap=50000
var/World_BP_Cap=1000000
var/World_BP_Cap_Setting=0
var/firstcleaner=1
proc/Cleaner()
	worldtime+=1
	if(prob(50))
		world<<"Player action logs erased."
		for(var/mob/A)
			if(A.client)
				A.PlayerLog=""
				A.logged+=1
				if(A.logged<worldtime) A.logged+=4
				if(A.logged>worldtime) A.logged=worldtime
	firstcleaner=0
	dbtimer+=1
	if(dbtimer>=2)
		SaveWorld()
		for(var/obj/attack/A) del(A)
		for(var/obj/BigCrater/C) del(C)
		for(var/obj/destroyed/D) del(D)
		for(var/obj/items/Head/H) del(H)
		for(var/obj/items/Limb/H) del(H)
		for(var/obj/items/Torso/H) del(H)
		for(var/obj/items/Guts/H) del(H)
	for(var/obj/O) if(O.icon_state=="chunk1") del(O)
	if(dbtimer>=6)
		world.Repop()
		if(!Monsters) for(var/mob/M) if(M.monster) del(M)
		for(var/obj/items/dbs/D) D.icon_state=D.ostate
		dbtimer=0
		eactive=1
		nactive=1
	if(dbtimer>=4&&!HellStar)
		for(var/mob/M) if(M.client) M<<"<font size=2><font color=red>The Hell Star begins to pass by the Planet..."
		HellStar=1
	if(dbtimer>=5&&HellStar)
		for(var/mob/M) if(M.client) M<<"<font size=2><font color=red>The Hell Star has gone out of range of the Planet..."
		HellStar=0
	for(var/mob/M) if(M.Player)
		M<<"The moon comes out..."
		if(M.Osetting) for(var/area/H in view(0,M)) if(!istype(H,/area/Inside)) M.Apeshit()
		else src<<"You try your best not to look..."
		if(M.Race=="Saiyan"|M.Race=="Half-Saiyan") if(M.Age<=16) if(!M.Tail) M.Tail_Grow()
	spawn(36000) Cleaner()
var/HellStar=0
var/Day

mob/var/Hell=0
mob/var
	hasshenron=0
	hasporunga=0
mob/proc/Tail_Grow()
	if(!Tail)
		Tail=1
		src<<"Your tail grew back!"
		Str*=1.1
		StrMod*=1.1
		End*=1.1
		EndMod*=1.1
		Spd/=1.1
		SpdMod/=1.1
	var/TailColor='Tail.dmi'
	TailColor+=rgb(HairR,HairG,HairB)
	overlays+=TailColor
	//The reverse of this in the ki attack bump proc...
mob/var/tmp/highdamage
mob/var/tmp/lowenergy
mob/var/tmp/eat
mob/var/hashomingfinisher
mob/var/hasmegaburst
mob/var/Walkthroughwalls
mob/var/tmp/returning
mob/var
	exempt
	ZenkaiCounter=0
	HasZenkai=0
mob/var/hascore=0
mob/var/spacebreather
mob/proc/Stats() while(src)
	if(src.loc==null||src.x>=501&&src.z<=24||src.y>=501&&src.z<=24)
		src.Locate()
	if(HasZenkai)
		ZenkaiCounter-=1
		if(ZenkaiCounter<=0)
			HasZenkai=0
			ZenkaiCounter=0
	if(techxp>=(4*(techskill**2))/techmod)
		techxp-=(4*(techskill**2))/techmod
		techskill+=1
		for(var/obj/Creatables/A in contents) del(A)
		for(var/A in typesof(/obj/Creatables)) new A(src)
		for(var/obj/Creatables/A in contents) if(techskill<A.neededtech|name=="Creatables") del(A)
		if(techskill>=60)
			for(var/obj/NameChange/A in contents) goto next1
			usr<<"You have gained the ability to colorize and rename objects."
			contents+=new/obj/Colorfy
			contents+=new/obj/NameChange
		next1
		if(techskill>=120)
			for(var/obj/Make_Android/A in contents) goto next
			usr<<"You have gained the ability to make People into cyborgs"
			contents+=new/obj/Make_Android
			contents+=new/obj/Upgrade
			contents+=new/obj/Tech_Clothes
		next
	//Taiyoken
	if(sight) if(prob(HPRegen*0.1)) sight=0
	//Walking into space
	if(prob(1)) for(var/turf/T in view(0)) if(istype(T,/turf/Other/Stars))
		if(!spacesuit&&!spacewalker&&!spacebreather&&!inpod&&!Space_Breath)
			view()<<"[src] suffocates and dies!"
			spawn Death()
	if(src.orefire<=5&&src.Race!="Torndat")
		src.orefire=10
	//Nub Planet
	if(prob(0.1)&&Noobs) if(Noobs.Find(key))
		if(z!=36)
			usr<<"You got sent to nub world for some reason..."
			z=36
			if(dead)
				dead=0
				overlays-='Halo.dmi'
				loc=locate(rand(55,65),rand(45,55),14)
	//Majins always cursed if dead.
	//Negative age prevention.
	if(Age<1) Age=1
	if(SAge<1) SAge=1
	if(Body<1) Body=1
	//Demon Conjuration...
	if(prob(0.002)) if(Race=="Spicer")
		var/alreadyhasit
		for(var/obj/Conjure/A in contents) alreadyhasit=1
		if(!alreadyhasit)
			usr<<"You have ed the ability to conjure demons."
			contents+=new/obj/Conjure
	//1000 powerup % max as long as energy holds out...
	if(prob(0.1)) MaxBPpcnt=150000
	if(AutoAttack)
		usr.MeleeAttack()
		usr.Ki-=1
		if(usr.Ki<=1)
			usr.AutoAttack=0
			usr<<"<b><font color=yellow>You stop auto attacking."
	Auto_Gain()
	if(Race=="Saiyan"||Race=="Space Pirate"||Race=="Alien(Random)"||Race=="Alien"||Race=="Torndat"||Race=="Bio-Android"||Race=="Changeling"||Race=="Namekian"||Race=="Ancient Namekian"||Race=="Majin"||Race=="Space Pirate (Bojack)"||Race=="Half-Breed")
		transinfluence=1
		stransinfluence=1
		ftransinfluence=1
	if(kinxtadd<0.5)
		kinxtadd=0.5
	//Learning basic skills.
	if(Race=="Meta")
		var/hascorecomp
		for(var/obj/Make_Core/A in contents) hascorecomp=1
		if(!hascorecomp)
			contents+=new/obj/Make_Core
			usr<<"You developed a Core Computer Prototype!"
	if(prob(0.5)) spawn Learn()
	//Random learning of Kienzan or Kikoho.
	if(prob(0.0002)) if(Race=="Human"|Race=="Changeling"|Race=="Bio-Android"|Race=="Android"|Race=="Demon"|Race=="Spicer"|Race=="Alien")
		var/alreadyhasit
		for(var/obj/KiAttacks/Kienzan/A in contents) alreadyhasit=1
		if(!alreadyhasit)
			usr<<"You have learned the Kienzan disc attack."
			contents+=new/obj/KiAttacks/Kienzan
	if(prob(0.0002)) if(Race=="Human"|Race=="Alien")
		var/alreadyhasit
		for(var/obj/KiAttacks/Kikoho/A in contents) alreadyhasit=1
		if(!alreadyhasit)
			usr<<"You have learned the Kikoho attack."
			contents+=new/obj/KiAttacks/Kikoho
	//Giving power timer...
	if(gavepower&&prob(0.1)) gavepower=0
	//Splitform learning...
	if(eating)
		eat=rand(1,10)
		if(usr.eat>=5)
			usr.eating=0
			usr<<"You feel you can eat a!"
	if(Race=="Namekian"|Race=="Bio-Android"|Race=="Majin"|Race=="Demon"|Race=="Alien")
		if(!hasSplitform&&prob(0.0005))
			hasSplitform=1
			contents+=new/obj/SplitForm
	//Chance to learn to transfer power.
	if(!cangivepower&&prob(0.00001*givepowerchance))
		cangivepower=1
		usr<<"You have ed the ability to temporarily transfer your health and energy to others to boost their power. (by clicking them)"
	//Namekian big form...
	if(Race=="Namekian"|Race=="Ancient Namekian"|Race=="Demon"|Race=="Alien"|Race=="Majin") if(prob(0.0001*bigformchance)&&!canbigform)
		canbigform=1
		usr<<"You have learned how to expand your body to over 4 times its normal size (by clicking yourself)"
	//Meta Healing...
	if(HP<100|Ki<MaxKi) if(istype(usr,/mob/Meta)&&prob(2))
		usr<<"Repair Protocol Activated."
		spawn MetaRepair()
	//Ancient Namekian soul absorb.
	if(Race=="Ancient Namekian"&&prob(0.01))
		var/learned=0
		for(var/obj/Soul_Absorb/A in contents) learned=1
		if(!learned) contents+=new/obj/Soul_Absorb
	//Alien random skill learning...
	if(Race=="Alien"&&Class!="Reibi"&&prob(0.01))
		var/choice=rand(1,13)
		var/learned=0
		if(choice==1)
			for(var/obj/Imitation/A in contents) learned=1
			if(!learned) contents+=new/obj/Imitation
		if(choice==2)
			for(var/obj/Body_Expand/A in contents) learned=1
			if(!learned) contents+=new/obj/Body_Expand
		if(choice==3)
			for(var/obj/Ki_Burst/A in contents) learned=1
			if(!learned) contents+=new/obj/Ki_Burst
		if(choice==4)
			for(var/obj/Self_Destruct/A in contents) learned=1
			if(!learned) contents+=new/obj/Self_Destruct
		if(choice==5)
			for(var/obj/Soul_Absorb/A in contents) learned=1
			if(!learned) contents+=new/obj/Soul_Absorb
		if(choice==6)
			for(var/obj/Regenerate/A in contents) learned=1
			if(!learned) contents+=new/obj/Regenerate
		if(choice==8)
			for(var/obj/Burst/A in contents) learned=1
			if(!learned) contents+=new/obj/Burst
		if(choice==9)
			for(var/obj/Observe/A in contents) learned=1
			if(!learned) contents+=new/obj/Observe
		if(choice==10)
			for(var/obj/TimeFreeze/A in contents) learned=1
			if(!learned) contents+=new/obj/TimeFreeze
		if(choice==11)
			for(var/obj/Materialization/A in contents) learned=1
			if(!learned) contents+=new/obj/Materialization
		if(choice==12)
			for(var/obj/Heal/A in contents) learned=1
			if(!learned) contents+=new/obj/Heal
		if(choice==13)
			for(var/obj/Invisibility/A in contents) learned=1
			if(!learned) contents+=new/obj/Invisibility
		if(!learned) usr<<"You have learned a new skill."
	//Escaping from Time Freeze
	if(Frozen) move=0
	if(Frozen&&prob(1*ResMod))
		Frozen=0
		overlays-='TimeFreeze.dmi'
		if(!KO) move=1
	//Precognition
	if(precognitive&&Race!="Kanassa-Jin"&&prob(1))
		for(var/obj/Observe/A in contents) del(A)
		precognitive=0
		usr<<"You seem to have lost your precognitive abilities all of a sudden..."
	if(precognitive&&!blasting) for(var/obj/attack/blast/A in view(1)) if(A.owner!=src)
		dir=A.dir
		dir=turn(dir,90)
		step(src,dir)
		break
		//Kanassa burst
	if(!haskanassaburst&&prob(0.2)&&Race=="Kanassa-Jin"&&Class!="Reibi")
		haskanassaburst=1
		contents+=new/obj/Burst
		usr<<"You have learned your races psychic burst technique."
	if(kanassaburst&&prob(0.5))
		var/bicon=bursticon
		bicon+=rgb(AuraR,AuraG,AuraB)
		var/image/I=image(icon=bicon,icon_state=usr.burststate)
		overlays-=I
		orefire*=4
		HPRegen/=2
		KiRegen/=2
		PowMod/=2
		Pow/=2
		BPMod/=2
		RecordBP/=2
		Base_BP/=2
		MaxBP/=2
		BP/=2
		BP_Unleechable=0
		kanassaburst=0
		usr<<"You lose your energy and revert to your normal form."
		Ki=0
		spawn KO()
		//Age thing
	if(Age<=10) Body=Age
	//Thingy that makes you  faster when you log out and come back after some time.
	if(prob(1))
		timemult=((worldtime+1)-logged)/10
		if(timemult>20) timemult=20
		if(timemult<0.5) timemult=0.5
	//Apeshit SSj4 thingy
	if(Apeshit)
		icon_state=""
		Apeshitskill+=0.01
		if(prob(0.5)) if(golden&&Apeshitskill>=10&&hasssj&&!hasssj4&&!ssj)
			Apeshit_Revert()
			SSj4()
	//Afterlife Return Timer...
	if(dead) if(z==1|z==2|z==3|z==4|z==5|z==6|z==13|z==15|z==21|z==29)
		if(Ki<=(MaxKi/20))
			if(!returning)
				returning=1
				usr<<"You can no longer sustain yourself in the living world, you will soon be returned to the afterlife if you remain below 5% energy."
			if(prob(0.1))
				HP=100
				loc=locate(50,43,9)
				view(usr)<<"[src]'s time in the living world has expired."
				returning=0
				Death()
		//ogre learning rift
	if(Race=="Ogre"&&MaxKi>=300)
		contents+=new/obj/Rift_Teleport
	//Elite learning BE...
	if(!hasexpand)
		if(Race=="Saiyan"&&elite&&ssjdrain>=220)
			usr<<"You have learned the ability to expand your body to increase your super Saiyan power drastically... (Super Saiyan + Body Expand=Ultra Super Saiyan)"
			contents+=new/obj/Body_Expand
			hasexpand=1
		if(prob(0.1)) if(Race=="Half-Saiyan"&&Class=="Vegeta Halfie")
			for(var/mob/M in view(usr)) if(hasssj&&M.expandlevel&&M.ssj)
				usr<<"You have learned the ability to expand your body in super Saiyan form (Ultra Super Saiyan) from watching [M] use it."
				contents+=new/obj/Body_Expand
				hasexpand=1
		if(Race=="Changeling"&&Class=="Crieza Type"&&MaxKi>=50||Race=="Half-Breed"&&Class=="Creiza Type"&&MaxKi>=100)
			usr<<"You have learned the body expand ability."
			usr.contents+=new/obj/Body_Expand
			hasexpand=1
	//Reibi Stuff...
	if(ReibiAbsorber)
		var/found
		for(var/mob/M)
			if(M.name==ReibiAbsorber) found=1
			if(M.name==ReibiAbsorber&&M.KO)
				M<<"You give up the body you possessed."
				M.icon=M.oicon
				M.overlays-=M.overlays
				M.underlays-=M.underlays
				M.hair=null
				M.ssj=0
				M.f2=0
				M.f3=0
				M.f4=0
				M.Body=25
				M.Class="None"
				M.Race="Reibi"
				M.spacebreather=1
				M.absorbadd=0
				M.overlays-='Bebi Face Stripes.dmi'
				usr.contents=M.contents
				M.contents=M.ocontents
				loc=locate(M.x,M.y,M.z)
				client.perspective=EYE_PERSPECTIVE
				client.eye=usr
				ReibiAbsorber=null
		if(!found)
			client.perspective=EYE_PERSPECTIVE
			client.eye=usr
			ReibiAbsorber=null
			usr<<"The Reibi has left your body."
			if(z==27) loc=locate(rand(1,300),rand(1,300),rand(1,5))
	if(Race!="Saiyan")
		if(techskill>=400&&!GotReibi)
			contents+=new/obj/Reibi
			GotReibi=1
			usr<<"You have learned advanced Cybernetics. (New Skill in Skill tab.)"
	if(Race=="Reibi"|Class=="Reibi")
		if(Body>25) Body=25
		if(prob(99)) Reibi()
	//Demon Lord infinite majin...
	if(Demon_Lord==name) majinized=0
	//Demon learning invisilibility at random...
	if(prob(0.01)&&Race=="Demon")
		var/approved=1
		for(var/obj/Invisibility/A in contents) approved=0
		if(approved) contents+=new/obj/Invisibility
	//Nonlethal Namekian Energy...
	if(Race=="Namekian"&&KiSet)
		KiSet=0
		usr<<"<font color=red>Namekian energy is naturally nonlethal, it cannot be set to lethal. Piercer Ray is their only attack capable of killing."
	//Stats below 1 thing...
	if(Str<StrMod+1) Str=StrMod+1
	if(Spd<SpdMod+1) Spd=SpdMod+1
	if(End<EndMod+1) End=EndMod+1
	if(Pow<PowMod+1) Pow=PowMod+1
	if(Res<ResMod+1) Res=ResMod+1
	if(Offense<OffenseMod+1) Offense=OffenseMod+1
	if(Defense<DefenseMod+1) Defense=DefenseMod+1
	//Anger display text...
	if(CurrentAnger!=Emotion)
		CurrentAnger=Emotion
		view(usr)<<"<font color=#FF0000>[usr] appears [Emotion]"
	//If the King is dead...
	if(King_of_Vegeta==name) if(dead)
		usr<<"You are no longer King of Vegeta, since you are dead."
		King_of_Vegeta=null
	//Absorbtion decline...
	if(absorbadd>100000000000&&!ssj&&!lssj) absorbadd*=0.95
	if(prob(0.5)) if(!absorbable) absorbable=1
	//High damage / low energy notifiers
	if(!highdamage&&HP<=20)
		view(usr)<<"<font color=red>You notice [usr] has become highly damaged..."
		highdamage=1
	if(highdamage&&HP>20) highdamage=0
	if(!lowenergy&&Ki<=MaxKi*0.2)
		view(usr)<<"<font color=red>You notice [usr] has become very fatigued..."
		lowenergy=1
	if(lowenergy&&Ki>MaxKi*0.2) lowenergy=0
	//Consciousness probability...
	if(KO)
		regen=0
		if(prob(1*HPRegen)) Un_KO()
	if(RecordBP<1)
		RecordBP+=1
	if(HP<=0) spawn KO()
	//BP Ranking...
	spawn StatRank()
	//Majins
	if(Race=="Majin") if(MaxBPpcnt>=300) MaxBPpcnt=300
	//Shield
	if(shielding)
		if(Ki>=((MaxKi/2)/shieldskill))
			Ki-=((MaxKi/2)/shieldskill)
			for(var/obj/KiAttacks/Shield/S in contents)
				S.kixp+=0.2
				if(!S.firstfire)
					S.firstfire=1
					S.kinxt=kinxt
				if(S.kixp>=S.kinxt)
					S.kixp-=S.kinxt
					S.kilevel+=1
					S.kinxt+=kinxtadd
					Learn_Attack()
					usr<<"<font color=yellow>Shield level +1"
					shieldskill+=1
				S.suffix="Level [S.kilevel-2] ([round(S.kixp)]/[round(S.kinxt)])"
		else
			shielding=0
			blasting=0
			overlays-=shieldcolor
		//Pevents HP from going below 0
	if(HP<0) HP=0
	if(Ki<0) Ki=0
	//Hell Star
	if(Race=="Spicer"|Race=="Demon")
		if(!Hell&&HellStar)
			Hell=1
			RecordBP+=10000
			usr<<"<font color=red>You feel your power increase greatly from the Hell Star."
		if(Hell&&!HellStar)
			Hell=0
			RecordBP-=10000
			usr<<"<font color=red>You feel your power decrease a bit as the Hell Star passes you by."
	//Finding stat percentages
	//Weighted Clothing
	var/chancehit=(Spd/1000)
	if(chancehit>1.5)
		chancehit=1.5
	if(chancehit<0.5)
		chancehit=0.5
	refire=(orefire*weight)/chancehit
	//Grand God Planet Effect
	if(z==8&&Ki<MaxKi) Ki+=0.5
	//Paralysis
	if(paralyzed)
		if(paralysistime)
			paralysistime-=1
			if(paralysistime<=0) paralysistime=0
		else
			usr<<"<font color=Purple>The paralysis wears off..."
			paralyzed=0
	//Magnitude_Spheres.
	if(prob(1))
		if(Earth_Guardian==key) GuardianPower=(MaxKi*500)
		if(Namekian_Elder==key) ElderPower=(MaxKi*500)
		var/Edbs=0
		var/Ndbs=0
		if(eactive) for(var/obj/items/dbs/edbs/E in oview(1))
			if(E.name=="edb1") Edbs+=1
			if(E.name=="edb2") Edbs+=1
			if(E.name=="edb3") Edbs+=1
			if(E.name=="edb4") Edbs+=1
			if(E.name=="edb5") Edbs+=1
			if(E.name=="edb6") Edbs+=1
			if(E.name=="edb7") Edbs+=1
		if(nactive) for(var/obj/items/dbs/ndbs/E in oview(1))
			if(E.name=="ndb1") Ndbs+=1
			if(E.name=="ndb2") Ndbs+=1
			if(E.name=="ndb3") Ndbs+=1
			if(E.name=="ndb4") Ndbs+=1
			if(E.name=="ndb5") Ndbs+=1
			if(E.name=="ndb6") Ndbs+=1
			if(E.name=="ndb7") Ndbs+=1
		if(Edbs==7&&eactive&&!hasshenron)
			contents+=new/obj/DB/EDB
			hasshenron=1
		else if(Edbs!=7|!eactive) for(var/obj/DB/EDB/E in contents)
			hasshenron=0
			del(E)
		if(Ndbs==7&&nactive&&!hasporunga)
			contents+=new/obj/DB/NDB
			hasporunga=1
		else if(Ndbs!=7|!nactive) for(var/obj/DB/NDB/N in contents)
			hasporunga=0
			del(N)
	//Makes sure that the Supreme God can grant Mystic indefinitely.
	if(prob(1)) if(Supreme_God==key) mystified=0
	//Ki Burst
	if(burst)
		if(Ki>=1) Ki*=0.995
		else
			PowMod/=2
			Pow/=2
			BPMod/=1.5
			RecordBP/=1.5
			Base_BP/=1.5
			BP_Unleechable=0
			MaxBP/=1.5
			BP/=1.5
			usr<<"You stop using ki burst, you are too tired..."
			burst=0
	//Body Expand
	if(expandlevel)
		var/drainrepeat=expandlevel
		if(Ki>=100) while(drainrepeat)
			drainrepeat-=1
			Ki*=0.999
		else ExpandRevert()
	//Third Eye
	if(Race=="Human"&&BP>geteye&&geteye)
		geteye=0 //Disables getting it a
		contents+=new/obj/Third_Eye
		usr<<"You acquired the ability to unlock your third eye chakra."
	//Regenerate
	if(regen)
		if(Ki>=0.5|KO)
			Ki-=0.5
			if(HP<100) HP+=(0.5*HPRegen)
			if(BPpcnt>5) BPpcnt-=1
		else
			usr<<"You are too exhausted to regenerate"
			regen=0
	if(MaxKi>25000)
		MaxKi=25000
	//Power Up
	if(powerup==1)
		if(Ki>=0.1&&!KO)
			if(BPpcnt<MaxBPpcnt)
				Ki-=0.05
				if(BPpcnt>=1) BPpcnt+=(0.25*KiRegen)
				else BPpcnt+=(0.005*KiRegen)
			Increase_Powerup()
			if(BPpcnt>MaxBPpcnt) BPpcnt=MaxBPpcnt
		else
			usr<<"You are too tired to power up."
			underlays-=AURA
			overlays-=AURA
			overlays-='SSj Aura.dmi'
			overlays-='SSj Aura.dmi'
			underlays-='Aura SSj3.dmi'
			underlays-=ssj4aura
			powerup=0
	else if(powerup==2)
		if(Ki>=0.15&&!KO)
			if(BPpcnt<MaxBPpcnt)
				Ki-=0.15
				BPpcnt+=(0.75*KiRegen)
			Increase_Powerup()
			Increase_Powerup()
			Increase_Powerup()
			if(BPpcnt>MaxBPpcnt) BPpcnt=MaxBPpcnt
		else
			usr<<"You are too tired to power up."
			underlays-=AURA
			overlays-=AURA
			overlays-='SSj Aura.dmi'
			overlays-='SSj Aura.dmi'
			underlays-='Aura SSj3.dmi'
			underlays-=ssj4aura
			powerup=0
	//Power Down
	if(powerdown&&!powerup&&BPpcnt>0.01&&!KO)
		BPpcnt*=0.98
		Increase_Powerup()
		Increase_Powerup()
		Increase_Powerup()
	if(hidepower&&!powerup)
		BPpcnt=0.1
	if(Weighted)
		weight=2
	//Beyond 100% Drain
	if(!KO&&BPpcnt>100)
		if(Ki>=1) Ki-=(0.005*(BPpcnt-100)*(BPpcnt-100)*(1/KiRegen))
		else
			Ki=1
			BPpcnt=100
			powerup=0
			underlays-=AURA
			overlays-=AURA
			overlays-='SSj Aura.dmi'
			overlays-='SSj Aura.dmi'
			underlays-='SNj Elec.dmi'
			underlays-='SNj Elec.dmi'
			underlays-='Aura SSj3.dmi'
			underlays-=ssj4aura
			if(Race=="Saiyan"|Race=="Half-Saiyan") Revert()
			usr<<"You are too tired to hold the energy you gathered, your energy levels return to normal."
	if(Ki>MaxKi*1.5) Ki*=0.995
	if(HP>110) HP*=0.995
	//Train
	if(train)
		if(Ki>=(1/KiRegen)*weight*weight&&!KO&&!Apeshit)
			Ki-=(1/KiRegen)*weight*weight
			Train_Gain()
		else
			usr<<"You stop training."
			icon_state=""
			train=0
			move=1
	//Meditate
	var/agemult=1
	if(med) if(!train&&!KO)
		Med_Gain()
		usr.techxp+=round(techmod*2)
		if(HP<100)
			if(Age>=DeclineAge) agemult=Body/25
			HP+=0.4*HPRegen*agemult
			Zenkai()
		if(Ki<MaxKi&&!burst&&!expandlevel)
			if(dead)
				if(z==1|z==2|z==3|z==4|z==5|z==6|z==13|z==15|z==21|z==29)
				else Ki+=(((MaxKi/250)+0.3)*KiRegen)
			else Ki+=(((MaxKi/250)+0.3)*KiRegen)
			if(Ki>MaxKi) Ki=MaxKi
		if(Apeshit)
			med=0
			move=1
			usr<<"You are forced to stop meditating."
	//Gravity
	if(Planetgrav<1) Planetgrav=1
	if(gravmult<0) gravmult=0
	Grav()
	//Flight
	//Dig
	if(dig)
		if(Ki>=3)
			Ki-=rand(2,4)
			zenni+=round((techmod*100)/10,1)
			usr.techxp+=round(techmod*5)
		else
			usr<<"You stop digging."
			dig=0
	if(swim)
		if(Ki>MaxKi*0.01)
			if(icon_state!="Flight") icon_state="Flight"
			Swim_Gain()
			if(flightskill<5000)
				Ki-=1+(MaxKi*(0.2/flightskill/KiMod))
			flightskill+=(0.1*flightmod)
			if(Ki<0) Ki=0
		else
			usr<<"You stop swimming."
			if(swim) step(usr,SOUTH)
			density=1
			swim=0
			Ki=0
			if(Savable) icon_state=""
	if(BPMod>=OBPMod*2)
		BP_Unleechable=1
		form=1
	if(flight)
		if(Ki>MaxKi*0.05)
			if(icon_state!="Flight") icon_state="Flight"
			Flight_Gain()
			if(flightskill<5000)
				Ki-=5+(MaxKi*(0.2/flightskill/KiMod))
			if(flightspeed) Ki-=45+(MaxKi*(0.2/flightskill/KiMod))
			flightskill+=(0.5*flightmod)
			if(Ki<0) Ki=0
		else
			usr<<"You stop flying."
			if(flight) step(usr,SOUTH)
			density=1
			flight=0
			overlays-=FLIGHTAURA
			Ki=0
			if(Savable) icon_state=""
	//Healing
	if(!KO)
		if(HP<100)
			if(Age>=DeclineAge) agemult=Body/25
			if(z==8) HP+=0.4*HPRegen //GK's
			HP+=0.2*HPRegen*(1+Senzu)*agemult*agemult
			Zenkai()
		if(!train&&!blasting&&!burst&&!expandlevel&&BPpcnt<=100)
			if(dead)
				if(z==1|z==2|z==3|z==4|z==5|z==6|z==13|z==15|z==21|z==29)
				else if(Ki<MaxKi)
					Ki+=(MaxKi/500)*KiRegen*(1+Senzu)
					if(z==8) Ki+=(MaxKi/250)*KiRegen //GK's
					if(Ki>MaxKi) Ki=MaxKi
			else if(Ki<MaxKi)
				Ki+=(MaxKi/500)*KiRegen*(1+Senzu)
				if(z==8) Ki+=(MaxKi/250)*KiRegen //GK's
				if(Ki>MaxKi) Ki=MaxKi
	if(HP<0) HP=0
	//Senzu wearing off...
	if(Senzu>4) Senzu=4
	if(prob(2)&&Senzu) Senzu-=1
	if(Senzu<0) Senzu=0
	if(BPMod>12&&Race=="Saiyan"&&Class!="Legendary"||BPMod>12&&Race=="Half-Saiyan")
		BPMod=12
	if(Race=="Half-Breed"&&usr.SaiyanType)
		if(ssj==1)
			if(Ki>=MaxKi/ssjdrain)
				if(ssjdrain<300)
					if(!ismystic) Ki-=MaxKi/ssjdrain
					ssjdrain+=0.04*ssjmod
			if(Ki<=10&&ssjdrain<300)
				Revert()
				usr<<"You are too tired to sustain your form."
	if(Race=="Half-Breed"&&usr.SaiyanType)
		if(ssj==2)
			if(Ki>=MaxKi/ssj2drain)
				if(ssj2drain<300)
					if(!ismystic) Ki-=MaxKi/ssj2drain
					ssj2drain+=0.04*ssj2mod
			if(Ki<=10&&ssj2drain<300)
				Revert()
				usr<<"You are too tired to sustain your form."
	//Super Saiyan Drain
	if(Race=="Saiyan"|Race=="Half-Saiyan") if(Class!="Legendary")
		if(ssj==1|ssj==2)
			if(Ki>=MaxKi/ssjdrain)
				if(ssjdrain<300)
					if(!ismystic) Ki-=MaxKi/ssjdrain
					ssjdrain+=0.04*ssjmod
			if(Ki<=10&&ssjdrain<300)
				Revert()
				usr<<"You are too tired to sustain your form."
	//Super Saiyan 2 Drain
	if(Race=="Saiyan"|Race=="Half-Saiyan") if(Class!="Legendary")
		if(ssj==2) if(Ki>=MaxKi/ssj2drain)
			if(ssj2drain<300)
				if(!ismystic) Ki-=(MaxKi/ssj2drain)
				ssj2drain+=(0.04*ssj2mod)
			if(Ki<=(MaxKi/100))
				Revert()
				usr<<"You are too tired to sustain your form."
	//Super Saiyan 3 Drain
	if(Race=="Saiyan"|Race=="Half-Saiyan") if(Class!="Legendary")
		if(ssj==3) if(Ki+1>=MaxKi/ssj3drain)
			if(ssj3drain<300)
				Ki-=MaxKi/ssj3drain
				ssj3drain+=0.04*ssj3mod
			if(Ki<=(MaxKi/100))
				Revert()
				usr<<"You are too tired to sustain your form."
			Ki-=MaxKi/150
	//restrained Super Saiyan Drain
	if(Class=="Legendary")
		if(lssj==1)
			if(Ki>=MaxKi/restssjdrain)
				if(restssjdrain<300)
					Ki-=MaxKi/restssjdrain
					restssjdrain+=0.04*restssjmod
				if(Ki<=10&&restssjdrain<300)
					Revert()
					usr<<"You are too tired to sustain your form."
	//UnRestrained Super Saiyan Drain
	if(Class=="Legendary")
		if(lssj==2)
			if(unrestssjdrain<300)
				Ki-=(MaxKi/unrestssjdrain)
				unrestssjdrain+=(0.04*unrestssjmod)
			if(Ki<=(MaxKi/100))
				Revert()
				usr<<"You are too tired to sustain your form."
		//Legendary Super Saiyan Drain
	if(Class=="Legendary")
		if(lssj==3)
			BP+=100
			if(Ki<=10)
				Revert()
			usr<<"You are too tired to sustain your form."
		//Cell Drain
	if(Race=="Bio-Android"&&ssj)
		if(Ki>=MaxKi/ssjdrain)
			if(!ismystic) Ki-=(MaxKi/cell4drain)
			if(Ki<=10)
				Revert()
				usr<<"You are too tired to sustain your form."
		else Revert()
	if(Weighted==0)
		usr.weight=1
	//Anger Decline
	if(Anger>MaxAnger*10) Anger=MaxAnger*10
	if(Anger>100) Anger-=((MaxAnger-100)/100)
	if(Anger<100) Anger=100
	if(Anger<(((MaxAnger-100)/5)+100)) Emotion="Calm"
	if(Anger>(((MaxAnger-100)/5)+100)) Emotion="Annoyed"
	if(Anger>(((MaxAnger-100)/2.5)+100)) Emotion="Slightly Angry"
	if(Anger>(((MaxAnger-100)/1.66)+100)) Emotion="Angry"
	if(Anger>(((MaxAnger-100)/1.25)+100)) Emotion="Very Angry"
	//BP Percent Protection
	if(BPpcnt<0.01) BPpcnt=0.01
	//Trapped at 1% power if dead
	if(dead&&!KeepsBody&&BP<10000000) BPpcnt=10
	//Power Correction
	if(techrate)
		if(absorbadd<100*(techrate)) absorbadd=100*(techrate)
		if(Race=="Android"||Race=="Cyborg") if(absorbadd<200*(techrate)) absorbadd=200*(techrate)
	Base_BP=((RecordBP*BPMod)/weight)/restriction
	if(Age>=DeclineAge&&!dead&&AgeDiv>=1)
		Base_BP=(((RecordBP*BPMod)/weight)/restriction)/AgeDiv
	if(World_BP_Cap_Setting)
		if(Base_BP>World_BP_Cap)
			Base_BP=World_BP_Cap
	MaxBP=Base_BP
	if(MaxBP<0)
		MaxBP=0
	var/energypercent=(Ki/MaxKi)
	var/healthpercent=(HP/100)
	var/percentfinal=energypercent*healthpercent
	BP=percentfinal*(((Base_BP+absorbadd+ShinkenBP+ExpandPower)*(BPpcnt/100))*(Anger/100))
	//Faction update
	if(prob(0.1)) spawn FactionUpdate()
	//Shinken
	if(ShinkenBP)
		var/amount=ShinkenBP/2000/ShinkenMastery
		if(KO) ShinkenRevert()
		else if(Ki>100)
			Ki-=amount**2
			HP-=amount*0.01
			if(prob((amount**2)*ShinkenMod))
				usr<<"You feel the strain of Shinken get a bit easier..."
				ShinkenMastery+=1
		else
			src<<"You are too tired to continue using Shinken."
			ShinkenRevert()
			if(amount>ShinkenMastery*2)
				view(src)<<"[src] suddenly explodes!"
				if(!dead) spawn Body_Parts()
				else spawn Death()
	// Cap
	//Contacts
	if(prob(1)) for(var/mob/M in oview()) if(M.client)
		//----------------
		for(var/obj/Contact/A in contents) if(A.name=="[M.name] ([M.displaykey])")
			A.familiarity+=1
			A.icon=M.icon
			A.overlays=M.overlays
			A.suffix="[A.familiarity] / [A.relation]"
	//RoSaT
	if(z==13||z==15||z==16||z==17||z==18)
		HBTCTime-=1
		HBTCMod=5
		if(HBTCTime==3000) usr<<"You have been in the Time Chamber for 30 days."
		if(HBTCTime==6000) usr<<"You have been in the Time Chamber for 60 days."
		if(HBTCTime==9000) usr<<"You have been in the Time Chamber for 90 days."
		if(HBTCTime==12000) usr<<"You have been in the Time Chamber for 120 days."
		if(HBTCTime==15000) usr<<"You have been in the Time Chamber for 150 days."
		if(HBTCTime==18000) usr<<"You have been in the Time Chamber for 180 days."
		if(HBTCTime==21000) usr<<"You have been in the Time Chamber for 210 days."
		if(HBTCTime==24000) usr<<"You have been in the Time Chamber for 240 days."
		if(HBTCTime==27000) usr<<"You have been in the Time Chamber for 270 days."
		if(HBTCTime==30000) usr<<"You have been in the Time Chamber for 300 days."
		if(HBTCTime==33000) usr<<"You have been in the Time Chamber for 330 days."
		if(HBTCTime==36000) usr<<"You have been in the Time Chamber for 360 days."
		if(!HBTCTime)
			loc=locate(140,150,7)
			usr<<"You have spent an entire year in the room."
			Age+=1
			SAge+=1
			HBTCTime=36000
	else HBTCMod=1
	sleep(3)

mob/Stat() if(statstab&&Created&&src.client)
	stat(src)
	stat("Battle Power","[FullNum(round(BP,1),100)] / [FullNum(round(Base_BP,1),100)]     ([BPMod]x) [round(BPpcnt,0.1)]%")
	stat("Health"," [FullNum(round(HP))]%")
	stat("Energy"," [FullNum(Ki*1)] / [FullNum(MaxKi*1)]   ([KiMod]x) [round((Ki/MaxKi)*100,0.1)]%")
	stat("Strength","[FullNum((Str*1)-(StrMod*1))]     ([StrMod]x)")
	stat("Endurance","[FullNum((End*1)-(EndMod*1))]     ([EndMod]x)")
	stat("Force","[FullNum((Pow*1)-(PowMod*1))]     ([PowMod]x)")
	stat("Resistance","[FullNum((Res*1)-(ResMod*1))]     ([ResMod]x)")
	stat("Speed","[FullNum((Spd*1)-(SpdMod*1))]     ([SpdMod]x)")
	stat("Offense","[FullNum((Offense)-(OffenseMod*1))]    ([OffenseMod]x)")
	stat("Defense","[FullNum((Defense)-(DefenseMod*1))]    ([DefenseMod]x)")
	stat("Intelligence","[techmod]")
	stat("Gravity","[Planetgrav+gravmult] ([round(GravMastered)] Mastered)")
	stat("Location","( [x] )( [y] )( [z] )")
	stat("Lag-O-Meter","[world.cpu]%")
	for(var/obj/Contact/A in contents)
		statpanel("Contacts")
		stat(A)
	statpanel("Create")
	stat("Technology: [techskill] ([round(techxp)] / [round((4*(techskill**2))/techmod)])")
	for(var/obj/Creatables/A in contents)
		stat(A)
	for(var/obj/blastchoice/A in contents)
		statpanel("Blast Choice")
		stat(A)
	for(var/obj/beamchoice/A in contents)
		statpanel("Blast Choice")
		stat(A)
	for(var/obj/aurachoice/A in contents)
		statpanel("Aura Choice")
		stat(A)
	for(var/obj/Zenni/A in contents)
		statpanel("Items")
		stat(A)
	for(var/obj/items/O in contents)
		statpanel("Items")
		stat(O)
	for(var/obj/Spacepod/O in contents)
		statpanel("Items")
		stat(O)
	for(var/obj/Clone_Machine/O in contents)
		statpanel("Items")
		stat(O)
	for(var/obj/KiAttacks/K in contents)
		statpanel("Ki")
		stat(K)
	if(buildon&&buildable)
		for(var/obj/build/A in contents)
			statpanel("Build")
			stat(A)
	for(var/obj/Faction/F in contents)
		statpanel("Factions")
		stat(F)
	//zenni update
	for(var/obj/Zenni/A in contents) A.suffix="[FullNum(zenni)]"
	//Sense and Scouters and AdminWho
	if(usr.scouteron)
		for(var/mob/E in world)
			if(E.z == src.z&&E.Player&&E.BPpcnt>=10)
				statpanel("Scan")
				stat(E)
				stat("Battle Power","[FullNum(round(E.BP,1),100)]  ([E.x], [E.y])")
				if(get_dir(usr,E)==1)
					stat("Distance","[get_dist(usr,E)] (North)")
				if(get_dir(usr,E)==2)
					stat("Distance","[get_dist(usr,E)] (South)")
				if(get_dir(usr,E)==4)
					stat("Distance","[get_dist(usr,E)] (East)")
				if(get_dir(usr,E)==5)
					stat("Distance","[get_dist(usr,E)] (Northeast)")
				if(get_dir(usr,E)==6)
					stat("Distance","[get_dist(usr,E)] (Southeast)")
				if(get_dir(usr,E)==8)
					stat("Distance","[get_dist(usr,E)] (West)")
				if(get_dir(usr,E)==9)
					stat("Distance","[get_dist(usr,E)] (Northwest)")
				if(get_dir(usr,E)==10)
					stat("Distance","[get_dist(usr,E)] (Southwest)")
		..()
	if(src.gotsense&&!src.gotsense2)
		for(var/mob/D in view(10))
			statpanel("Sense")
			stat(D)
			if(usr.BP>=1)
				stat("Power","[round((D.BP/usr.BP)*100,1)]%")
			if(usr.BP==0)
				stat("Power","???")
			if(get_dir(usr,D)==1)
				stat("Distance","[get_dist(usr,D)] (North)")
			if(get_dir(usr,D)==2)
				stat("Distance","[get_dist(usr,D)] (South)")
			if(get_dir(usr,D)==4)
				stat("Distance","[get_dist(usr,D)] (East)")
			if(get_dir(usr,D)==5)
				stat("Distance","[get_dist(usr,D)] (Northeast)")
			if(get_dir(usr,D)==6)
				stat("Distance","[get_dist(usr,D)] (Southeast)")
			if(get_dir(usr,D)==8)
				stat("Distance","[get_dist(usr,D)] (West)")
			if(get_dir(usr,D)==9)
				stat("Distance","[get_dist(usr,D)] (Northwest)")
			if(get_dir(usr,D)==10)
				stat("Distance","[get_dist(usr,D)] (Southwest)")
		..()
	if(src.gotsense2)
		for(var/mob/X in world)
			if(X.z == src.z&&X.Player&&X.BPpcnt>=10)
				statpanel("Sense")
				stat(X)
				if(usr.BP>=1)
					stat("Power","[round((X.BP/usr.BP)*100,1)]%")
				if(usr.BP==0)
					stat("Power","???")
				if(get_dir(usr,X)==1)
					stat("Distance","[get_dist(usr,X)] (North)")
				if(get_dir(usr,X)==2)
					stat("Distance","[get_dist(usr,X)] (South)")
				if(get_dir(usr,X)==4)
					stat("Distance","[get_dist(usr,X)] (East)")
				if(get_dir(usr,X)==5)
					stat("Distance","[get_dist(usr,X)] (Northeast)")
				if(get_dir(usr,X)==6)
					stat("Distance","[get_dist(usr,X)] (Southeast)")
				if(get_dir(usr,X)==8)
					stat("Distance","[get_dist(usr,X)] (West)")
				if(get_dir(usr,X)==9)
					stat("Distance","[get_dist(usr,X)] (Northwest)")
				if(get_dir(usr,X)==10)
					stat("Distance","[get_dist(usr,X)] (Southwest)")
				stat("Health"," [num2text(round(X.HP))]%")
				stat("Energy"," [round(X.Ki*1)]     ([round((X.Ki/X.MaxKi)*100,0.1)])%")
		..()
	if(src.gotsense3)
		for(var/mob/Z in world)
			if(Z.client)
				if(Z.BP > 20000000)
					statpanel("Sense Galaxy")
					stat(Z)
					if(usr.BP>=1)
						stat("Power","[round((Z.BP/usr.BP)*100,1)]%")
					else
						stat("Power","???")
					stat("Health"," [num2text(round(Z.HP))]%")
					stat("Energy"," [round(Z.Ki*1)]    ([round((Z.Ki/Z.MaxKi)*100,0.1)])%")
					stat("Rough Location","(?,?,[Z.z])")
		..()
	if(src.hasnav)
		if(src.z>=25)
			statpanel("Navigation")
			if(src.z==25)
				stat("Current Quadrant:","Central Quadrant")
			if(src.z==26)
				stat("Current Quadrant:","Eastern Quadrant")
			if(src.z==27)
				stat("Current Quadrant:","Southern Quadrant")
			if(src.z==28)
				stat("Current Quadrant:","Western Quadrant")
			if(src.z==29)
				stat("Current Quadrant:","Northern Quadrant")
			for(var/obj/Planets/F in world)
				if(F.z==src.z)
					stat(F)
					if(get_dir(usr,F)==1)
						stat("Distance","[get_dist(usr,F)] (North)")
					if(get_dir(usr,F)==2)
						stat("Distance","[get_dist(usr,F)] (South)")
					if(get_dir(usr,F)==4)
						stat("Distance","[get_dist(usr,F)] (East)")
					if(get_dir(usr,F)==5)
						stat("Distance","[get_dist(usr,F)] (Northeast)")
					if(get_dir(usr,F)==6)
						stat("Distance","[get_dist(usr,F)] (Southeast)")
					if(get_dir(usr,F)==8)
						stat("Distance","[get_dist(usr,F)] (West)")
					if(get_dir(usr,F)==9)
						stat("Distance","[get_dist(usr,F)] (Northwest)")
					if(get_dir(usr,F)==10)
						stat("Distance","[get_dist(usr,F)] (Southwest)")
		..()
	if(src.Admin)
		if(src.Assessing)
			statpanel("Who")
			stat("Total Players:","[TotalPlayers]")
			stat("Average BP:","[FullNum(AverageBP*AverageBPMod)]")
			for(var/mob/M in world)
				if(M.client)
					stat("[FullNum(round(M.BP,1),100)]  /  [FullNum(round(M.Base_BP,1),100)]  ([M.BPMod]) {[M.displaykey]}",M)
		..()
	if(src.Admin)
		statpanel("World")
		stat("BP Cap: [World_BP_Cap_Setting]","[World_BP_Cap]")
		stat("Year:","[Year] ([Yearspeed]x")
		for(var/mob/M in world)
			if(M.client&&M.BPRank==1)
				stat("Highest BP","[M.name]([M.displaykey])     [FullNum(round(M.BP,1),100)]  /  [FullNum(round(M.Base_BP,1),100)]  ([M.BPMod])")
			if(M.client&&M.Fastest==1)
				stat("Highest Speed","[M.name]([M.displaykey])     [FullNum(M.Spd)]  ([M.SpdMod]x)")
			if(M.client&&M.Smartest==1)
				stat("Highest Intel","[M.name]([M.displaykey])     [FullNum(M.techskill)]  ([M.techmod])")
		stat("CPU","[world.cpu]%")
		..()

proc
	FullNum(var/eNum,var/ShowCommas=1)
		eNum=num2text(round(eNum),99)
		if(ShowCommas && length(eNum)>3)
			for(var/i=1;i<=round(length(eNum)/4);i++)
				var/CutLoc=length(eNum)+1-(i*3)-(i-1)
				eNum="[copytext(eNum,1,CutLoc)]'[copytext(eNum,CutLoc)]"
		return eNum
mob/verb/CharacterInfo()
	set category="Other"
	usr<<"<font color=#00FFFF>[RaceDescription]"
	usr<<"*Extra Character Info*"
	usr<<"Physical Age: [round(Age)]"
	usr<<"True Age: [round(SAge)]"
	usr<<"You can lift [FullNum(round(((Str/2)+(End/2))*1.5))] pounds maximum"
	usr<<"Technology: [techskill] ([round(techxp)] / [round((4*(techskill**2))/techmod)])"
	usr<<"It is month [round((Year-round(Year))*10)] of year [round(Year)]"
mob/var
	statstab=1
	immortal=0
	AgeStatus="Young"
	Age=1
	SAge=1
	InclineAge=25
	DeclineAge=50
	Body=1
	hair
	ssjhair
	ssjfphair
	ussjhair
	ssj2hair
	ssj3hair
	AuraR=0
	AuraG=0
	AuraB=0
	HairR=0
	HairG=0
	HairB=0
	Race="None"
	Class="None"
	Emotion="Calm"
	Build="None"
	Height="None"
	BP=100
	MaxBP=100
	Base_BP=100
	RecordBP=100
	HP=100
	Ki=1
	MaxKi=1
	Pow=1
	Str=1
	Spd=1
	End=1 //Resistance to physical attacks
	Res=1 //Resistance to spiritual attacks
	Offense=1
	Defense=1
	GravMastered=1
	BPpcnt=100
	MaxBPpcnt=110
	Anger=100
	MaxAnger=120
/*---------------------------------------------------------------------*/
	BPMod=1
	KiMod=1
	PowMod=1
	StrMod=1
	SpdMod=1
	EndMod=1
	ResMod=1
	OffenseMod=1
	DefenseMod=1
	HPRegen=1
	KiRegen=1
	GravMod=1
	ZenkaiMod=1
	Zenkai=100 //The going multiplication rate for Zenkai.
	MedMod=1
	TrainMod=1
	SparMod=1
/*---------------------------------------------------------------------*/
	displaykey //The key that will be displayed in OOC and Who
	Apeshit=0
	gain=0.000000000001
	zenni=0
	Player=0
	monster=0
	attackable=0
	talk=1
	pgender="None"
	oicon
	observing=0
	Admin=0
	blastR=0
	blastG=0
	blastB=0
	Tail=1
var/get=0.000000000001
var/GG=0.0001 //DONT CHANGE THIS - World
var/worldtime=1 //This is the amount of time the world has been running
mob/var/logged=1 //This is the time in worldtime that the Player last logged out.
//It also affects s.
mob/var/timemult=1
proc/Save_Gains()
	var/savefile/S=new("GAIN")
	if(!GG)
		GG=0.0001
	S["Gains"]<<GG
	S["STATS"]<<showstats
	S["Time"]<<worldtime
/*
mob/proc/StatUpdate()
	client<<output("Health [num2text(round(HP))]%","displaystat.Stat01")
	client<<output("Energy [round(Ki*1)]    ([KiMod]x)","displaystat.Stat02")
	client<<output("Power [num2text(round((BP/MaxBP)*100))]%","displaystat.Stat03")
	client<<output("Gravity [Planetgrav+gravmult] ([round(GravMastered)] Mastered)","displaystat.Stat04")
	client<<output("Lag Meter [world.cpu]%","displaystat.Stat1")
	client<<output("Battle Power [BP] / [Base_BP]     ([BPMod]x)","displaystat.Stat2")
	client<<output("Strength [round((Str*1)-(StrMod*1))]     ([StrMod]x)","displaystat.Stat3")
	client<<output("Endurance [round((End*1)-(EndMod*1))]     ([EndMod]x)","displaystat.Stat4")
	client<<output("Force [round((Pow*1)-(PowMod*1))]     ([PowMod]x)","displaystat.Stat5")
	client<<output("Resistance [round((Res*1)-(ResMod*1))]     ([ResMod]x)","displaystat.Stat6")
	client<<output("Speed [round((Spd*1)-(SpdMod*1))]     ([SpdMod]x)","displaystat.Stat7")
	client<<output("Offense [round((Offense)-(OffenseMod*1))]    ([OffenseMod]x)","displaystat.Stat8")
	client<<output("Defense [round((Defense)-(DefenseMod*1))]    ([DefenseMod]x)","displaystat.Stat9")
	client<<output("Location ([usr.x],[usr.y],[usr.z])","displaystat.Stat0")
	spawn(1) src.StatUpdate()*/

/*/
mob/proc/UpdateInventory()
	var/items = 0
	for(var/obj/items/O in src.contents)
		if(contents && O.slot && equipment[O.slot]==O)
			continue	// don't show equipped items
		winset(src, "inventory", "current-cell=[++items]")
		src << output(O, "inventory")
	winset(src, "inventory", "cells=[items]")	// cut off any remaining cells

mob/proc/UpdateEquipment()
	var/items = 0
	for(var/slot in contents)
		winset(src, "equipment", "current-cell=1,[++items]")
		client << output(slot, "equipment")
		winset(src, "equipment", "current-cell=2,[items]")
		client << output(contents[slot], "equipment")
	winset(src, "equipment", "cells=2x[items]")	// cut off any remaining rows

mob
	var/list/equipment

	Login()
		..()
		UpdateInventory()
		UpdateEquipment()

	proc/Equip(obj/O)
		if(!O || !O.slot) return
		if(equipment && equipment[O.slot])
			Unequip(equipment[O.slot])
			if(equipment && equipment[O.slot]) return	// unequip failed
		if(!equipment) equipment = new
		equipment[O.slot] = O
		UpdateInventory()
		UpdateEquipment()

	proc/Unequip(obj/O)
		if(!O || !O.slot) return
		if(!equipment || equipment[O.slot]!=O) return	// failed
		equipment -= O.slot
		if(!equipment.len) equipment = null	// reclaim the list
		UpdateInventory()
		UpdateEquipment()


obj
	var/slot="Equipped"  // equipment slot
	proc/IsEquipped()
		if(slot)
			var/mob/M = loc
			if(ismob(M) && M.equipment && M.equipment[slot]==src)
				return 1
		return 0 */
mob/proc/Tech_Up()
	if(techxp>=(4*(techskill**2))/techmod)
		techxp-=(4*(techskill**2))/techmod
		techskill+=1
	for(var/obj/Creatables/A in contents) del(A)
	for(var/A in typesof(/obj/Creatables)) new A(src)
	for(var/obj/Creatables/A in contents) if(techskill<A.neededtech|name=="Creatables") del(A)
	if(techskill==60)
		usr<<"You have gained the ability to colorize and rename objects."
		contents+=new/obj/Colorfy
		contents+=new/obj/NameChange
	if(techskill==120)
		for(var/obj/Make_Android/A in contents) return
		usr<<"You have gained the ability to make People into cyborgs"
		contents+=new/obj/Make_Android
		contents+=new/obj/Upgrade
		contents+=new/obj/Tech_Clothes
	usr<<"Your tech skill has increased."

mob/var
	oRecordBP=0
	ooverlays
	ounderlays

mob/var/list/ocontents=new/list

mob/var/ReibiAbsorber
obj/Take_Body
	var/hasbody
	verb/Take_Body()
		set category="Skills"
		if(!hasbody)
			var/list/PeopleList=new/list
			PeopleList+="Cancel"
			for(var/mob/P in oview(usr)) if(P.client) PeopleList.Add(P.key)
			var/Choice=input("Take who's body?") in PeopleList
			if(Choice=="Cancel")
			else
				for(var/mob/M in oview(1,usr))
					if(M.key==Choice)
						if(M.KO&&!hasbody)
							if(M.client)
								M.client.perspective=EYE_PERSPECTIVE
								M.client.eye=usr
							hasbody=1
							usr.oname="[usr.name]"
							usr.name="[M.name]"
							usr.oRecordBP=usr.RecordBP
							usr.RecordBP=M.RecordBP
							usr.absorbadd+=M.RecordBP
							usr.Body=M.Body
							usr.hasssj=M.hasssj
							usr.hasssj2=M.hasssj2
							usr.icon=M.icon
							usr.overlays=M.overlays
							usr.underlays=M.underlays
							usr.Class="Reibi"
							usr.overlays-=M.hair
							usr.overlays+='Bebi Face Stripes.dmi'
							usr.hair=M.hair
							usr.hair+=rgb(100,100,100)
							usr.overlays+=usr.hair
							usr.ssjhair=M.ssjhair
							usr.ussjhair=M.ussjhair
							usr.ssj2hair=M.ssj2hair
							usr.Apeshitskill=M.Apeshitskill+10
							for(var/obj/KiAttacks/O in M.contents)
								var/obj/W=new O.type
								W.kilevel=O.kilevel
								W.kixp=O.kixp
								W.kinxt=O.kinxt
								W.suffix=O.suffix
								usr.contents+=W
							for(var/obj/O in M.contents)
								if(!istype(O,/obj/KiAttacks))
									var/obj/W=new O.type
									usr.contents+=W
							usr.ssjmult=1.1
							usr.ssj2mult=1.1
							usr.ssjat=1
							usr.ssj2at=1
							usr.name="[usr.oname]"
							usr.Race="[M.Race]"
							view(usr)<<"[usr] steals [M]'s body!"
							M.loc=locate(150,150,8)
							M.ReibiAbsorber=usr.name
						else usr<<"They must be knocked out."
		else
			hasbody=0
			usr<<"You give up the body you possessed."
			usr.icon=usr.oicon
			usr.overlays-=usr.overlays
			usr.underlays-=usr.underlays
			usr.hair=null
			usr.ssj=0
			usr.hasssj=0
			usr.Class=""
			usr.hasssj2=0
			usr.f2=0
			usr.f3=0
			usr.RecordBP=usr.oRecordBP
			usr.f4=0
			usr.Body=25
			usr.Race="Reibi"
			usr.absorbadd=0
			usr.overlays-='Bebi Face Stripes.dmi'
			for(var/mob/M) if(M.ReibiAbsorber==usr.name)
				spawn M.KO()
				M.loc=locate(usr.x-1,usr.y,usr.z)
				M.client.perspective=EYE_PERSPECTIVE
				M.client.eye=M
				M.ReibiAbsorber=null

mob/proc/Reibi()
	RecordBP+=1*GG*BPMod*HBTCMod*BPRank*World_BP_Mod
	MaxKi+=0.01*KiMod*World_Stat_Mod
	Str+=1*StrMod*World_Stat_Mod
	Spd+=1*SpdMod*World_Stat_Mod
	End+=1*EndMod*World_Stat_Mod
	Offense+=1*OffenseMod*World_Stat_Mod
	Defense+=1*DefenseMod*World_Stat_Mod

mob/var
	GotReibi
	ReibiX=0
	ReibiY=0
	ReibiZ=0
	ReibiActivated
mob/var/techxp=0
mob/var/techskill=1 //each level adds +1 x mod.
mob/var/techmod=1
mob/var/techrate=0 //applies to androids, how much they are upgraded.
obj/NameChange/verb/Rename(obj/O in view())
	set category="Admin"
	O.name=input("") as text
obj/Colorfy/verb/Colorize(obj/O in view())
	set category="Admin"
	switch(input("Add or Subtract color?", "", text) in list ("Add", "Subtract",))
		if("Add")
			var/rred=input("How much red?") as num
			var/ggreen=input("How much green?") as num
			var/bblue=input("How much blue?") as num
			O.icon=O.icon
			O.icon+=rgb(rred,ggreen,bblue)
		if("Subtract")
			var/rred=input("How much red?") as num
			var/ggreen=input("How much green?") as num
			var/bblue=input("How much blue?") as num
			O.icon=O.icon
			O.icon-=rgb(rred,ggreen,bblue)
obj/Reibi
	var/choosing
	verb/Reibi()
		set category="Skills"
		if(!choosing)
			choosing=1
			if(usr.Race!="Android"&&usr.Race!="Bio-Android"&&usr.Race!="Majin"&&usr.Race!="Negative Dragon")
				alert("By doing this you will lose your current character and be playing as a new one who only inherits very few of your traits. Reibi's regenerate damage and lost energy both very fast. They can throw attacks one after the other at great speed. They start with very high skills already. They gain the same amount from both Meditation and Training, but unfortunately for them it is a very low amount, their sparring is normal though. Despite their training being almost useless, they make up for it because they  power without training at all. They gain power faster than a Super Saiyan 2 but their anger is almost nonexistant. Their fighting style is highly offensive and has very low defense. Their upgrading skill will be above your own by a bit due to being able to cybernetically interface with machines, their potential to increase their skills are the same as yours though. Now as for their weaknesses, they do not progress any further in skills easily, not including energy attacks. They have low zenkai about equivalent to a Namekian. Their physical stats, strength, speed, endurance, are fairly below average, but they attack twice as fast as normal so they deal twice as much damage over time and they land hits easily due to high offense. They start with extremely high starting stats.")
				switch(input("Are you sure you want to do this?", "", text) in list ("No", "Yes",))
					if("Yes")
						usr.Player=0
						usr.Savable=0
						var/mob/M=new/mob
						M.name=input("What do you want their name to be?") as text
						M.attackable=1
						M.Player=1
						M.Savable=1
						M.Race="Reibi"
						M.spacebreather=1
						M.Class="None"
						M.bursticon='Black Hole.dmi'
						M.burststate="full2"
						M.CBLASTSTATE="27"
						M.form=1
						var/bicon='Bio Experiment.dmi'
						var/redd=input("How much red do you want to SUBTRACT? 0 for all of them will leave you the default grey color. +50 and -50 are the limits.") as num
						var/greenn=input("How much green?") as num
						var/bluee=input("And blue...") as num
						if(redd>50) redd=50
						if(greenn>50) greenn=50
						if(bluee>50) bluee=50
						if(redd<-50) redd=-50
						if(greenn<-50) greenn=-50
						if(bluee<-50) bluee=-50
						bicon-=rgb(redd,greenn,bluee)
						M.icon=bicon
						M.oicon=M.icon
						M.BLASTSTATE=usr.BLASTSTATE
						M.Cblastpower=3
						M.InclineAge=25
						M.DeclineAge=rand(90,110)
						M.refire/=2
						M.orefire/=2
						M.kinxt=1
						M.kinxtadd=0 //Because of high refire.
						M.Makkankoicon=usr.Makkankoicon
						M.WaveIcon=usr.WaveIcon
						M.ITMod=1
						M.healmod=2
						M.zanzomod=10
						M.zanzoskill=50
						M.ShinkenMod=1
						M.flightmod=10
						M.flightskill=100
						M.BPMod=usr.BPMod*2
						M.MaxBPpcnt=500
						M.MaxAnger=110
						M.KiMod=1
						M.PowMod=2
						M.StrMod=2
						M.SpdMod=2
						M.EndMod=1.25
						M.BirthYear=Year
						M.OffenseMod=2
						M.DefenseMod=1.25
						M.MaxKi=12000
						M.Pow=usr.Pow
						M.Str=usr.Str
						M.Spd=usr.Spd
						M.End=usr.End
						M.Res=usr.Res
						M.Offense=usr.Offense
						M.Defense=usr.Defense
						M.kimanip=usr.kimanip
						M.GravMod=usr.GravMod
						M.HPRegen=10
						M.KiRegen=10
						M.ZenkaiMod=1
						M.TrainMod=2
						M.MedMod=2
						M.SparMod=2
						M.RecordBP=usr.RecordBP*2
						M.Body=4
						M.Age=1
						M.SAge=1
						M.GravMastered=usr.GravMastered*2
						M.techskill=usr.techskill
						M.techmod=usr.techmod
						M.loc=usr.loc
						M.haszanzo=1
						M.contents+=new/obj/Take_Body
						M.contents+=new/obj/Zenni
						M.contents+=usr.contents
						//The Reibi kills its creator...
						M.loc=locate(usr.x,usr.y,usr.z)
						view(M)<<"Reibi: Ahahhaha! I have become unstoppable now!"
						flick('Zanzoken.dmi',M)
						M.x=usr.x+6
						M.ReibiX=M.x
						M.ReibiY=M.y
						M.ReibiZ=M.z
						view(usr)<<"[usr]: No!"
						sleep(10)
						for(var/mob/A in oview(usr))
							if(A.client)
								var/obj/Z=new/obj
								Z.icon='12.dmi'
								Z.icon_state="12"
								missile(Z,M,A)
								if(A.BP<M.BP) spawn(10) A.KO()
						sleep(20)
						view(M)<<"The Reibi absorbs [usr]..."
						sleep(10)
						view(M)<<"[M]: What...What is this..?! No!"
						sleep(10)
						view(M)<<"[M] and [usr] fight for control and their consciousness intermingle into a crazed being."
						//-----------------------------
						M.displaykey=usr.key
						M.key=usr.key
						//There is more in the Login proc past this point.
					if("No") choosing=0
obj/Upgrade/verb/Enhance(mob/M in view(1))
	set category="Skills"
	if(M.Race=="Android"|M.Race=="Cyborg")
		if(M.techrate<usr.techskill)
			if(usr.Ki>=usr.MaxKi)
				usr<<"You upgrade [M]'s Tech Rating to [usr.techskill]."
				M<<"[usr] upgrades your Tech Rating to [usr.techskill]."
				oview(usr)<<"[usr] upgrades [M]'s Tech Rating to [usr.techskill], Increasing their BP and Energy levels"
				M.MaxKi+=M.KiMod*(usr.techskill**2)
				view(M)<<"[M]: Energy increased by [M.KiMod*(usr.techskill**2)]"
				M.techrate=usr.techskill
				usr.Ki=0
				usr.techxp+=50
			else usr<<"You do not have enough energy"
		else usr<<"You dont have the knowledge to upgrade [M], they are too advanced."
	else usr<<"They have to be an android for you to upgrade them."
mob/proc/Android_Choice()
	AndroidChoice=1
	if(Race=="Cyborg")
		usr<<"They are already a cyborg"
		return
	if(Race=="Majin"|Race=="Reibi"|Race=="Android"|Race=="Bio-Android")
		usr<<"A [Race] cannot become a cyborg."
		return
	alert(src,"[usr] wants to make you a Cyorg. As a Cyborg you will recieve a large BP and Energy increase. You will be able to be upgraded like an Android, but you will only recieve half as much BP from it and most likely less Energy since most races have less KiMod than Androids. Your natural health and energy recovery will be halved. Your endurance will be doubled.")
	switch(input(src,"Do you want to become a Cyborg?","",text) in list("No","Yes"))
		if("Yes")
			usr<<"[src] accepts your offer."
			src<<"You are turned into a Cyborg!"
			BPMod+=0.5
			techmod+=0.1
			RecordBP*=1.5
			Class=Race
			Race="Cyborg"
			HPRegen*=0.5
			KiRegen*=0.5
			EndMod*=2
			flightskill+=500
			haszanzo=1
			zanzoskill+=500
			DeclineAge-=20
			Body=25
			MaxKi+=300*World_Stat_Mod
			Str+=500*World_Stat_Mod
			Pow+=500*World_Stat_Mod
			Spd+=500*World_Stat_Mod
			End+=500*World_Stat_Mod
			Offense+=500*World_Stat_Mod
			Defense+=500*World_Stat_Mod
			GravMastered+=10*GravMod
			f2=0
			f3=0
			f4=0
			ssj=0
			usr.techxp+=1000
			AndroidChoice=0
		else usr<<"[src] declines your offer."
obj/Make_Android/verb/Borgify(mob/M in view(1))
	set category="Skills"
	if(M.AndroidChoice) return
	if(M.Race=="Majin"|M.Race=="Bio-Android"|M.Race=="Reibi"|M.Class=="Reibi") usr<<"You cant turn [M.Race]s into Cyborgs."
	else if(M.Race=="Android"|M.Race=="Cyborg") usr<<"They are already an android or cyborg."
	else M.Android_Choice()
mob/var/tmp/AndroidChoice
proc/Load_Gains()
	if(fexists("GAIN"))
		var/savefile/S=new("GAIN")
		S["Gains"]>>GG
		S["STATS"]>>showstats
		S["Time"]>>worldtime
mob/var/StatRank=1
mob/var/BPRank=1
mob/var
	Smartest=1
	Fastest=1
var
	AverageBP=1
	AverageBPMod=1
	TotalPlayers=0
mob/proc/StatRank()
	//Stat Ranks
	var/StrongerStats=1
	for(var/mob/A) if(A.client)
		var/TheirStats=(A.Str)*(A.End)*(A.Spd)*(A.Res)*(A.Pow)*(A.Offense)*(A.Defense)
		var/YourStats=(Str)*(End)*(Spd)*(Res)*(Pow)*(Offense)*(Defense)
		if(TheirStats+1>YourStats+1) StrongerStats+=1
	if(src.Holdrank==0)
		StatRank=StrongerStats
	//BP Ranks
	var/StrongerBPs=1
	for(var/mob/A) if(A.client) if(A.Base_BP+1>Base_BP+1) StrongerBPs+=1
	BPRank=StrongerBPs
	var/HigherSpeed=1
	for(var/mob/A) if(A.client) if(A.Spd+1>Spd+1) HigherSpeed+=1
	Fastest=HigherSpeed
	var/IntelHigh=1
	for(var/mob/A) if(A.client) if(A.techskill+1>techskill+1) IntelHigh+=1
	Smartest=IntelHigh
	var/Amount=0
	var/Average=1
	var/AverageBPPMod=1
	for(var/mob/A)
		if(A.client)
			Amount+=1
			Average+=A.RecordBP
			AverageBPPMod+=A.BPMod
	if(Amount<1)
		Amount=1
	Average/=Amount
	AverageBPPMod/=Amount
	AverageBPMod=AverageBPPMod
	AverageBP=Average
mob/var/PowerRanks={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
Name: ( BP Rank ) ( Stat Rank )
</body><html>"}
mob/Admin2/verb/PowerRanks()
	set category="Other"
	for(var/mob/M) if(M.client) PowerRanks+={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
<br>[M.name]: ( [M.BPRank] ) ( [M.StatRank] )
</body><html>"}
	usr<<browse(PowerRanks,"window=...;size=400x400")
	PowerRanks={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
Name: ( BP Rank ) ( Stat Rank )
</body><html>"}