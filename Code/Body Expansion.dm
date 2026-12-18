mob/var
	DRenabled=1 //1 if enabled, 0 if not.
	KiSet=0 //0 for KO or 1 for Kill
	PayTaxes=1
	ASE=1
mob/verb
	TaxSetting()
		set name = "Toggle Auto Save"
		set category="Other"
		if(ASE)
			alert("System Info: Auto Saving OFF")
			ASE=0
		else
			alert("System Info: Auto Saving ON")
			ASE=1
	Popup_Settings()
		set name = "Toggle Popups"
		set category="Other"
		if(GetPops)
			alert("System Info: Popups OFF")
			GetPops=0
		else
			alert("System Info: Popups ON")
			GetPops=1
	EnergySetting()
		set category="Other"
		if(!KiSet)
			KiSet=1
			usr<<"Energy attacks set to kill."
		else
			KiSet=0
			usr<<"Energy attacks set to knock out."
	DeflectionSetting()
		set category="Other"
		if(DRenabled)
			DRenabled=0
			usr<<"Blast Deflection/Reflection is disabled."
		else
			DRenabled=1
			usr<<"Blast Deflection/Reflection is enabled."
mob/var
	ExpandPower=0
	expandlevel=0
	expandicon
	var/list/BEoverlays=new/list
obj/Body_Expand/verb/Body_Expand()
	set category="Skills"
	if(usr.Ki<500*usr.expandlevel)
		usr<<"You dont have the energy to push this ability any further."
		return
	usr.expandlevel+=1
	if(usr.expandlevel==1)
		usr<<"You expand your muscles."
		usr.expandicon=usr.icon
	else usr<<"You expand your muscles to [usr.expandlevel] times their normal size."
	usr.ExpandPower+=usr.MaxBP*0.25
	usr.Str*=1.3
	usr.StrMod*=1.3
	usr.End*=1.1
	usr.EndMod*=1.1
	usr.Spd/=1.2
	usr.SpdMod/=1.2
	usr.orefire*=1.2
	usr.KiRegen*=0.7
	//Appearance stuff...
	if(usr.icon=='White Male Muscular 2.dmi') usr.icon='White Male Muscular 3.dmi'
	if(usr.icon=='White Male Muscular.dmi') usr.icon='White Male Muscular 2.dmi'
	if(usr.icon=='White Male.dmi') usr.icon='White Male Muscular.dmi'
	if(usr.icon=='White Male Skinny.dmi') usr.icon='White Male.dmi'
	if(usr.icon=='Tan Male.dmi') usr.icon='Tan Male Muscular.dmi'
	if(usr.expandlevel==1)
		if(usr.Race=="Spicer")
			usr.BEoverlays=new/list
			usr.BEoverlays.Add(usr.overlays)
			usr.overlays=new/list
			flick('MakyoMorph.dmi',usr)
			usr.icon='Big Garlic.dmi'
		if(usr.icon=='Changeling Form 4.dmi') usr.icon='Changeling Full Power.dmi'
		if(usr.ssj==1&&usr.ultrassj)
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.ssjhair
			usr.overlays-=usr.ssjhair
			usr.overlays-=usr.ussjhair
			usr.overlays-=usr.ussjhair
			usr.overlays-=usr.ssjfphair
			usr.overlays-=usr.ssjfphair
			usr.overlays-=usr.ssj2hair
			usr.overlays-=usr.ssj2hair
			usr.overlays-=usr.ssj3hair
			usr.overlays-=usr.ssj3hair
			usr.overlays+=usr.ussjhair
			usr.icon = 'White Male Muscular 2.dmi'
	if(usr.expandlevel==4)
		usr.ExpandRevert()
mob/proc/ExpandRevert()
	if(expandlevel)
		icon=expandicon
		if(Race=="Spicer") overlays.Add(BEoverlays)
		usr<<"You stop forcing your muscles to expand."
		while(expandlevel>0)
			expandlevel-=1
			ExpandPower=0
			Str/=1.3
			StrMod/=1.3
			End/=1.1
			EndMod/=1.1
			Spd*=1.2
			SpdMod*=1.2
			orefire/=1.2
			KiRegen/=0.7
mob/var
	Conjurer
	ConjureX=1
	ConjureY=1
	ConjureZ=1
obj/Conjure
	verb/DeConjure()
		set category="Skills"
		var/list/Demons=new/list
		for(var/mob/Demon) if(Demon.client) if(Demon.Conjurer==usr.key) Demons.Add(Demon)
		var/mob/Choice=input("Send back which Demon?") in Demons
		Choice<<"[usr] has sent you back from whence you came."
		var/image/I=image(icon='Black Hole.dmi',icon_state="full")
		flick(I,Choice)
		Choice.loc=locate(Choice.ConjureX,Choice.ConjureY,Choice.ConjureZ)
		flick(I,Choice)
	verb/Conjure()
		set category="Skills"
		usr.Ki*=0.5
		usr.HP*=0.5
		var/HoldPower=0
		var/Reason=""
		var/list/Demons=new/list
		for(var/mob/Demon) if(Demon.client) if(Demon.Race=="Demon") Demons.Add(Demon)
		var/mob/Choice=input("Conjure which Demon?") in Demons
		switch(input(usr,"Choose between the rewards", "", text) in list ("Grant Power", "Unlock Potential", "Restore Youth"))
			if("Grant Power")
				HoldPower=usr.Base_BP
				Reason="Give you his power."
			if("Unlock Potential")
				Reason="Unlock your potential"
			if("Restore Youth")
				Reason="Restore your youth"
		spawn switch(input(Choice,"[usr] wishes to conjure you from the underworld to his location to: [Reason]", "", text) in list ("No", "Yes",))
			if("Yes")
				if(usr)
					usr<<"[Choice] has agreed to be conjured to you."

					if(Reason=="Give you his power")
						Choice.Base_BP+=round((HoldPower*0.25),1)
					if(Reason=="Unlock Potential")
						var/boost=Choice.BPMod*Choice.UPMod*Choice.StatRank*World_BP_Mod*World_Stat_Mod*Choice.BPRank
						if(boost>Choice.RecordBP*4) boost=Choice.RecordBP*4
						Choice.RecordBP+=boost
						Choice.RecordBP+=250*Choice.UPMod
						Choice.Pow+=(250*Choice.PowMod)
						Choice.MaxKi+=100*Choice.KiMod
						Choice.kimanip+=5
						Choice.flightskill+=(10*Choice.flightmod)
						Choice.haszanzo=1
						Choice.zanzoskill+=(10*Choice.zanzomod)
						Choice.MaxBPpcnt+=(25*Choice.KiRegen)
						Choice.GravMastered+=25*Choice.GravMod
						Choice.DeclineAge+=5
					if(Reason=="Restore Youth")
						if(Choice.Age&&Choice.Body>=25)
							Choice.Age=18
							Choice.Body=18
						else
							Choice.Age=15
							Choice.Body=15
					if(Choice.Base_BP <= 10*usr.Base_BP*(usr.BPMod*10))
						Choice.ConjureX=Choice.x
						Choice.ConjureY=Choice.y
						Choice.ConjureZ=Choice.z
						oview(usr)<<"[usr] conjures the demon [Choice] to do his bidding!"
						var/image/I=image(icon='Black Hole.dmi',icon_state="full")
						flick(I,Choice)
						Choice.loc=locate(usr.x,usr.y-1,usr.z)
						flick(I,Choice)
						spawn(1) step(Choice,SOUTH)
						Choice.Conjurer=usr.key
					else
						oview(usr)<<"[usr] failed to conjure the demon [Choice] to do his bidding and was conjured instead!"
						usr.loc=locate(Choice.x,Choice.y-1,Choice.z)

			else if(usr) usr<<"[Choice] has denied the conjurer."