mob/var
	train=0
	dig = 0
	tmp/training=0
	gotbodyexpand
	GainAmount=0.0001
mob/proc/Train_Gain()
	if(Class!="Reibi")
		if(Race=="Spicer"&&(Str+End)>=2&&!gotbodyexpand)
			var/chance=rand(1,10000)
			if(chance==1000)
				gotbodyexpand=1
				contents+=new/obj/Body_Expand
				usr<<"<font color=red>You can now use the body expand ability."
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=((Planetgrav*gravmult)/10)+1
	if(BPRank>=5)
		GainAmount=(2*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*2)*GENGAIN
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
	MaxKi+=0.0004*KiMod*timemult*World_Stat_Mod*GENGAIN
	if(pfocus=="Balanced")
		if(StatRank>=4)
			if(prob(10)) Str+=0.004*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			if(prob(10)) End+=0.004*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			if(prob(10)) Spd+=0.002*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
		if(StatRank<=3)
			if(prob(10)) Str+=0.001*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			if(prob(10)) End+=0.001*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			if(prob(10)) Spd+=0.0005*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(pfocus=="Strength")
		if(StatRank>=4)
			Str+=0.005*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			Spd+=0.003*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
		if(StatRank<=3)
			Str+=0.002*StrMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			Spd+=0.001*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
	else if(pfocus=="Endurance")
		if(StatRank>=4)
			End+=0.005*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			Spd+=0.002*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
		if(StatRank<=3)
			End+=0.002*EndMod*timemult*StatRank*HBTCMod*World_Stat_Mod
			Spd+=0.0005*SpdMod*timemult*StatRank*HBTCMod*World_Stat_Mod
mob/verb/Dig()
	set category="Skills"
	if(!blasting&&!flight&&!KO&&!Apeshit)
		if(!dig&&Ki>=1)
			usr<<"You begin digging for resources (see Items tab)."
			dir=SOUTH
			dig=1
		else
			usr<<"You stop digging."
			dig=0
mob/verb/Train()
	set category="Skills"
	if(!blasting&&!flight&&!med&&!KO&&!Apeshit)
		if(!train&&Ki>=1&&move)
			usr<<"You begin training."
			dir=SOUTH
			train=1
			if(Savable) icon_state="Train"
			move=0
		else
			usr<<"You stop training."
			train=0
			if(Savable) icon_state=""
			move=1