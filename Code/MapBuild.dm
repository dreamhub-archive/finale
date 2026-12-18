area
	Inside //Placed where built things are, so it doesnt have weather inside.
area
	Outside//Outside, so it gets affected by weather.
	icon='Weather.dmi'
area
	Vegeta
		icon='Weather.dmi'
		icon_state=""
		layer=4
	Earth
		icon='Weather.dmi'
		icon_state=""
		layer=4
	Kanzabar
		icon='Weather.dmi'
		icon_state=""
		layer=4
	Arconia
		icon='Weather.dmi'
		icon_state=""
		layer=4
	Ramek
		icon='Weather.dmi'
		icon_state=""
		layer=4
	Changeling
		icon='Weather.dmi'
		icon_state=""
		layer=4





var/builtobjects=0
mob/var/buildon
mob/var/tmp/upgrading
obj/var
	BUILDRES=1
	BUILDPASS
	BUILDOWNER
turf/var
	Resistance=1
	password
	owner
	isbuilt
mob/proc/AddBuilds()
	for(var/A in typesof(/turf/build)) if(A!=/turf/build)
		if(prob(5)) sleep(1)
		var/turf/build/C=new A(locate(1,1,1))
		var/obj/build/B=new/obj/build
		B.icon=C.icon
		B.icon_state=C.icon_state
		B.savetype="[C.type]"
		B.name=C.name
		contents.Add(B)
		del(C)
	for(var/A in typesof(/obj/buildables)) if(A!=/obj/buildables)
		if(prob(5)) sleep(1)
		var/obj/buildables/C=new A
		var/obj/build/B=new/obj/build
		B.icon=C.icon
		B.icon_state=C.icon_state
		B.savetype="[C.type]"
		B.name=C.name
		contents.Add(B)
		del(C)
mob/verb/BuildToggle()
	set category="Other"
	if(!buildon)
		buildon=1
		usr<<"<b><font size=1>Building on."
		AddBuilds()
	else
		usr<<"<b><font size=1>Building off."
		buildon=0
		for(var/obj/build/A in contents) del(A)
obj/build
	Click() if(usr.buildon)
		builtobjects+=1
		if(savetype=="/turf/build/SecurityWall")
			var/turf/A=new/turf/build/SecurityWall(locate(usr.x,usr.y,usr.z))
			A.owner=usr.name
		else if(savetype=="/turf/build/SecurityDoor")
			var/turf/A=new/turf/build/SecurityDoor(locate(usr.x,usr.y,usr.z))
			A.password=input("Enter a permanent password for this door.") as text
			A.owner=usr.name
		else for(var/turf/C in view(0,usr)) new savetype(locate(usr.x,usr.y,usr.z))
obj/buildables
	tpalm
		icon='turfs.dmi'
		icon_state="1"
		layer=MOB_LAYER+1
		New()
			..()
			icon=null
			icon_state=null
			var/amount=6
			while(amount)
				var/image/I=image(icon='turfs.dmi',icon_state="[amount]")
				if(amount==6)
					I.pixel_x+=16
					I.pixel_y+=64
				if(amount==5)
					I.pixel_x-=16
					I.pixel_y+=64
				if(amount==4)
					I.pixel_x+=16
					I.pixel_y+=32
				if(amount==3)
					I.pixel_x-=16
					I.pixel_y+=32
				if(amount==2) I.pixel_x+=16
				if(amount==1) I.pixel_x-=16
				overlays+=I
				amount-=1
	Door
		icon='Turfs 11.dmi'
		icon_state="closed"
		density=1
		opacity=1
		Click()
			if(icon_state=="closed")
				flick("opening",src)
				density=0
				opacity=0
				icon_state="open"
				sleep(300)
				flick("closing",src)
				density=1
				opacity=1
				icon_state="closed"
	o37
		icon='Turf3.dmi'
		icon_state="168"
		density=1
	o38
		icon='Turf3.dmi'
		icon_state="169"
		density=1
	table
		icon='turfs.dmi'
		icon_state="Table"
		density=1
	grain1
		icon='Turfs 1.dmi'
		icon_state="grain1"
	Sign
		icon='Sign.dmi'
		density=1
		var/Message="<font color=#FF0000>Nothing is written on this sign..."
		Click() usr<<"[Message]"
		verb/ChangeMessage()
			set category=null
			set src in oview(1)
			Message=input("") as text
	Statue
		icon='Turf 57.dmi'
		icon_state="101"
		density=1
		var/Words="<font color=#FF0000>Nothing is written on this statue..."
		Click() usr<<"[Words]"
		verb/ChangeWords()
			set category=null
			set src in oview(1)
			Words=input("") as text
	glass1
		icon='Space.dmi'
		icon_state="glass1"
		density=1
		layer=MOB_LAYER+1
	tableL
		icon='Turfs 2.dmi'
		icon_state="tableL"
		density=1
	tableR
		icon='Turfs 2.dmi'
		icon_state="tableR"
		density=1
	tableM
		icon='Turfs 2.dmi'
		icon_state="tableM"
		density=1
	borderN
		icon='Misc.dmi'
		icon_state="N"
		density=1
	borderS
		icon='Misc.dmi'
		icon_state="S"
		density=1
	borderE
		icon='Misc.dmi'
		icon_state="E"
		density=1
	borderW
		icon='Misc.dmi'
		icon_state="W"
		density=1
	waterfall
		icon='Turfs 1.dmi'
		icon_state="waterfall"
		density=1
		layer=MOB_LAYER+1
	lightwaterfall
		icon='Turfs 1.dmi'
		icon_state="lightwaterfall"
		density=1
		layer=MOB_LAYER+1
	flowers
		icon='Turfs 1.dmi'
		icon_state="flowers"
	barrel
		icon='Turfs 2.dmi'
		icon_state="barrel"
		density=1
	chair
		icon='turfs.dmi'
		icon_state="Chair"
	strangetree
		icon='Turfs 1.dmi'
		icon_state="smalltree"
		density=1
	smalltree
		icon='Turfs 2.dmi'
		icon_state="treeb"
		density=1
	bedS
		icon='Turfs 2.dmi'
		icon_state="BEDL"
	bedN
		icon='Turfs 2.dmi'
		icon_state="BEDR"
	tree2
		icon='Turfs 5.dmi'
		icon_state="tree"
		density=1
	box2
		icon='Turfs 5.dmi'
		icon_state="box"
		density=1
	deadtree
		icon='Trees.dmi'
		icon_state="Dead Tree1"
		density=1
	tree2
		icon='Trees.dmi'
		icon_state="Tree1"
		density=1
	trees3
		icon='tree3.dmi'
		density=1
	trees2
		icon='turfs.dmi'
		icon_state="bush"
		density=1
	CURSES
		icon='Icons.dmi'
		icon_state="CURSES!"
		density=1
	trees1
		icon='turfs.dmi'
		icon_state="groundPlant"
		density=1
	Torch1
		icon='Turf2.dmi'
		icon_state="168"
		density=1
	Torch2
		icon='Turf2.dmi'
		icon_state="169"
		density=1
	o3
		icon='Turf1.dmi'
		icon_state="knife"
		density=1
	o4
		icon='Turf1.dmi'
		icon_state="axe"
		density=1
	o5
		icon='Turf1.dmi'
		icon_state="sword crisscross"
		density=1
	o6
		icon='Turf1.dmi'
		icon_state="ladder"
		density=0
	o7
		icon='Turf1.dmi'
		icon_state="bow"
		density=0
	o8
		icon='Turf1.dmi'
		icon_state="arrow"
		density=0
	o34
		icon='Turf3.dmi'
		icon_state="161"
	o35
		icon='Turf3.dmi'
		icon_state="163"
	o36
		icon='Turf3.dmi'
		icon_state="167"
	o50
		icon='Turfs 5.dmi'
		icon_state="computer"
	o51
		icon='Turf3.dmi'
		icon_state="Plant"
	o52
		icon='Turfs 5.dmi'
		icon_state="ssystem"
	o53
		icon='Turfs 5.dmi'
		icon_state="micro"
	frozentree
		icon='Turfs 1.dmi'
		icon_state="frozentree"
		density=1
	brownrock
		icon='Turfs 1.dmi'
		icon_state="rock2"
		density=1
	earthrock
		icon='Turfs 2.dmi'
		icon_state="rock"
turf/build
	New()
		isbuilt=1
		new/area/Inside(locate(x,y,z))
	SecurityDoor
		icon='turfs.dmi'
		icon_state="doorclosed"
		opacity=1
		Click()
			if(icon_state=="doorclosed")
				var/guess=input("You must know the password to enter here.") as text
				if(guess==password)
					icon_state="dooropen"
					spawn(50) icon_state="doorclosed"
				else usr<<"Wrong!"
		Enter(mob/M)
			if(istype(M,/mob))
				if(icon_state=="doorclosed") return
				else return 1
			if(istype(M,/obj/attack))
				Resistance-=M.Pow
				if(Resistance<=0) new/turf/Ground8(locate(x,y,z))
				del(M)
		verb/Knock()
			set category=null
			set src in oview(1)
			oview(src)<<"**There is a knock at the door**"
		verb/Upgrade()
			set category="Other"
			set src in view(1)
			if(usr.KO) return
			if(Resistance<(usr.techskill**2)*10000)
				if(!usr.upgrading)
					usr.upgrading=1
					view(usr)<<"[usr] upgrades all of [owner]'s security walls to tech level [usr.techskill]"
					for(var/turf/build/SecurityDoor/A)
						if(prob(10)) sleep(1)
						if(A.owner==owner) if(A.Resistance<(usr.techskill**2)*10000) A.Resistance=(usr.techskill**2)*10000
					for(var/turf/build/SecurityWall/A)
						if(prob(10)) sleep(1)
						if(A.owner==owner) if(A.Resistance<(usr.techskill**2)*10000) A.Resistance=(usr.techskill**2)*10000
					usr.upgrading=0
				else usr<<"There is a time limit before you can use this a."
	SecurityWall
		icon='turfs.dmi'
		icon_state="SecurityWall"
		opacity=1
		Enter(mob/M)
			if(istype(M,/mob)) return
			if(istype(M,/obj/attack))
				Resistance-=M.Pow
				if(Resistance<=0) new/turf/Ground8(locate(x,y,z))
				del(M)
		verb/Upgrade()
			set category="Other"
			set src in view(1)
			if(usr.KO) return
			if(Resistance<(usr.techskill**2)*10000)
				if(!usr.upgrading)
					usr.upgrading=1
					view(usr)<<"[usr] upgrades all of [owner]'s security walls to tech level [usr.techskill]"
					for(var/turf/build/SecurityDoor/A)
						if(prob(10)) sleep(1)
						if(A.owner==owner) if(A.Resistance<(usr.techskill**2)*10000) A.Resistance+=(usr.techskill**2)*10000
					for(var/turf/build/SecurityWall/A)
						if(prob(10)) sleep(1)
						if(A.owner==owner&&usr) if(A.Resistance<(usr.techskill**2)*10000) A.Resistance+=(usr.techskill**2)*10000
					usr.upgrading=0
				else usr<<"There is a time limit before you can use this a."
	bottom
		icon='Space.dmi'
		icon_state="bottom"
		density=1
	top
		icon='Space.dmi'
		icon_state="top"
		density=1
		opacity=1
	wall
		icon='Turf1.dmi'
		icon_state="wall"
		density=1
	wallz
		icon='turfs.dmi'
		icon_state="tile5"
		density=1
		opacity=0
	floorz
		icon='Turfs 15.dmi'
		icon_state="floor6"
	grassz1
		icon='NewTurf.dmi'
		icon_state="grass c"
	snow_grass
		icon='Turf Snow.dmi'
		icon_state=""
	grassz2
		icon='turfs.dmi'
		icon_state="grass"
	grassz3
		icon='Turfs 12.dmi'
		icon_state="grass4"
	grassz4
		icon='Turfs 12.dmi'
		icon_state="grass5"
	bridge
		icon='turfs.dmi'
		icon_state="bridgemid2"
	browndirt
		icon='Turfs 1.dmi'
		icon_state="dirt"
	browncrack
		icon='Turfs 1.dmi'
		icon_state="crack"
		density=1
	browncave
		icon='Turfs 1.dmi'
		icon_state="cave"
	Vegetastairs
		icon='Turfs 1.dmi'
		icon_state="stairs"
	lightgrass
		icon='NewTurf.dmi'
		icon_state="grass d"
	earthgrass
		icon='Turfs 1.dmi'
		icon_state="grass"
	lightrockground
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone"
	earthstairs1
		icon='Turfs 1.dmi'
		icon_state="earthstairs"
	cliff
		icon='Turfs 1.dmi'
		icon_state="cliff"
		density=1
	Godwater
		icon='Turfs 4.dmi'
		icon_state="Godwater"
		density=1
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Ramekstonewall
		icon='turfs.dmi'
		icon_state="wall8"
		density=1
	shinystairs
		icon='Turfs 1.dmi'
		icon_state="stairs2"
	steelwall
		icon='Turfs 3.dmi'
		icon_state="cliff"
		density=1
	darktiles
		icon='turfs.dmi'
		icon_state="tile9"
	icecliff
		icon='Turfs 4.dmi'
		icon_state="ice cliff"
		density=1
	icefloor
		icon='Turfs 4.dmi'
		icon_state="ice cliff"
	icecave
		icon='Turfs 4.dmi'
		icon_state="ice cave"
		opacity=1
	coolflooring
		icon='Turfs 4.dmi'
		icon_state="cooltiles"
	Vegetarockwall
		icon='Turfs 4.dmi'
		icon_state="wall"
		density=1
	Vegetawater
		icon='Misc.dmi'
		icon_state="Water"
		density=1
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Ramekstairs
		icon='Turfs 1.dmi'
		icon_state="stairs1"
	earthrockwall
		icon='Turfs 1.dmi'
		icon_state="wall"
		density=1
	SSFloor
		icon='FloorsLAWL.dmi'
		icon_state="SS Floor"
	tourneytiles
		icon='Turfs 2.dmi'
		icon_state="tourneytiles"
	brickwall
		icon='turfs.dmi'
		icon_state="tile1"
		density=1
	brickwall2
		icon='Turfs 2.dmi'
		icon_state="brick2"
		density=1
	Ramekgrass
		icon='FloorsLAWL.dmi'
		icon_state="Grass Namek"
	Ramekwater
		icon='turfs.dmi'
		icon_state="nwater"
		density=1
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	sky
		icon='Misc.dmi'
		icon_state="Sky"
		density=1
	afterlifesky
		icon='Misc.dmi'
		icon_state="Clouds"
		density=1
	Vegetaparchedground
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone Vegeta"
	Vegetaparcheddirt
		icon='Turfs 2.dmi'
		icon_state="dirt"
	woodfloor
		icon='Turfs 1.dmi'
		icon_state="woodenground"
	snow
		icon='FloorsLAWL.dmi'
		icon_state="Snow"
	sand
		icon='Turfs 1.dmi'
		icon_state="sand"
	tilefloor
		icon='Turfs 1.dmi'
		icon_state="ground"
	dirt
		icon='Turfs 1.dmi'
		icon_state="dirt"
	NormalGrass
		icon='Turfs 2.dmi'
		icon_state="grass"
	Water
		icon='Turfs 1.dmi'
		icon_state="water"
		Water=1
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Floor
		icon='Turfs 12.dmi'
		icon_state="floor2"
	Floor2
		icon='Turfs 12.dmi'
		icon_state="floor4"
	Ice
		icon='Turfs 12.dmi'
		icon_state="ice"
	Tile2
		icon='FloorsLAWL.dmi'
		icon_state="Tile"
	Lava
		icon='turfs.dmi'
		icon_state="lava"
		density=1
	GirlyCarpet
		icon='Turfs 12.dmi'
		icon_state="Girly Carpet"
	WoodFloor2
		icon='Turfs 12.dmi'
		icon_state="Wood_Floor"
	Btile
		icon='turfs.dmi'
		icon_state="roof4"
	StoneFloor
		icon='Turfs 12.dmi'
		icon_state="stonefloor"
	GraniteSlab
		icon='Turfs.dmi'
		icon_state="roof2"
		density=1
		opacity=1
	BlackMarble
		icon='turfs.dmi'
		icon_state="tile10"
	Steps
		icon='Turfs 12.dmi'
		icon_state="Steps"
	AluminumFloor
		icon='Turfs 12.dmi'
		icon_state="Aluminum Floor"
	Desert
		icon='Turfs 12.dmi'
		icon_state="desert"
	Water2
		icon='NewTurf.dmi'
		icon_state="stillwater"
		Water=1
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Stone2
		icon='Turfs 14.dmi'
		icon_state="Stone"
	Dirt
		icon='Turfs 14.dmi'
		icon_state="Dirt"
		layer=OBJ_LAYER-1
	fanceytile
		icon='turfs.dmi'
		icon_state="tile7"
	fanceywall
		icon='turfs.dmi'
		icon_state="wall6"
		density=1
	grass2
		icon='Turfs 17.dmi'
		icon_state="grass"
	wall6
		icon='turfs.dmi'
		icon_state="wall6"
		opacity=0
		density=1
	wooden
		icon='Turfs 18.dmi'
		icon_state="wooden"
	diagwooden
		icon='Turfs 18.dmi'
		icon_state="diagwooden"
	stone
		icon='Turfs 18.dmi'
		icon_state="stone"
		density=1
	jwall
		icon='Turfs 19.dmi'
		icon_state="jwall"
		density=1
	OPACITYBLOCK
		density=1
		opacity=1
	darkdesert
		icon='Turf1.dmi'
		icon_state="dark desert"
		density=0
	o1
		icon='Turf1.dmi'
		icon_state="light desert"
		density=0
	o2
		icon='Turf1.dmi'
		icon_state="very dark desert"
		density=0
	o12
		icon='Turf2.dmi'
		icon_state="146"
	o16
		icon='Turf2.dmi'
		icon_state="150"
		density=1
	o26
		icon='Turf2.dmi'
		icon_state="160"
	o43
		icon='Turfs 12.dmi'
		icon_state="Brick_Floor"
	o44
		icon='Turfs 12.dmi'
		icon_state="Stone Crystal Path"
	o45
		icon='Turfs 12.dmi'
		icon_state="Stones"
	o46
		icon='Turfs 12.dmi'
		icon_state="Black Tile"
	o47
		icon='Turfs 12.dmi'
		icon_state="Dirty Brick"
	o48
		icon='turfs2.dmi'
		icon_state="water"
		density=1
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	o49
		icon='Turfs 14.dmi'
		icon_state="Grass"
	o54
		icon='Turfs 7.dmi'
		icon_state="Sand"
	o55
		icon='Turfs 12.dmi'
		icon_state="floor4"
	o56
		icon='Turfs 8.dmi'
		icon_state="Sand"