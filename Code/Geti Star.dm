obj/Meta_Inhabit
	var/hasbody
	verb/Inhabit()
		set category="Skills"
		if(!hasbody)
			var/list/PeopleList=new/list
			PeopleList+="Cancel"
			for(var/mob/Meta/P in oview(usr)) if(!P.client) PeopleList.Add(P.name)
			var/Choice=input("Take who's body?") in PeopleList
			if(Choice=="Cancel")
			else
				for(var/mob/M in oview(1,usr))
					if(M.name==Choice)
						if(!M.KO&&!hasbody)
							hasbody=1
							usr.absorbadd+=M.RecordBP*M.Body*World_BP_Mod
							usr.absorbadd+=M.absorbadd
							usr.hasssj=M.hasssj
							usr.hasssj2=M.hasssj2
							usr.icon=M.icon
							usr.hair=rgb(100,100,100)
							usr.stored_race="[usr.Race]"
							usr.stored_class="[usr.Class]"
							M.ReibiAbsorber="[usr.name]"
							usr.Apeshitskill=M.Apeshitskill+5
							usr.Class="Meta"
							usr.Race="Meta-[usr.stored_race]"
							view(usr)<<"[usr] inhabits [M]'s body!"
							M.loc=locate(150,150,27)
						else usr<<"They cant be knocked out."
		else
			usr<<"You need to be in your true body."
	verb/Inhabit_Player()
		set category="Skills"
		if(!hasbody)
			var/list/PeopleList=new/list
			PeopleList+="Cancel"
			for(var/mob/P in oview(usr)) if(P.client) PeopleList.Add(P.name)
			var/Choice=input("Take who's body?") in PeopleList
			if(Choice=="Cancel")
				return
			else
				for(var/mob/M in oview(1,usr))
					if(M.name==Choice)
						if(M.KO&&!hasbody&&M.client)
							hasbody=1
							usr.absorbadd+=M.RecordBP*M.BPMod*World_BP_Mod
							usr.absorbadd+=M.absorbadd
							usr.icon=M.icon
							usr.hair=rgb(100,100,100)
							usr.stored_race="[usr.Race]"
							usr.stored_class="[usr.Class]"
							M.ReibiAbsorber="[usr.name]"
							usr.Apeshitskill=M.Apeshitskill+5
							usr.Class="Meta"
							usr.Race="Meta-[M.Race]"
							view(usr)<<"[usr] inhabits [M]'s body!"
							M.loc=locate(150,150,8)
							if(M.client)
								M.client.perspective=EYE_PERSPECTIVE
								M.client.eye=usr
						else usr<<"They cant be knocked out."
		else
			usr<<"You need to be in your true body."
	verb/Return_To_Body()
		set category = "Skills"
		if(hasbody)
			hasbody=0
			usr<<"You give up the body you possessed."
			usr.icon=usr.oicon
			usr.absorbadd=0
			usr.Class="[usr.stored_class]"
			usr.Race="[usr.stored_race]"
			usr.overlays-='Bebi Face Stripes.dmi'
			for(var/mob/M) if(M.ReibiAbsorber==usr.name)
				M.loc=locate(usr.x-1,usr.y,usr.z)
				M.ReibiAbsorber=null
				if(M.client)
					M.client.perspective=EYE_PERSPECTIVE
					M.client.eye=M

mob/var
	stored_class=""
	stored_race=""
mob/var/metafied
mob/Clone
	name = "Clone"
	Race = ""
mob/Meta
	var/function
	New()
		..()
		spawn while(src)
			sleep(10)
			if(HP<=0)
				flick('MetaRepair.dmi',src)
				view(src)<<"[src] has been defeated."
				del(src)
	Click()
		if(displaykey==usr.key)
			var/list/Choices=new/list
			Choices.Add("Destroy Meta")
			Choices.Add("Follow")
			Choices.Add("Attack Target")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Attack Nearest")
					function=4
					spawn while(function==4)
						sleep(refire)
						for(var/mob/M in oview(12))
							if(M.client)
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
				if("Destroy Meta")
					flick('MetaRepair.dmi',src)
					del(src)
				if("Follow")
					function=1
					spawn while(function==1)
						sleep(5)
						if(prob(20)) step_rand(src)
						else step_towards(src,usr)
				if("Stop") function=2
				if("Attack Target")
					function=3
					var/list/Targets=new/list
					for(var/mob/M in oview(12)) if(M.client) Targets.Add(M)
					var/Choice=input("Attack who?") in Targets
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
obj/Core_Computer
	density=1
	var/controller //who controls the star
	var/destroyed
	Click() //Lets you assimilate with the computer.
		if(!controller&&usr.Race=="Meta"||!controller&&usr.Race=="Intelijin")
			usr<<"You have assimilated with the Geti Star, you are now in control."
			controller=usr.key
			usr.contents+=new /obj/Meta_Inhabit
			usr.contents+=new /obj/CreateMeta
			usr.loc=locate(x,y-1,z)
			usr.dir=NORTH
		else if(controller!=usr.key) usr<<"The Core does not allow you access."
		else if(controller==usr.key)
			var/list/Choices=new/list
			Choices.Add("Create Meta")
			Choices.Add("Observe Meta")
			Choices.Add("Disassimilate")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Create Meta")
					var/mob/A=new/mob/Meta
					A.contents+=new/obj/CreateMeta
					A.temporary=1
					A.displaykey=usr.key
					A.TextSize=usr.TextSize
					A.Player=0
					A.Race="Meta Clone"
					A.spacebreather=1
					A.Class="Clone"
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
					A.refire=usr.refire/2
					A.orefire=usr.orefire/2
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
					for(var/mob/Y) if(!istype(Y,/mob/Meta)&&Y.name==usr.name) A.End=usr.End*5
					A.Res=usr.Res
					A.Offense=usr.Offense
					A.Defense=usr.Defense
					A.kimanip=usr.kimanip
					A.GravMod=usr.GravMod
					A.HPRegen=usr.HPRegen*0.1
					A.KiRegen=usr.KiRegen*0.1
					A.ZenkaiMod=usr.ZenkaiMod
					A.TrainMod=usr.TrainMod
					A.MedMod=usr.MedMod
					A.SparMod=usr.SparMod
					A.RecordBP=usr.RecordBP
					A.BP=usr.RecordBP*usr.Body
					A.Body=25
					A.Age=usr.Age
					A.SAge=usr.SAge
					A.GravMastered=usr.GravMastered
					A.GravMod=usr.GravMod
					A.techskill=usr.techskill
					A.techmod=usr.techmod
					A.haszanzo=1
					A.Savable=0
					A.loc=locate(x,y-1,z)
					A.name="[usr.name] Model-#[rand(1,1000)]"
					var/icon/I=new(A.icon)
					I.Blend(rgb(50,100,200,255),ICON_MULTIPLY)
					A.icon=I
					A.oicon=I
					A.nokill=1
					A.move=1
					for(var/obj/KiAttacks/O in usr.contents)
						var/obj/W=new O.type
						W.kilevel=O.kilevel
						W.kixp=O.kixp
						W.kinxt=O.kinxt
						W.suffix=O.suffix
						A.contents+=W
				if("Observe Meta")
					var/list/Metas=new/list
					for(var/mob/Meta/A) Metas.Add(A)
					var/Choice=input("Observe which?") in Metas
					for(var/mob/Meta/A) if(Choice==A)
						usr.client.perspective=EYE_PERSPECTIVE
						usr.client.eye=A
				if("Destroy All Metas")
					for(var/mob/Meta/A)
						//if(A.client) for(var/mob/B) if(!istype(B,/mob/Meta)&&B.displaykey==A.key) B.key=A.key
						if(!A.client) del(A)
				if("Disassimilate")
					//for(var/mob/B) if(!istype(B,/mob/Meta)&&B.displaykey==usr.key) B.key=usr.key
					controller=null
	New()
		..()
		var/image/A=image(icon='Space.dmi',icon_state="1")
		var/image/B=image(icon='Space.dmi',icon_state="2")
		var/image/C=image(icon='Space.dmi',icon_state="3")
		var/image/D=image(icon='Space.dmi',icon_state="4")
		A.pixel_y+=16
		A.pixel_x-=16
		B.pixel_y+=16
		B.pixel_x+=16
		C.pixel_y-=16
		C.pixel_x-=16
		D.pixel_y-=16
		D.pixel_x+=16
		overlays+=A
		overlays+=B
		overlays+=C
		overlays+=D
mob/proc/MetaRepair()
	overlays+='MetaRepair.dmi'
	while(HP<100|Ki<MaxKi)
		sleep(10)
		HP+=10
		Ki+=MaxKi*0.1
	overlays-='MetaRepair.dmi'
obj/CreateMeta/verb/CreateMeta()
	set category="Metas"
	var/mob/A=new/mob/Meta
	A.contents+=new/obj/CreateMeta
	A.temporary=1
	A.displaykey=usr.key
	A.TextSize=usr.TextSize
	A.Player=0
	A.Race="Meta Clone"
	A.spacebreather=1
	A.Class="Clone"
	A.attackable=1
	A.SayColor=usr.SayColor
	A.bursticon=usr.bursticon
	A.burststate=usr.burststate
	A.CBLASTICON=usr.CBLASTICON
	A.CBLASTSTATE=usr.CBLASTSTATE
	A.form=usr.form
	A.absorbadd+=usr.absorbadd
	A.icon=usr.icon
	A.oicon=usr.oicon
	A.BLASTICON=usr.BLASTICON
	A.BLASTSTATE=usr.BLASTSTATE
	A.Cblastpower=usr.Cblastpower
	A.InclineAge=25
	A.DeclineAge=rand(90,110)
	A.refire=usr.refire/2
	A.orefire=usr.orefire/2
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
	for(var/mob/Y) if(!istype(Y,/mob/Meta)&&Y.name==usr.name) A.End=usr.End*5
	A.Res=usr.Res
	A.Offense=usr.Offense
	A.Defense=usr.Defense
	A.kimanip=usr.kimanip
	A.GravMod=usr.GravMod
	A.HPRegen=usr.HPRegen*0.1
	A.KiRegen=usr.KiRegen*0.1
	A.ZenkaiMod=usr.ZenkaiMod*2
	A.TrainMod=usr.TrainMod*2
	A.MedMod=usr.MedMod*2
	A.SparMod=usr.SparMod*2
	A.RecordBP=usr.RecordBP
	A.BP=(usr.RecordBP*usr.Body)/2
	A.Body=usr.Body
	A.Age=usr.Age
	A.SAge=usr.SAge
	A.GravMastered=usr.GravMastered
	A.GravMod=usr.GravMod
	A.techskill=usr.techskill
	A.techmod=usr.techmod
	A.haszanzo=1
	A.Savable=0
	A.loc=locate(usr.x,usr.y-1,usr.z)
	A.name="[usr.name] Model-#[rand(1,1000)]"
	var/icon/I=new(A.icon)
	I.Blend(rgb(50,100,200,255),ICON_MULTIPLY)
	A.icon=I
	A.oicon=I
	A.nokill=1
	A.move=1
	for(var/obj/KiAttacks/O in usr.contents)
		var/obj/W=new O.type
		W.kilevel=O.kilevel
		W.kixp=O.kixp
		W.kinxt=O.kinxt
		W.suffix=O.suffix
		A.contents+=W
mob/Admin3/verb/Blendicon(mob/A in world)
	set category="Admin"
	var/icon/I=new(A.oicon)
	var/grrr=input("Add, Subtract, MultiBPy. 1 to 3") as num
	var/rr=input("Red") as num
	var/gg=input("Green") as num
	var/bb=input("Blue") as num
	var/eh=input("Alpha") as num
	if(grrr==1) I.Blend(rgb(rr,gg,bb,eh),ICON_ADD)
	else if(grrr==2) I.Blend(rgb(rr,gg,bb,eh),ICON_SUBTRACT)
	else I.Blend(rgb(rr,gg,bb,eh),ICON_MULTIPLY)
	A.icon=I