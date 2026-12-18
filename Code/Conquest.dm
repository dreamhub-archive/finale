mob/var
	Oloc
	Overbs
/*
Scientists should be able to make these
You can name the computer
Add a list of bounties which bounty hunters can download from the central computer with a proper PDA
Add a password to the computer to change anything
You can name the Planet if your computer is most advanced on it
You can add a com to it to send messages to all coms across the Planet
You can add a monitor to it which will allow, something, gotta figure that out
In the space.dmi there are other tech things that could be added to it for some reason
In cables.dmi there are, cables.
Site-to-site transporters that can be linked to the computer
A Link option, for People that own more than one computer and want to link them together from afar,
so that messages recieved on one go to both, and etc.

Scientists will now need the central computer and the proper components installed to do anything
technological. They need the Computer with a component to allow them to build Androids, to allow
them to clone People (Add a cloning tank to it thats the component), to even allow them to Create
new technology they must have some kind of Materializer installed (Perhaps it or some derivative
could also materialize food, that could be an extra installable feature just to the materializer)

The question is, how will they get the Central Computer in the first Place? A shop of some kind,
perhaps a specialty shop, sells basic computers for 50000 zenni, the scientists have to go from
there and perhaps at a certain tech they can create their own for 10000 zenni maybe.

Of course it needs sources of power. I think upgradeable nuclear cores should do it and certain
modules would require more energy from the nuclear core to perform their function, then the core
would be temporarily drained. Also you can perhaps have other options with other advantages or
disadvantages, perhaps a Sun out in space could have solar panels near it to gather energy, it
would be perpetual and recover faster but perhaps not have the maximum energy. In space would be the
best Place to have a lab anyway probably, but of course to get there youd have to already have a
lab capable of making such space faring technology.
*/
obj/var
	DrillRate=1
	DrillSpeed=1
	Resources=1
obj/Power_Drill
	density=1
	SaveItem=1
	icon = 'Computer.dmi'
	icon_state="Terminal"
	name = "Power Drill"
	pixel_x=-22
	New()
		..()
		while(src)
			if(DrillRate>0)
				Resources+=DrillRate
			sleep(5000/(src.DrillSpeed+1))
	Click()
		if(Resources>0)
			usr<<"<font color=yellow><b>You withdraw [FullNum(Resources)] from the Power Drill. ([FullNum(1000/(DrillSpeed+1))] Speed & [FullNum((DrillRate+1))] Drill Rate)"
			usr.zenni+=Resources
			Resources=0
		else
			usr<<"<font color=yellow><b>There are no resources left in the drill at this moment."
	verb/Upgrade()
		set src in oview(1)
		set category=null
		var/list/Choices=new/list
		Choices.Add("Drill Speed")
		Choices.Add("Drill Rate")
		Choices.Add("Cancel")
		var/A=input("Upgrade what?") in Choices
		if(A=="Cancel") return
		if(A=="Drill Rate")
			var/Opt=input("How much Zenni to add?") as num
			if(usr.zenni<Opt)
				usr<<"You do not have enough money ([FullNum(Opt)]z)"
				return
			DrillRate+=(Opt/40000)*usr.techmod
			usr.zenni-=Opt
			usr<<"Dill Rate increased ([FullNum(DrillRate+1)]z)."
		if(A=="Drill Speed")
			var/Opt=input("How much Zenni to add?") as num
			if(usr.zenni<Opt)
				usr<<"You do not have enough money ([FullNum(Opt)]z)"
				return
			DrillSpeed+=(Opt/20000)*usr.techmod
			usr.zenni-=Opt
			usr<<"Drill Speed increased ([FullNum(1000/(DrillSpeed+1))]x)."

obj/Super_Computer
	density=1
	icon = 'Computer.dmi'
	icon_state="Computer"
	name = "Super Computer"
	pixel_x=-22
	SaveItem=1
	var/controller //who controls the star
	var/destroyed
	verb/Encrypt() //Lets you assimilate with the computer.
		set src in oview(1)
		set category=null
		if(!controller)
			usr<<"You have programmed the super computer to access only to your DNA."
			controller=usr.key
		else usr<<"The Super Computer has already been encrypted."
	verb/Use()
		set src in oview(1)
		set category=null
		if(controller==usr.key)
			var/list/Choices=new/list
			Choices.Add("Make Droid")
			Choices.Add("Transfer")
			Choices.Add("Destroy All Androids")
			Choices.Add("Decrypt")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Make Droid")
					var/mob/A=new/mob/Clone
					A.displaykey=usr.key
					A.TextSize=usr.TextSize
					A.Player=0
					A.Race="Android"
					A.spacebreather=1
					A.Class="None"
					A.attackable=1
					A.SayColor=usr.SayColor
					A.bursticon=usr.bursticon
					A.burststate=usr.burststate
					A.CBLASTICON=usr.CBLASTICON
					A.CBLASTSTATE=usr.CBLASTSTATE
					A.icon=usr.icon
					A.oicon=usr.oicon
					A.BLASTICON=usr.BLASTICON
					A.BLASTSTATE=usr.BLASTSTATE
					A.Cblastpower=usr.Cblastpower
					A.InclineAge=25
					A.DeclineAge=rand(40,60)
					A.kinxt=10
					A.kinxtadd=5
					A.Makkankoicon=usr.Makkankoicon
					A.WaveIcon=usr.WaveIcon
					A.ITMod=2
					A.healmod=2
					A.zanzomod=2
					A.zanzoskill=1
					A.ShinkenMod=1
					A.flightmod=4
					A.flightskill=1
					A.BPMod=1.8
					A.MaxBPpcnt=500
					A.MaxAnger=200
					A.KiMod=2
					A.PowMod=2
					A.StrMod=2
					A.SpdMod=1
					A.EndMod=2
					A.BirthYear=Year
					A.OffenseMod=2
					A.DefenseMod=2
					A.MaxKi=20
					A.Pow=1
					A.Str=1
					A.Spd=1
					A.Res=1
					A.Offense=1
					A.Defense=1
					A.kimanip=1
					A.HPRegen=2
					A.KiRegen=5
					A.ZenkaiMod=2
					A.TrainMod=2
					A.MedMod=2
					A.SparMod=2
					A.RecordBP=520
					A.BP=1000
					A.Body=10
					A.Age=10
					A.SAge=10
					A.GravMastered=20
					A.GravMod=2
					A.techskill=1
					A.techmod=2
					A.zenni=usr.zenni
					A.haszanzo=1
					A.Savable=0
					A.loc=locate(x,y-1,z)
					A.name="Android Body"
					A.icon='GochekAndroid.dmi'
					A.oicon=A.icon
					A.nokill=1
					A.move=1
				if("Transfer")
					var/list/Clones=new/list
					for(var/mob/A in oview(5)) Clones.Add(A)
					var/Cloness=input("Transfer to which body?") in Clones
					for(var/mob/M in oview(5))
						if(Cloness==M)
							if(M.key==null)
								M.Overbs += usr.verbs
								M.Oloc = usr.loc
								for(var/obj/KiAttacks/O in usr.contents)
									var/obj/W=new O.type
									W.kilevel=O.kilevel
									W.kixp=O.kixp
									W.kinxt=O.kinxt
									W.suffix=O.suffix
									M.contents+=W
								for(var/obj/O in usr.contents)
									if(!istype(O,/obj/KiAttacks))
										var/obj/W=new O.type
										M.contents+=W
								sleep(1)
								M.key = usr.key
								walk_towards(M,0)
								walk_towards(usr,0)
								M.loc = M.Oloc
								M.verbs += M.Overbs
								M.contents += M.ocontents
								M.Savable=1
				if("Destroy All Metas")
					for(var/mob/Clone/A)
						//if(A.client) for(var/mob/B) if(!istype(B,/mob/Meta)&&B.displaykey==A.key) B.key=A.key
						if(!A.client) del(A)
				if("Decrypt")
					//for(var/mob/B) if(!istype(B,/mob/Meta)&&B.displaykey==usr.key) B.key=usr.key
					controller=null
		else
			usr<<"You do not know the encryption key."

obj/Central_Computer
	density=1
	var/controller //who controls the star
	var/destroyed
	Click() //Lets you assimilate with the computer.
		if(!controller)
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
			Choices.Add("Destroy All Metas")
			Choices.Add("Shutdown Core")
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
					A.Race="Meta"
					A.spacebreather=1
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
					A.name="[rand(1,1000)]"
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
				if("Shutdown Core")
					for(var/obj/Core_Computer/A)
						//if(A.client) for(var/mob/B) if(!istype(B,/mob/Meta)&&B.displaykey==A.key) B.key=A.key
						del(A)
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