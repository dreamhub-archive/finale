mob/var/flight=0
mob/var
	flightskill=1
	flightmod=1
	flightspeed
	swim=0
mob/verb
	Swim()
		set category="Skills"
		if(usr.flightskill>=1) if(!usr.KO&&!usr.med&&!usr.train)
			if(!usr.swim)
				usr.swim=1
				usr.flight=0
				step(usr,NORTH)
				usr<<"You start to swim."
				if(usr.Savable) usr.icon_state="Flight"
			else
				step(usr,SOUTH)
				usr.density=1
				usr.swim=0
				if(usr.Savable) usr.icon_state=""
				usr<<"You stop swimming."
obj/Fly
	verb/Fly()
		set category="Skills"
		if(usr.flightskill>=1) if(!usr.KO&&!usr.med&&!usr.train)
			if(!usr.flight)
				if(usr.Ki>=((usr.MaxKi/10)/usr.flightskill))
					if(usr.flightspeed) usr.overlays+=usr.FLIGHTAURA
					usr.flight=1
					usr.swim=0
					step(usr,NORTH)
					usr<<"You start to hover."
					if(usr.Savable) usr.icon_state="Flight"
				else usr<<"You are too tired to fly."
			else
				step(usr,SOUTH)
				usr.density=1
				usr.flight=0
				if(usr.Savable) usr.icon_state=""
				usr<<"You land back on the ground."
				usr.overlays-=usr.FLIGHTAURA
	verb/FlightSpeed()
		set category="Other"
		if(!usr.flightspeed)
			usr.flightspeed=1
			usr<<"Flight speed set to fast."
			if(usr.flight)
				usr.overlays-=usr.FLIGHTAURA
				usr.overlays+=usr.FLIGHTAURA
		else
			usr.flightspeed=0
			usr<<"Flight speed set to normal."
			usr.overlays-=usr.FLIGHTAURA
mob/proc/Swim_Gain()
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=(Planetgrav*gravmult/10)+1
	if(BPRank>=5)
		RecordBP+=(1.1*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*3)*GENGAIN
	if(BPRank<=4)
		RecordBP+=(0.9*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*BPRank*GENGAIN
	MaxKi+=0.04*KiMod*timemult*World_Stat_Mod*GENGAIN
	kimanip+=0.005*kimanipmod*World_Stat_Mod*GENGAIN
	Spd+=(0.01*SpdMod*timemult*StatRank*HBTCMod)*0.5*World_Stat_Mod
mob/proc/Flight_Gain()
	var/gravincrease
	if(Planetgrav*gravmult<GravMastered) gravincrease=(GravMastered/10)+1
	else gravincrease=(Planetgrav*gravmult/10)+1
	if(BPRank>=5)
		RecordBP+=(2*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*(BPRank*3)*GENGAIN
	if(BPRank<=4)
		RecordBP+=(1.1*(World_BP_Mod*GG*BPMod*gravincrease*HBTCMod*disciplinemod*BPRank*SparMod))*BPRank*GENGAIN
	MaxKi+=0.06*KiMod*timemult*World_Stat_Mod*GENGAIN
	kimanip+=0.01*kimanipmod*World_Stat_Mod*GENGAIN