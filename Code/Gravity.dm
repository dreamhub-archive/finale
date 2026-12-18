mob/var/tmp
	Planetgrav=1
	gravmult=0
mob/var
	HBTCMod=3 //Multiplies  while in there.
	HBTCTime=36000 //-1 every sleep(1), equals 1 hour
	EnteredHBTC=0 //How many times you have been in HBTC.
mob/proc/Grav()
	if(prob(15)) GravUpdate()
	//Regular Stuff
	var/Gravity=gravmult+Planetgrav
	var/Tier=round(GravMastered/100)**3
	if(Tier<1) Tier=1
	if(!KO)
		if(Gravity>GravMastered) HP-=3*((((Gravity*2)/GravMastered)-2)**2)
		GravMastered+=0.0001*Gravity*GravMod*(train+1)/Tier
		if(attacking) GravMastered+=0.0009*Gravity*GravMod*(train+1)/Tier
		spawn(100) if(prob(20)&&KO&&Gravity/GravMastered>5&&Gravity>50) Death()
	else if(GravMastered<20) if(prob(10)) GravMastered+=0.001*Gravity*GravMod
	if(GravMastered>1500) GravMod=1
	//Planet Grav...
	if(z==1) Planetgrav=1 //Earth
	else if(z==2) Planetgrav=2 //Ramek
	else if(z==3) Planetgrav=5 //New Vegeta
	else if(z==5) Planetgrav=15 //Changeling Planet ...
	else if(z==8) Planetgrav=1 //Space
	else if(z==10) Planetgrav=2 //Heaven
	else if(z==11) Planetgrav=10 //Space Pirate Planet
	else if(z==13) Planetgrav=25 //HBTC
	else if(z==15) Planetgrav=125 //HBTC
	else if(z==16) Planetgrav=225 //HBTC
	else if(z==17) Planetgrav=325 //HBTC
	else if(z==18) Planetgrav=425 //HBTC
	else if(z==4) Planetgrav=15 //Changeling Planet
	else if(z==9) Planetgrav=20 //Hell
	else if(z==6) Planetgrav=1 //Afterlife
	else if(z==7) Planetgrav=17 //DeadZone
	else if(z==19) Planetgrav=25 //Geti Star
	else if(z==20) Planetgrav=25 //Negative Earth
	else if(z==21) Planetgrav=2 //Arlian Planet
	else if(z==24) Planetgrav=10 //Interdimension [Phrexians]

mob/var/choosinggrav=0
obj/items/Gravity
	layer=MOB_LAYER+5
	SaveItem=1
	New()
		..()
		while(src)
			if(Grav>0)
				var/image/I=image(icon='Gravity Field.dmi',layer=MOB_LAYER+5)
				Energy-=Grav*0.01
				if(prob(5/Efficiency))
					view(src)<<"[src]: Unknown error. Unable to sustain field control."
					for(var/turf/B in view(Range,src))
						B.overlays.Remove(I)
						B.gravity=0
					Grav=0
				if(Energy<=0)
					Energy=0
					Grav=0
					view(src)<<"[src]: Battery is completely drained. Shutting down..."
					for(var/turf/B in view(Range,src))
						B.overlays.Remove(I)
						B.gravity=0
				for(var/turf/A in view(Range,src))
					A.gravity=Grav+rand(-50/Stability,50/Stability)
					if(A.gravity<0) A.gravity=0
				del(I)
			else if(prob(NanoCore))
				Energy=MaxEnergy
				view(src)<<"[src]: Nanites activated. Energy fully restored. This feature will only work if the [src] is off."
			sleep(300)
	density=1
	desc="Place this anywhere on the ground to use it, it will affect anything within its radius."
	var/Max=10
	var/Grav=1
	var/Range=0
	var/Stability=1
	var/Efficiency=1
	var/Energy=1
	var/MaxEnergy=1
	var/NanoCore=0
	icon='Scan Machine.dmi'
	verb/Info()
		set src in oview(1)
		set category=null
		usr<<"Field Strength: [Max]x"
		usr<<"Battery: [Energy*100] / [MaxEnergy*100]"
		usr<<"Field Range: [Range]"
		usr<<"Field Fluctuation Control: [Stability]"
		usr<<"Shutdown Protection: [Efficiency]"
		if(NanoCore) usr<<"Nanite Energy Regeneration: [NanoCore]"
		usr<<"Cost to make: [techcost]z"
	verb/Upgrade()
		set src in oview(1)
		set category=null
		if(usr.KO) return
		var/cost=0
		var/list/Choices=new/list
		Choices.Add("Cancel")
		if(usr.zenni>=5*Max) Choices.Add("Field Strength ([5*Max]z)")
		if(usr.zenni>=100*MaxEnergy) Choices.Add("Battery Life ([50*MaxEnergy]z)")
		if(usr.zenni>=500*(Range+1)) Choices.Add("Field Range ([500*(Range+1)]z)")
		if(usr.zenni>=250*Stability) Choices.Add("Field Fluctuation ([250*Stability]z)")
		if(usr.zenni>=500*Efficiency) Choices.Add("Shutdown Protection ([500*Efficiency]z)")
		if(usr.zenni>=500*(NanoCore+1)&&usr.techskill>=6) Choices.Add("Nanite Regeneration ([500*(NanoCore+1)]z)")
		var/A=input("Upgrade what?") in Choices
		if(A=="Cancel") return
		if(A=="Field Strength ([5*Max]z)")
			cost=5*Max
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Field Strength increased."
			Max=round(Max*1.2)
		if(A=="Battery Life ([50*(MaxEnergy)]z)")
			cost=50*MaxEnergy
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Battery expanded and recharged."
			MaxEnergy+=1
			Energy=MaxEnergy
		if(A=="Field Range ([500*(Range+1)]z)")
			cost=500*(Range+1)
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Field Range increased."
			Range+=1
		if(A=="Field Fluctuation ([250*Stability]z)")
			cost=250*Stability
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Field Stability increased."
			Stability+=1
		if(A=="Shutdown Protection ([500*Efficiency]z)")
			cost=500*Efficiency
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Random Error Shutdown chance decreased."
			Efficiency+=1
		if(A=="Nanite Regeneration ([500*(NanoCore+1)]z)")
			cost=500*(NanoCore+1)
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Nano Regeneration increased."
			NanoCore+=1
		usr<<"Cost: [cost]z"
		usr.zenni-=cost
		tech+=1
		techcost+=cost
	Click()
		if(Energy<=0)
			usr<<"The machine has no battery left..."
			return
		var/inview
		for(var/mob/M in view(1,src)) if(M==usr)
			inview=1
			break
		if(inview)
			if(!usr.choosinggrav)
				usr.choosinggrav=1
				Grav=input("Current grav is [Grav]x. You can set the gravity multiplier by using this panel. Be aware that the level of gravity affects everyone in the room. Maxgrav is [Max]x") as num
				file("RPLog.log")<<"[usr] sets gravity to [Grav]x    ([time2text(world.realtime,"Day DD hh:mm")])"
				if(usr.choosinggrav)
					if(Grav>Max) Grav=Max
					if(Grav<0) Grav=0
					if(!Grav) view(src)<<"<center>[usr] sets the Gravity multiplier set to normal."
					else view(src)<<"<center>[usr] sets the Gravity multiplier set to [Grav]x"
					usr.choosinggrav=0
					var/image/I=image(icon='Gravity Field.dmi',layer=MOB_LAYER+5)
					for(var/turf/G in view(Range,src))
						G.overlays.Remove(I)
						if(Grav>1) G.overlays.Add(I)
						G.gravity=Grav
				else usr.choosinggrav=0
	verb/Bolt()
		set category=null
		set src in oview(1)
		if(x&&y&&z&&!Bolted)
			switch(input("Are you sure you want to bolt this to the ground so nobody can ever pick it up? Not even you?","",text) in list("Yes","No",))
				if("Yes")
					view(src)<<"<font size=1>[usr] bolts the [src] to the ground."
					Bolted=1
turf/var/gravity=0 //1x the normal Planet grav, which varies.