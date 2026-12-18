mob/var
	gotmystic=0 //these are whether the race below got their
	gotmajin=0 //racial skills yet.
	gottelepathy=0
	gotfuse=0
	gotsense
	gotsense2
	gotsense3
	med=0
mob/proc/Med_Gain()
	if(Class!="Reibi")
		if(prob(0.1)) if(Race=="Spirit Doll"&&kimanip>=10||Race=="Meta"&&kimanip>=20)
			var/hasSD
			for(var/obj/Self_Destruct/A in contents) hasSD=1
			if(!hasSD)
				usr<<"You learned Self Destruct"
				contents+=new/obj/Self_Destruct
		if(Race=="Namekian"|Race=="God"|Race=="Demon") if(!hasmaterialization&&kimanip>=5)
			hasmaterialization=1
			usr<<"You have learned Materialization and Healing."
			contents+=new/obj/Heal
			contents+=new/obj/Materialization
		if(Race=="Yukeno-Jin") if(!hasmaterialization&&kimanip>=3)
			hasmaterialization=1
			usr<<"You have leanred Materialization"
			contents+=new/obj/Materialization
		if(Race=="Phrexian") if(!gotmystic&&MaxKi>=30)
			contents+=new/obj/Rift_Teleport
		if(Race=="God"|Class=="God") if(!gotmystic&&Offense+Defense>=30&&MaxKi>=80)
			contents+=new/obj/Mystic
			contents+=new/obj/God_Revive
			contents+=new/obj/Teleport
			gotmystic=1
		if(Race=="Demon"|Class=="Demon") if(!gotmajin&&Str+End>=60)
			contents+=new/obj/Majin
			contents+=new/obj/Demon_Revive
			contents+=new/obj/Teleport2
			gotmajin=1
		if(Race=="Namekian"&&!gotfuse&&prob(0.01)&&MaxKi>500)
			contents+=new/obj/Namekian_Fusion
			gotfuse=1
		if(Race=="Ancient Ramek"&&!gotfuse&&RecordBP>=rand(1000,15000)&&MaxKi>100)
			contents+=new/obj/Namekian_Fusion
			gotfuse=1
		if(!gottelepathy&&Race!="Majin")
			if(Race=="Namekian"|Race=="Human") if(MaxKi>=15)
				contents+=new/obj/Telepathy
				gottelepathy=1
			else if(MaxKi>=50|kimanip>=5)
				contents+=new/obj/Telepathy
				gottelepathy=1
		if(!gotsense)
			if(Race=="Changeling"&&MaxKi>=300)
				contents+=new/obj/Sense
				gotsense=1
			else if(Race=="Namekian"|Race=="Human") if(MaxKi>=15)
				contents+=new/obj/Sense
				gotsense=1
			else if(MaxKi>=50)
				contents+=new/obj/Sense
				gotsense=1
		if(!gotsense2)
			if(Race=="Changeling") if(MaxKi>=500)
				contents+=new/obj/Sense2
				gotsense2=1
			else if(Race=="Namekian" | Race=="Human") if(MaxKi>=50)
				contents+=new/obj/Sense2
				gotsense2=1
			else if(MaxKi>=100)
				contents+=new/obj/Sense2
				gotsense2=1
		if(!gotsense3)
			if(Race=="Changeling") if(MaxKi>=1000)
				contents+=new/obj/Sense3
				gotsense3=1
			else if(Race=="Namekian" | Race=="Human") if(MaxKi>=100)
				contents+=new/obj/Sense3
				gotsense3=1
			else if(MaxKi>=200)
				contents+=new/obj/Sense3
				gotsense3=1
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=(Planetgrav*gravmult/10)+1
	if(BPRank>=5)
		GainAmount=(4*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*3)*GENGAIN
		if(GainAmount>0)
			RecordBP+=GainAmount
		else
			RecordBP+=0.00001
	if(BPRank<=4)
		GainAmount=(1.1*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*BPRank*GENGAIN
		if(GainAmount>0)
			RecordBP+=GainAmount
		else
			RecordBP+=0.00001
	MaxKi+=0.0004*KiMod*timemult*GENGAIN
	if(prob(0.00001*(KiMod+KiRegen)*2))
		usr<<"<font size=1>Your lifespan increased by 1 year."
		DeclineAge+=1
	if(sfocus=="Balanced")
		if(prob(10))
			if(StatRank>=4)
				Pow+=0.004*PowMod*timemult*StatRank*World_Stat_Mod
			if(StatRank<=3)
				Pow+=0.001*PowMod*timemult*StatRank*World_Stat_Mod
		if(prob(10))
			if(StatRank>=4)
				Spd+=0.004*SpdMod*timemult*StatRank*World_Stat_Mod
			if(StatRank<=3)
				Spd+=0.0005*SpdMod*timemult*StatRank*World_Stat_Mod
		if(prob(10))
			if(StatRank>=4)
				Res+=0.005*ResMod*timemult*StatRank*World_Stat_Mod
			if(StatRank<=3)
				Res+=0.001*ResMod*timemult*StatRank*World_Stat_Mod
	else if(sfocus=="Force")
		if(StatRank>=4)
			Pow+=0.006*PowMod*timemult*StatRank*World_Stat_Mod
			Spd+=0.002*SpdMod*timemult*StatRank*World_Stat_Mod
		if(StatRank<=3)
			Pow+=0.002*PowMod*timemult*StatRank*World_Stat_Mod
			Spd+=0.0005*SpdMod*timemult*StatRank*World_Stat_Mod
	else if(sfocus=="Resistance")
		if(StatRank>=4)
			Res+=0.006*ResMod*timemult*StatRank*World_Stat_Mod
			Spd+=0.002*SpdMod*timemult*StatRank*World_Stat_Mod
		if(StatRank<=3)
			Res+=0.002*ResMod*timemult*StatRank*World_Stat_Mod
			Spd+=0.0005*SpdMod*timemult*StatRank*World_Stat_Mod
	if(BPpcnt>100)
		BPpcnt-=(1*KiRegen)
		if(BPpcnt<100) BPpcnt=100

mob/verb/Meditate()
	set category="Skills"
	if(!blasting&&!flight&&!train&&!KO&&!Apeshit&&!swim)
		if(!med&&move)
			usr<<"You begin meditating."
			dir=SOUTH
			med=1
			move=0
			if(Savable) icon_state="Meditate"
		else
			usr<<"You stop meditating."
			med=0
			move=1
			if(Savable) icon_state=""
mob/var/hasmaterialization
obj/Materialization/verb/Materialization()
	set category="Skills"
	var/obj/items/A=new/obj/items/Weighted_Gi
	A.name="Weighted Cape"
	A.icon='Clothes_Cape.dmi'
	var/RED=input("How much red?") as num
	var/GREEN=input("green...") as num
	var/BLUE=input("blue...") as num
	A.icon+=rgb(RED,GREEN,BLUE)
	usr.contents+=A