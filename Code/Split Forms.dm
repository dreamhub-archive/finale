mob/var/tmp/nokill
mob/var/hasSplitform
mob/Splitform
	var/function
	New()
		..()
		spawn while(src)
			sleep(10)
			if(HP<=0)
				view(src)<<"[src] has been defeated."
				del(src)
	Click()
		if(displaykey==usr.key)
			var/list/Choices=new/list
			Choices.Add("Follow")
			Choices.Add("Stop")
			Choices.Add("Attack Target")
			Choices.Add("Attack Nearest")
			Choices.Add("Destroy Splitforms")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Attack Nearest")
					function=4
					spawn while(function==4)
						sleep(refire)
						for(var/mob/M in oview(12))
							if(!istype(M,/mob/Meta)&&M.client)
								var/approved=1
								for(var/obj/Core_Computer/A) if(A.controller==M.key) approved=0
								if(approved)
									if(prob(20))
										var/bcolor=BLASTICON
										bcolor+=rgb(blastR,blastG,blastB)
										var/obj/A=new/obj/attack/blast
										A.loc=locate(x,y,z)
										A.Burnout()
										A.icon=bcolor
										A.icon_state=BLASTSTATE
										A.density=1
										A.shockwave=1
										A.Pow=(Pow*5)
										A.BP=BP
										A.KiSetting=KiSet
										A.owner=src
										walk(A,dir)
									else if(prob(10)) step_rand(src)
									else step_towards(src,M)
							break
				if("Destroy Splitforms") for(var/mob/Splitform/A) if(A.displaykey==usr.key) del(A)
				if("Follow")
					function=1
					spawn while(function==1)
						sleep(5)
						if(prob(20)) step_rand(src)
						else step_towards(src,usr)
				if("Stop") function=2
				if("Attack Target")
					function=3
					var/mob/list/Targets=new/list
					for(var/mob/M in view(12)) Targets.Add(M)
					var/mob/Choice=input("Attack who?") in Targets
					for(var/mob/M in oview(12)) if(Choice==M)
						spawn while(function==3)
							sleep(refire)
							if(prob(20))
								var/bcolor=BLASTICON
								bcolor+=rgb(blastR,blastG,blastB)
								var/obj/A=new/obj/attack/blast
								A.loc=locate(x,y,z)
								A.Burnout()
								A.icon=bcolor
								A.icon_state=BLASTSTATE
								A.density=1
								A.shockwave=1
								A.Pow=(Pow*5)
								A.BP=BP
								A.KiSetting=KiSet
								A.owner=src
								walk(A,dir)
							else if(prob(10)) step_rand(src)
							else step_towards(src,M)
obj/SplitForm
	var/Splitformskill=1
	verb/SplitForm()
		set category="Skills"
		var/Splitforms=0
		for(var/mob/Splitform/Z) if(Z.displaykey==usr.key) Splitforms+=1
		if(Splitforms<Splitformskill)
			if(prob(50/Splitformskill/Splitformskill/Splitformskill))
				usr<<"Your Split form skill has increased.."
				Splitformskill+=1
			usr.Ki-=usr.MaxKi*(0.5/Splitformskill)
			var/mob/A=new/mob/Splitform
			A.temporary=1
			A.displaykey=usr.key
			A.TextSize=usr.TextSize
			A.Player=0
			A.Race=usr.Race
			A.Class="None"
			A.attackable=1
			A.SayColor=usr.SayColor
			A.bursticon=usr.bursticon
			A.burststate=usr.burststate
			A.CBLASTICON=usr.CBLASTICON
			A.CBLASTSTATE=usr.CBLASTSTATE
			A.form=usr.form
			A.icon=usr.icon
			A.oicon=usr.oicon
			A.BLASTICON=usr.BLASTICON
			A.BLASTSTATE=usr.BLASTSTATE
			A.Cblastpower=usr.Cblastpower
			A.InclineAge=25
			A.DeclineAge=rand(90,110)
			A.refire=usr.refire
			A.orefire=usr.orefire
			A.kinxt=usr.kinxt
			A.kinxtadd=usr.kinxtadd
			A.Makkankoicon=usr.Makkankoicon
			A.WaveIcon=usr.WaveIcon
			A.ITMod=usr.ITMod
			A.healmod=usr.healmod
			A.zanzomod=usr.zanzomod
			A.zanzoskill=usr.zanzoskill+100
			A.ShinkenMod=usr.ShinkenMod
			A.flightmod=usr.flightmod
			A.canbeleeched=1
			A.flightskill=usr.flightskill
			A.BPMod=usr.BPMod
			A.MaxBPpcnt=usr.MaxBPpcnt
			A.MaxAnger=usr.MaxAnger
			A.KiMod=usr.KiMod
			A.PowMod=usr.PowMod
			A.StrMod=usr.StrMod
			A.SpdMod=usr.SpdMod
			A.EndMod=usr.EndMod
			A.BirthYear=usr.BirthYear
			A.OffenseMod=usr.OffenseMod
			A.DefenseMod=usr.DefenseMod
			A.MaxKi=usr.MaxKi
			A.Pow=usr.Pow
			A.Str=usr.Str
			A.Spd=usr.Spd
			A.End=usr.End*5
			A.Res=usr.Res
			A.Offense=usr.Offense
			A.Defense=usr.Defense
			A.kimanip=usr.kimanip
			A.GravMod=usr.GravMod
			A.HPRegen=usr.HPRegen*0.1
			A.KiRegen=usr.KiRegen*0.1
			A.ZenkaiMod=usr.ZenkaiMod
			A.RecordBP=usr.RecordBP*1.01
			A.BP=usr.RecordBP*usr.BPMod
			A.Body=usr.Body
			A.Age=usr.Age
			A.SAge=usr.SAge
			A.GravMastered=usr.GravMastered
			A.GravMod=usr.GravMod
			A.techskill=usr.techskill
			A.techmod=usr.techmod
			A.haszanzo=1
			A.comboon=usr.comboon
			A.Savable=0
			A.loc=locate(usr.x+rand(-1,1),usr.y+rand(-1,1),usr.z)
			A.name="[usr.name] Copy"
			A.displaykey=usr.key
			A.icon=usr.icon
			A.overlays.Add(usr.overlays)
			A.HP=usr.HP
			A.Ki=usr.Ki
			A.nokill=1
			A.move=1
			if(usr.Race=="Bio-Android")
				A.overlays.Remove(A.overlays)
				A.icon='Cell Jr.dmi'
				var/icon/I=new(A.icon)
				I.Scale(16,16)
				A.icon=I
			if(usr.Race=="Majin")
				A.overlays.Remove(A.overlays)
				var/icon/I=new(A.icon)
				I.Scale(16,16)
				A.icon=I
			if(usr.Race=="Intelijin"|usr.Class=="Intelijin") A.icon='GochekAndroid.dmi'
		else usr<<"You do not have the skill to create this many Splitforms."