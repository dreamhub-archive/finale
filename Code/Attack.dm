client/North()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/South()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/East()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/West()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/Northwest()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/Southwest()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/Northeast()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
client/Southeast()
	if(!usr.move) return
	if(usr.Apeshit&&usr.Apeshitskill<10) return
	if(usr.KB) return
	if(usr.grabberSTR&&prob(5)) for(var/mob/A in view(1,usr)) if(A.grabbee==usr)
		var/escapechance=(usr.Str*usr.BP*5)/usr.grabberSTR
		if(prob(escapechance))
			A.grabbee=null
			usr.attacking=0
			A.attacking=0
			usr.grabberSTR=null
			view(usr)<<output("<font color=7#FFFF00>[usr] breaks free of [A]'s hold!","RPBox")
		else view(usr)<<output("<font color=#FFFFFF>[usr] struggles ast [A]'s hold!","RPBox")
		return
	..()
mob/proc/Zenkai()
	if(prob(ZenkaiMod)) //RecordBP+=((BPRank*GG*BPMod*(100/(HP+0.1))*ZenkaiMod)/World_BP_Mod)/
		if(!HasZenkai)
			HasZenkai=1
			if(!ZTimes)
				if(RecordBP<=500000)
					RecordBP*=1.25
					ZenkaiCounter=3000
				else
					RecordBP*=1.2
					ZenkaiCounter=3000
				ZTimes+=1
			if(ZTimes==1)
				if(RecordBP<=500000)
					RecordBP*=1.15
					ZenkaiCounter=3000
				else
					RecordBP*=1.1
					ZenkaiCounter=3000
				ZTimes+=1
			if(ZTimes==2)
				if(RecordBP<=750000)
					RecordBP*=1.05
					ZenkaiCounter=3000
				else
					RecordBP*=1.025
					ZenkaiCounter=3000
				ZTimes+=1
			if(ZTimes==3)
				RecordBP*=1.015
				ZenkaiCounter=3000
				ZTimes+=1
			else
				RecordBP+=(((10000*BPMod*BPRank*ZenkaiMod*World_BP_Mod)*10)/2)
				ZenkaiCounter=3000
				ZTimes++
			ZenkaiCounter=3000
mob/proc/Add_Anger() if(Anger<MaxAnger) Anger+=((MaxAnger-100)/20)
mob/var/tmp
	attacking=0
	finishing=0
	disciplinemod=1
	minuteshot
mob/var
	rivalisssj
	hitcountermain=0
	refire=20
	orefire=20
	ZTimes=0
	dead=0
	KO=0
	FirstKO=0
	buudead=0
	CanRegen=0
	DeathRegen=0
mob/proc/Fight() if(!Apeshit&&attacking) flick("Attack",src)
mob/proc/Blast() if(!Apeshit&&attacking) flick("Blast",src)
mob/proc/Attack_Gain()
	if(Player) Fight()
	hitcountermain+=1
	if(Ki<MaxKi)
		if(dead)
			if(z==1|z==2|z==3|z==4|z==5|z==6|z==13|z==15|z==21|z==29)
			else Ki+=((MaxKi/200)*KiRegen)
		else Ki+=((MaxKi/200)*KiRegen)
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=(Planetgrav*gravmult/10)+1
	if(BPRank>=5)
		GainAmount=(5*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*1.5)*GENGAIN
		if(GainAmount>0)
			RecordBP+=GainAmount
		else
			RecordBP+=0.00001
	if(BPRank<=4)
		GainAmount=(1.2*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*BPRank*GENGAIN
		if(GainAmount>0)
			RecordBP+=GainAmount
		else
			RecordBP+=0.00001
	MaxKi+=(0.007*KiMod*timemult*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
	if(pfocus=="Balanced")
		if(prob(10))
			if(StatRank>=4)
				Str+=(0.04*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
			if(StatRank<=3)
				Str+=0.01*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
		if(prob(10))
			if(StatRank>=4)
				End+=(0.04*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
			if(StatRank<=3)
				End+=0.01*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(pfocus=="Strength")
		if(StatRank>=4)
			Str+=(0.06*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
		if(StatRank<=3)
			Str+=0.02*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(pfocus=="Endurance")
		if(StatRank>=4)
			End+=(0.06*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
		if(StatRank<=3)
			End+=0.02*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	if(prob(5))
		if(StatRank>=4)
			Spd+=(0.062*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
		if(StatRank<=3)
			Spd+=0.03*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	if(mfocus=="Balanced")
		if(prob(10))
			if(StatRank>=4)
				Offense+=(0.04*OffenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
			if(StatRank<=3)
				Offense+=0.01*OffenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod
		if(prob(10))
			if(StatRank>=4)
				Defense+=(0.04*DefenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
			if(StatRank<=3)
				Defense+=0.01*DefenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(mfocus=="Offense")
		if(StatRank>=4)
			Offense+=(0.06*OffenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
		if(StatRank<=3)
			Offense+=0.02*OffenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(mfocus=="Defense")
		if(StatRank>=4)
			Defense+=(0.06*DefenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.1)*GENGAIN
		if(StatRank<=3)
			Defense+=0.02*DefenseMod*timemult*StatRank*HBTCMod*World_Stat_Mod

mob/proc/Blast_Gain()
	if(Player) Blast()
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=(Planetgrav*gravmult/10)+1
	if(BPRank>=5)
		RecordBP+=(8*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*0.9)*GENGAIN
	if(BPRank<=4)
		RecordBP+=(1*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*BPRank*GENGAIN
	MaxKi+=(0.0004*KiMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.5)*GENGAIN
	if(prob(30)) Pow+=(0.004*PowMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.5)*GENGAIN
	if(prob(30)) Res+=(0.004*ResMod*timemult*StatRank*HBTCMod*World_Stat_Mod)*(StatRank*1.5)*GENGAIN
	if(prob(10)) Offense+=(0.002*OffenseMod*timemult*2*StatRank*HBTCMod*World_Stat_Mod)*StatRank*GENGAIN

mob/proc/KO()
	if(Race=="Android"&&prob(95)) return
	if(Player&&!KO)
		if(prob(5))
			if(!hasssj)
				src<<output("You push your training to the limit to catch up to your rival.","default.Chat")
				RecordBP+=(10*(World_BP_Mod*GG*BPMod*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*3)*GENGAIN
		//Anger to onlookers...
		for(var/mob/M in oview())
			var/KOerIsBad
			for(var/mob/A in oview(12))
				for(var/obj/Contact/C in M.contents) if(C.name=="[A.name] ([A.displaykey])")
					if(C.relation=="Bad"|C.relation=="Very Bad"|C.relation=="Hate") KOerIsBad=1
			for(var/obj/Contact/C in M.contents) if(C.name=="[name] ([displaykey])")
				if(KOerIsBad)
					if(C.relation=="Very Good"|C.relation=="Love") M.Anger+=M.MaxAnger-100
					if(C.relation=="Good"|C.relation=="Very Good"|C.relation=="Love")
						M.Anger+=M.MaxAnger-100
						view(M)<<output("<font color=red>You notice [M] has become EXTREMELY enraged!!!","default.Chat")
						file("RPLog.log")<<"[M] has become EXTREMELY angry    ([time2text(world.realtime,"Day DD hh:mm")])"
		//---
		if(Savable) icon_state="KO"
		view(src)<<output("[src] is knocked out!","default.RPBox")
		file("RPLog.log")<<"[src] is knocked out!    ([time2text(world.realtime,"Day DD hh:mm")])"
		move=0
		HP=0
		KO=1
		train=0
		med=0
		for(var/obj/items/Raikenman_Seed/A in contents) A.loc=locate(x+rand(-1,1),y+rand(-1,1),z)
		for(var/obj/items/Artificial_Moon/A in contents) A.loc=locate(x+rand(-1,1),y+rand(-1,1),z)
		for(var/obj/items/dbs/D in contents) D.loc=locate(x+rand(-1,1),y+rand(-1,1),z)
		for(var/obj/items/Radar/A in contents) A.loc=locate(x+rand(-1,1),y+rand(-1,1),z)
		if(ssj>0)
			if(ssjdrain>300&&ssj==1)
			else Revert()
		blasting=0
		overlays-='Blast Charging.dmi'
		move=0
		firable=1
	else if(monster|dummy)
		KO=1
		move=0
		HP=0
		view(src)<<output("[src] is knocked out!","default.Chat")
		spawn(600)
		Un_KO()
mob/proc/Un_KO()
	if(Player&&KO)
		move=1
		attackable=1
		if(Savable) icon_state=""
		attacking=0
		blasting=0
		if(HP<1) HP=1
		Ki=0
		view(src)<<output("[src] regains consciousness.","default.Chat")
		if(Savable) icon_state=""
		sleep(20)
		KO=0
	if(monster&&KO)
		KO=0
		HP=50
		move=1
		view(src)<<output("[src] regains consciousness.","default.Chat")
		step_rand(src)
mob/var/firstdeath=1
mob/proc/Death()
	for(var/mob/A in view(src)) if(A.grabbee==src)
		view()<<"[A] is forced to release [A.grabbee]!"
		A.grabbee=null
	if(!dead) for(var/mob/Z in view()) if(istype(Z,/mob/Enemy/Zombie))
		var/amount=rand(2,4)
		while(amount)
			amount-=1
			var/zombies=0
			for(var/mob/Enemy/Zombie/A) zombies+=1
			if(zombies<3000)
				var/mob/A=new/mob/Enemy/Zombie
				A.BP=RecordBP*2.5
				A.zenni=zenni*0.1
				A.loc=locate(500,500,2)
				A.movespeed=rand(1,10)
				A.BP*=A.movespeed
				A.overlays.Add(overlays)
				A.name="[name] zombie"
		break
	var/xx=x
	var/yy=y
	var/zz=z
	var/randoz
	if(Player)
		if(firstdeath)
			firstdeath=0
			var/DeathBP=(RecordBP/5)*BPMod*UPMod*BPRank*World_BP_Mod
			if(DeathBP>RecordBP) DeathBP=RecordBP
			RecordBP+=DeathBP
		if(Race=="Majin"&&!buudead) //If your a majin who wasnt completely destroyed.
			//Begin the regeneration cycle.
			var/stuff=overlays
			overlays-=overlays
			var/amount=5
			while(amount)
				amount-=1
				var/obj/A=new/obj
				A.icon='Majin1.dmi'
				A.icon_state="chunk1"
				A.loc=locate(x+rand(-5,5),y+rand(-5,5),z)
			loc=locate(100,100,2)
			src<<"You will regenerate in 1 minute."
			file("RPLog.log")<<"[src] will regenerate in 1 minute    ([time2text(world.realtime,"Day DD hh:mm")])"
			sleep(600)
			icon_state="Regenerate"
			loc=locate(xx,yy,zz)
			for(var/obj/A in view(src)) if(A.icon=='Majin1.dmi')
				spawn walk_towards(A,src,2)
				spawn(100) del(A)
			sleep(100)
			icon_state=""
			overlays+=stuff
			dead=0
			buudead=0
			return //End the cycle and do not continue
		if(CanRegen&&!buudead) //If your a regenner not completely destroyed
			//Begin regenerating...
			var/stuff=overlays
			overlays-=overlays
			loc=locate(100,100,2)
			src<<"You will regenerate in 2 minutes."
			file("RPLog.log")<<"[src] will regenerate in 2 minutes    ([time2text(world.realtime,"Day DD hh:mm")])"
			sleep(1200)
			loc=locate(xx,yy,zz) //
			overlays+=stuff
			CanRegen-=1
			dead=0
			buudead=0
			return //End the cycle and do not continue
		if(DeathRegen&&!buudead)
			//Begin regenerating...
			var/stuff=overlays
			overlays-=overlays
			loc=locate(100,100,2)
			src<<"You will regenerate in 1 minutes."
			file("RPLog.log")<<"[src] will regenerate in 1 minute    ([time2text(world.realtime,"Day DD hh:mm")])"
			sleep(600)
			loc=locate(xx,yy,zz) //
			overlays+=stuff
			dead=0
			buudead=0
			return //End the cycle and do not continue
		if(Race=="Bio-Android"&&!buudead) //else, if you are a Bio who was NOT destroyed...
			//Begin regenerating...
			var/stuff=overlays
			overlays-=overlays
			loc=locate(100,100,2)
			src<<"You will regenerate in 2 minutes."
			file("RPLog.log")<<"[src] will regenerate in 2 minutes    ([time2text(world.realtime,"Day DD hh:mm")])"
			sleep(1200)
			loc=locate(xx,yy,zz) //
			overlays+=stuff
			dead=0
			buudead=0
			return //End the cycle and do not continue
		if(Race=="Android"&&!dead) //Else, if your an android who IS NOT dead.
			randoz=rand(1,10) //Calculate the chances of being rebuilt, or not being rebuilt...
			if(randoz==10) //If 10, do not rebuild, die further down in the code.
				src<<"<font color=red>The android ship has decided not to rebuild you."
				file("RPLog.log")<<"[src] was not rebuilt by the android ship    ([time2text(world.realtime,"Day DD hh:mm")])"
			else //Else, be rebuilt on the ship...
				overlays-='Halo.dmi'
				src<<"<font color=red>Android Ship says, 'Your memories have been saved and implanted into a new body. Your old body was terminated or reached expiration.'"
				file("RPLog.log")<<"[src] was rebuilt by the android ship    ([time2text(world.realtime,"Day DD hh:mm")])"
				loc=locate(72,32,1)
				dead=0
				return //And then go no further.
		if(Race=="Majin"&&buudead) //else, if you ARE a majin who was destroyed...
			//character dies, is cursed, and sent to hell.
			buudead=0
			loc=locate(62,296,9)
		if(!dead) //The actual death happens here, if not stopped by above circumstances.
			RecordBP+=((RecordBP/5)*BPMod*BPRank*StatRank*UPMod*World_BP_Mod)/10
			dead=1
			overlays-='Halo.dmi'
			overlays+='Halo.dmi'
			loc=locate(187,104,6) //And finally, send them to the death checkpoint...
		if(dead)
			loc=locate(187,104,6)
		Un_KO() //Whether dead or not when death runs, and if not stopped by above circumstances,
	else del(src) //If its not a Player, simBPy get rid of it.
mob/verb/Finish()
	set category="Skills"
	for(var/mob/M in get_step(src,dir)) if(!KO&&M.KO&&!med&&!train&&M.attackable)
		if(!M.immortal)
			if(M.Player) if(!finishing)
				finishing=1
				view(6)<<output("[M] was just killed by [usr]([displaykey])!","default.Chat")
				file("RPLog.log")<<"[M] was just killed by [usr]([displaykey])    ([time2text(world.realtime,"Day DD hh:mm")])"
				//Deleting them if they are a good contact
				for(var/obj/Contact/A in contents) if(A.name=="[M.name] ([M.displaykey])")
					if(A.relation=="Good"|A.relation=="Very Good"|A.relation=="Rival/Good")
						usr<<"[A.name] contact deleted. Obviously if your killing your friends they must not actually be your friends."
						del(A)
				//Onlooker Super Saiyan chance...
				var/KOerIsBad
				var/DyerIsGood
				for(var/mob/A in view()) //A being the friend looking...
					for(var/obj/Contact/C in A.contents)
						if(C.name=="[name] ([displaykey])") if(C.relation=="Bad"|C.relation=="Very Bad") KOerIsBad=1
						if(C.name=="[M.name] ([M.displaykey])") if(C.relation=="Good"|C.relation=="Very Good") DyerIsGood=1
					if(KOerIsBad&&DyerIsGood)
						A.Anger+=A.MaxAnger-100
						break
				if(PoliceStatus!="Active")
					usr<<"You have been paid [M.bounty] zenni, the bounty on [M]."
					VegetaBank-=M.bounty
					if(VegetaBank<0) VegetaBank=0
					zenni+=M.bounty
					M.bounty=0
				if(!dead)	if(King_of_Vegeta==M.key)
					if(Race=="Saiyan")
						usr<<"By killing the former King Vegeta, you have become the new King Vegeta!"
						M<<"You have lost your throne and [usr] becomes the new King Vegeta."
						King_of_Vegeta=key
						Rank_Verb_Assign()
					else for(var/mob/A) if(A.Race=="Saiyan"&&!A.dead) if(A.Prince|A.Princess)
						King_of_Vegeta=A.key
						A<<"<font color=yellow>The King of Vegeta has been murdered, you have inherited the throne because you are the next in line of the Royal Family of Vegeta!"
						A.Rank_Verb_Assign()
						break
					else King_of_Vegeta=null
				if(!dead) if(Race=="Changeling"|Class=="Changeling")
					if(Changeling_Lord==M.key)
						usr<<"You have become the new Changeling Lord!"
						M<<"You have lost your status as Changeling Lord to [usr]."
						Changeling_Lord=key
				M.buudead=0
				M.Death()
				sleep(refire)
				finishing=0
			if(M) if(M.monster|M.pet)
				if(!finishing)
					finishing=1
					view(6)<<output("[M] was just killed by [usr]!","default.Chat")
					del(M)
					sleep(refire)
					finishing=0
		else view(6)<<output("[usr] tries to finish [M] off, but they wont die!","default.Chat")
mob/var
	AutoAttack=0
	AdminAutoAttack=0
	canbeleeched=0
mob/verb/Attack()
	set category="Skills"
	MeleeAttack()
mob/verb/Auto_Attack()
	set category="Skills"
	if(!usr.AutoAttack)
		usr<<"<b><font color=yellow>You start auto attacking."
		usr.AutoAttack=1
		return
	if(usr.AutoAttack)
		usr.AutoAttack=0
		usr<<"<b><font color=yellow>You stop auto attacking."
		return
mob/proc/MeleeAttack()
	for(var/mob/M in get_step(src,dir)) if(M.attackable&&!med&&!train&&!KO&&!M.KO&&move)
		if(M.client&&client) if(M.client.computer_id==client.computer_id||M.client.computer_id==client.computer_id)
			usr<<"DO NOT INTERACT WITH MULTIKEYS."
			del(src)
		if(istype(M,/mob/Dummy))
			if(!attacking)
				attacking=1
				spawn(2) attacking=0
				if(M.icon_state=="Off") spawn(3000) if(M) M.icon_state="Off"
				M.icon_state="On"
				if(M.dir==turn(dir,180))
					Attack_Gain()
					if(prob(50)) M.dir=turn(M.dir,90)
					else M.dir=turn(M.dir,-90)
				else flick("Attack",usr)
				var/dmg=((Str/M.End)+(BP/(M.BP*10)))*rand(1,15)
				M.HP-=dmg
				if(M.HP<=0)
					spawn M.KO()
					M.icon_state="KO"
					spawn(600) if(M) del(M)
		else if(!attacking)
			attacking=1
			canbeleeched=1
			if(!minuteshot)
				minuteshot=1
				spawn(600) minuteshot=0
			if(M.minuteshot)
				Attack_Gain()
				Attack_Gain()
			if(client) M.Attack_Gain()
			if(M.BP>BP&&M.client) disciplinemod=3
			else disciplinemod=1
			if(M.client&&client) M.Add_Anger()
			//var/dmg=(((Str+(Offense/4)+(usr.RecordBP/10))/(M.End+(M.Defense/4)+(M.RecordBP/10))+((BP+1)/((M.BP+1)*10)))*rand(1,10)
			//var/dmg=(((Str*StrMod)/(M.End*EndMod))+(BP/M.BP))*rand(1,3) 122416 / 4160.6
			var/firstdmg=((Str*StrMod)+(BP))*rand(1,2)
			var/blockdmg=(M.End*M.EndMod)+(M.BP)
			var/dmg=((firstdmg)/(blockdmg))+(BP/M.BP)
			var/critchance=OffenseMod/M.DefenseMod
			if(critchance>=2)
				dmg*=2
			var/evasion=(((M.Defense/Offense)*(M.Spd/Spd))*(M.BP/BP))/M.refire
			if(evasion<=1)
				evasion=1
			if(M.med) evasion*=0.1
			if(M.client) for(var/obj/Contact/C in contents) if(C.name=="[M.name] ([M.displaykey])")
				if(C.relation=="Rival/Bad"|C.relation=="Rival/Good")
					evasion*=0.5
					if(M.RecordBP>(usr.RecordBP*1.2)&&!M.BP_Unleechable&&usr.Leeching&&M.canbeleeched)
						usr.RecordBP+=(M.RecordBP/250)*(rand(5,15)/10)
				if(C.relation=="Good"|C.relation=="Very Good")
					dmg*=0.5
					if(M.RecordBP>(usr.RecordBP*1.2)&&!M.BP_Unleechable&&usr.Leeching&&M.canbeleeched)
						usr.RecordBP+=(M.RecordBP/400)*(rand(5,10)/10)
				else
					if(M.RecordBP>(usr.RecordBP*1.2)&&!M.BP_Unleechable&&usr.Leeching&&M.canbeleeched)
						usr.RecordBP+=(M.RecordBP/500)*(rand(5,10)/10)
			if(prob(evasion*20))
				if(prob(50)) //Dodge
					view(1)<<output("<font size=1><font color=white>[M] dodges [usr]'s attack!","default.Chat")
					flick('Zanzoken.dmi',M)
					if(usr.RecordBP>(M.RecordBP*1.2)&&!usr.BP_Unleechable&&M.Leeching)
						M.RecordBP+=(usr.RecordBP/750)*(rand(1,10)/10)
					if(M.RecordBP>(usr.RecordBP*1.2)&&!M.BP_Unleechable&&usr.Leeching&&M.canbeleeched)
						usr.RecordBP+=(M.RecordBP/750)*(rand(1,10)/10)
				else if(prob(evasion*5)) //Counter
					view(1)<<output("<font size=1><font color=yellow>[M] counters [usr]'s attack!","default.Chat")
					HP-=dmg/1.2
					if(usr.RecordBP>(M.RecordBP*1.2)&&!usr.BP_Unleechable&&M.Leeching)
						M.RecordBP+=(usr.RecordBP/550)*(rand(1,10)/10)
			if(M.Defense>(Offense*5)+(Spd/SpdMod))
				view(1)<<output("<font size=1><font color=white>[M] dodges [usr]'s attack!","default.Chat")
				flick('Zanzoken.dmi',M)
				if(usr.RecordBP>(M.RecordBP*1.2)&&!usr.BP_Unleechable&&M.Leeching)
					M.RecordBP+=(usr.RecordBP/750)*(rand(1,10)/10)
			else//Successful hit
				view(1)<<output("<font size=1><font color=red>[usr] attacks [M]!","default.Chat")
				if(M.End>Str*5&&M.BP>=BP*0.75)
					dmg=0
				if(BP>=M.BP*100&&Str>M.End*0.5)
					dmg*=5
				if(M)
					if(usr.comboon)
						if(M.KB<round(dmg)) M.KB=round(dmg)
						if(M.KB>50) M.KB=50
					else
						M.KB=0
				while(M.KB&&M)
					if(M.client) M.icon_state="KB"
					if(BP>1000000)
						for(var/turf/T in get_step(M,M.dir))
							if(!istype(T,/turf/Other/Stars))
								if(BP>=T.Resistance)
									T.Destroy()
					if(BP>10000000)
						for(var/turf/T in view(1,M))
							if(!istype(T,/turf/Other/Stars))
								if(BP>=T.Resistance)
									T.Destroy()
					step_away(M,usr)
					M.KB-=1
					sleep(pick(0,1))
					if(!M.KB&&!KO)
						if(M.client) M.icon_state=""
						if(prob(zanzoskill*10))
							sleep(refire*0.1)
							attacking=0
							if(M) loc=locate(M.x,M.y,M.z)
							if(M) step_away(src,M)
							dir=turn(dir,180)
							step_towards(M,src)
						if(prob(M.zanzoskill*10))
							sleep(M.refire*0.1)
							M.attacking=0
							if(src) M.loc=locate(src.x,src.y,src.z)
							if(src) step_away(M,src)
							dir=turn(dir,180)
							step_towards(src,M)
					if(!src&&M) M.KB=0
				M.HP-=dmg
				if(M.RecordBP>(usr.RecordBP*1.2)&&!M.BP_Unleechable&&usr.Leeching&&M.canbeleeched)
					usr.RecordBP+=(M.RecordBP/1000)*(rand(1,10)/10)
			spawn(refire)
			attacking=0
			canbeleeched=0
mob/var/tmp/KB=0
turf/proc/Destroy()
	if(src.destroyable)
		if(type==/turf/Roof1||type==/turf/Roof2||type==/turf/Roof3||type==/turf/RoofTech||type==/turf/RoofWhite||type==/turf/Wall1||type==/turf/Wall2||type==/turf/Wall3||type==/turf/Wall4||type==/turf/Wall5||type==/turf/Wall6||type==/turf/Wall7||type==/turf/Wall8||type==/turf/Wall9||type==/turf/Wall10||type==/turf/Wall11||type==/turf/Wall12||type==/turf/Wall13||type==/turf/Wall14||type==/turf/Wall15||type==/turf/Wall16||type==/turf/Wall17||type==/turf/Wall18||type==/turf/Wall19||type==/turf/Wall20||type==/turf/WallSand||type==/turf/WallStone||type==/turf/WallStone2||type==/turf/WallStone3||type==/turf/WallTech||type==/turf/build/SecurityWall||type==/turf/build/SecurityDoor||type==/turf/build/Ramekstonewall||type==/turf/build/Vegetarockwall||type==/turf/build/brickwall||type==/turf/build/brickwall2||type==/turf/build/cliff||type==/turf/build/icecliff||type==/turf/build/steelwall||type==/turf/build/stone||type==/turf/build/wall6||type==/turf/build/wallz||type==/turf/build/top)
			new/turf/Ground8(locate(x,y,z))