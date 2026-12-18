turf/var/FlyOverAble
obj/Turfs
	Savable=0
	layer=4
	New()
		..()
		spawn(1) if(src) if(!Builder) for(var/turf/A in view(0,src)) if(A.Builder) del(src)
		spawn(1) if(src) for(var/obj/A in view(0,src)) if(A!=src) if(loc==initial(loc)) del(src)
	Door
		density=1
		icon='Door.dmi'
		icon_state="Closed"
		New()
			..()
			Close()
		proc/Open()
			density=0
			opacity=0
			flick("Opening",src)
			icon_state="Open"
			spawn(50) Close()
		proc/Close()
			density=1
			opacity=1
			flick("Closing",src)
			icon_state="Closed"
	Rock
		icon='Turfs 2.dmi'
		icon_state="rock"
	LargeRock
		density=1
		icon='turfs.dmi'
		icon_state="rockl"
	firewood
		icon='roomobj.dmi'
		icon_state="firewood"
		density=1
	WaterRock
		density=1
		icon='turfs.dmi'
		icon_state="waterrock"
	HellRock
		density=1
		icon='turfs.dmi'
		icon_state="hellrock1"
	HellRock2
		density=1
		icon='turfs.dmi'
		icon_state="hellrock2"
	HellRock3
		density=1
		icon='turfs.dmi'
		icon_state="hellrock3"
	LargeRock2
		density=1
		icon='turfs.dmi'
		icon_state="terrainrock"
	Rock1
		icon='Turf 50.dmi'
		icon_state="1.9"
		density=1
	Rock2
		icon='Turf 50.dmi'
		icon_state="2.0"
		density=1
	Stalagmite
		density=1
		icon='Turf 57.dmi'
		icon_state="44"
	Fence
		density=1
		icon='Turf 55.dmi'
		icon_state="woodenfence"
	Rock3
		icon='Turf 57.dmi'
		icon_state="19"
		density=1
	Rock4
		icon='Turf 57.dmi'
		icon_state="20"
		density=1
	Flowers
		icon='Turf 52.dmi'
		icon_state="flower bed"
	Rock6
		icon='Turf 57.dmi'
		icon_state="64"
		density=1
	Bush1
		icon='Turf 57.dmi'
		icon_state="bush"
		density=1
	Whirlpool icon='Whirlpool.dmi'
	Bush2
		icon='Turf 57.dmi'
		icon_state="bushbig1"
		density=1
	Bush3
		icon='Turf 57.dmi'
		icon_state="bushbig2"
		density=1
	Bush4
		icon='Turf 57.dmi'
		icon_state="bushbig3"
		density=1
	Bush5
		icon='Turf 50.dmi'
		icon_state="2.1"
		density=1
	SnowBush
		icon='Turf 57.dmi'
		icon_state="snowbush"
		density=1
	Plant12
		icon='Plants.dmi'
		icon_state="Plant1"
		density=1
	Table7
		icon='Turf3.dmi'
		icon_state="168"
		density=1
	Table8
		icon='Turf3.dmi'
		icon_state="169"
		density=1
	Plant11
		icon='Plants.dmi'
		icon_state="Plant2"
		density=1
	Plant10
		icon='Plants.dmi'
		icon_state="Plant3"
		density=1
	Plant16
		icon='roomobj.dmi'
		icon_state="flowers"
	Plant15
		icon='roomobj.dmi'
		icon_state="flowers2"
	Plant2
		icon='Turf3.dmi'
		icon_state="Plant"
		density=1
	Plant3
		icon='turfs.dmi'
		icon_state="groundPlant"
	Plant4
		icon='Turf2.dmi'
		icon_state="Plant2"
	Plant5
		icon='Turf2.dmi'
		icon_state="Plant3"
	Plant13
		icon='turfs.dmi'
		icon_state="bush"
	Plant14
		icon='Turfs 1.dmi'
		icon_state="frozentree"
		density=1
	Plant18
		icon='Trees.dmi'
		icon_state="Dead Tree1"
		density=1
	Plant6
		icon='Turfs1.dmi'
		icon_state="1"
		density=1
	Plant20
		icon='Turfs1.dmi'
		icon_state="2"
		density=1
	Plant19
		icon='Turfs1.dmi'
		icon_state="3"
		density=1
	Plant7
		icon='Trees.dmi'
		icon_state="Tree1"
		density=1
	Plant8
		icon='Turfs 1.dmi'
		icon_state="smalltree"
		density=1
	Plant9
		icon='Turfs 2.dmi'
		icon_state="treeb"
		density=1
	bridgeN
		icon='Misc.dmi'
		icon_state="N"
		density=1
	bridgeS
		icon='Misc.dmi'
		icon_state="S"
		density=1
	bridgeE
		icon='Misc.dmi'
		icon_state="E"
		density=1
	Table9
		icon='Turf 52.dmi'
		icon_state="small table"
		density=1
	bridgeW
		icon='Misc.dmi'
		icon_state="W"
		density=1
	Chest
		icon='Turf3.dmi'
		icon_state="161"
	HellPot
		icon='turfs.dmi'
		icon_state="flamepot2"
		density=1
		New()
			..()
			var/image/A=image(icon='turfs.dmi',icon_state="flamepot1",pixel_y=32)
			overlays.Add(A)
	RugLarge
		New()
			..()
			var/image/A=image(icon='Turfs 96.dmi',icon_state="spawnrug1",pixel_x=-16,pixel_y=16,layer=2)
			var/image/B=image(icon='Turfs 96.dmi',icon_state="spawnrug2",pixel_x=16,pixel_y=16,layer=2)
			var/image/C=image(icon='Turfs 96.dmi',icon_state="spawnrug3",pixel_x=-16,pixel_y=-16,layer=2)
			var/image/D=image(icon='Turfs 96.dmi',icon_state="spawnrug4",pixel_x=16,pixel_y=-16,layer=2)
			overlays.Add(A,B,C,D)
	Apples
		icon='Turf3.dmi'
		icon_state="163"
	Book
		icon='Turf3.dmi'
		icon_state="167"
	Light
		icon='Space.dmi'
		icon_state="light"
		density=1
	Glass
		icon='Space.dmi'
		icon_state="glass1"
		density=1
		layer=MOB_LAYER+1
	Table6
		icon='turfs.dmi'
		icon_state="Table"
		density=1
	Table5
		icon='Turfs 2.dmi'
		icon_state="tableL"
		density=1
	Log
		density=1
		New()
			..()
			var/image/A=image(icon='Turf 57.dmi',icon_state="log1",pixel_x=-16)
			var/image/B=image(icon='Turf 57.dmi',icon_state="log2",pixel_x=16)
			overlays.Add(A,B)
	FancyCouch
		New()
			..()
			var/image/A=image(icon='Turf 52.dmi',icon_state="couch left",pixel_x=-16)
			var/image/B=image(icon='Turf 52.dmi',icon_state="couch right",pixel_x=16)
			overlays.Add(A,B)
	Table3
		icon='Turfs 2.dmi'
		icon_state="tableR"
		density=1
	Table4
		icon='Turfs 2.dmi'
		icon_state="tableM"
		density=1
	Jugs
		icon='Turf 52.dmi'
		icon_state="jugs"
		density=1
	Hay
		icon='Turf 52.dmi'
		icon_state="hay"
		density=1
	Clock
		icon='Turf 52.dmi'
		icon_state="clock"
		density=1
	Torch3
		icon='Turf 57.dmi'
		icon_state="83"
		density=1
	Fire
		icon='Turf 57.dmi'
		icon_state="82"
		density=1
	Table9
		icon='Turf 52.dmi'
		icon_state="small table"
		density=1
	Waterpot
		icon='Turf 52.dmi'
		icon_state="water pot"
		density=1
	Log
		density=1
		New()
			..()
			var/image/A=image(icon='Turf 57.dmi',icon_state="log1",pixel_x=-16)
			var/image/B=image(icon='Turf 57.dmi',icon_state="log2",pixel_x=16)
			overlays.Add(A,B)
	FancyCouch
		New()
			..()
			var/image/A=image(icon='Turf 52.dmi',icon_state="couch left",pixel_x=-16)
			var/image/B=image(icon='Turf 52.dmi',icon_state="couch right",pixel_x=16)
			overlays.Add(A,B)
	Stove
		icon='Turf 52.dmi'
		icon_state="stove"
		density=1
	Apples
		icon='Turf3.dmi'
		icon_state="163"
		density=1
	Drawer
		icon='Turf 52.dmi'
		icon_state="drawers"
		density=1
		New()
			..()
			var/image/A=image(icon='Turf 52.dmi',icon_state="drawers top",pixel_y=32)
			overlays.Add(A)
	Bed
		icon='Turf 52.dmi'
		icon_state="bed top"
		New()
			..()
			var/image/A=image(icon='Turf 52.dmi',icon_state="bed",pixel_y=-32)
			overlays.Add(A)
	Torch1
		icon='Turf2.dmi'
		icon_state="168"
		density=1
	Torch2
		icon='Turf2.dmi'
		icon_state="169"
		density=1
	Torch3
		icon='Turf 57.dmi'
		icon_state="83"
		density=1
	Fire
		icon='Turf 57.dmi'
		icon_state="82"
		density=1
	barrel
		icon='Turfs 2.dmi'
		icon_state="barrel"
		density=1
	chair
		icon='turfs.dmi'
		icon_state="Chair"
	box2
		icon='Turfs 5.dmi'
		icon_state="box"
		density=1
obj/Trees
	Savable=0
	layer=4
	New()
		..()
		spawn(1) if(src) if(!Builder) for(var/turf/A in view(0,src)) if(A.Builder) del(src)
		spawn(1) if(src) for(var/obj/A in view(0,src)) if(A!=src) if(loc==initial(loc)) del(src)
	SmallPine
		icon='Turf 58.dmi'
		icon_state="2"
		density=1
		New()
			..()
			var/image/A=image(icon='Turf 58.dmi',icon_state="1",pixel_y=0,pixel_x=-32,layer=50)
			var/image/B=image(icon='Turf 58.dmi',icon_state="0",pixel_y=-32,pixel_x=0,layer=50)
			var/image/C=image(icon='Turf 58.dmi',icon_state="3",pixel_y=32,pixel_x=-32,layer=50)
			var/image/D=image(icon='Turf 58.dmi',icon_state="4",pixel_y=32,pixel_x=0,layer=50)
			overlays.Add(A,B,C,D)
	RedTree
		density=1
		New()
			..()
			var/image/A=image(icon='Turf 55.dmi',icon_state="1",pixel_y=32,pixel_x=-32,layer=50)
			var/image/B=image(icon='Turf 55.dmi',icon_state="2",pixel_y=0,pixel_x=0,layer=50)
			var/image/C=image(icon='Turf 55.dmi',icon_state="3",pixel_y=32,pixel_x=32,layer=50)
			var/image/D=image(icon='Turf 55.dmi',icon_state="4",pixel_y=0,pixel_x=-32,layer=50)
			var/image/E=image(icon='Turf 55.dmi',icon_state="5",pixel_y=32,pixel_x=0,layer=50)
			var/image/F=image(icon='Turf 55.dmi',icon_state="6",pixel_y=0,pixel_x=32,layer=50)
			overlays.Add(A,B,C,D,E,F)
	BigHousePlant
		density=1
		icon='Turf 52.dmi'
		icon_state="Plant bottom"
		New()
			..()
			var/image/A=image(icon='Turf 52.dmi',icon_state="Plant top",pixel_y=32,pixel_x=0,layer=50)
			overlays.Add(A)
	Oak
		density=1
		New()
			..()
			var/image/A=image(icon='turfs.dmi',icon_state="1",pixel_y=0,pixel_x=-16,layer=50)
			var/image/B=image(icon='turfs.dmi',icon_state="2",pixel_y=0,pixel_x=16,layer=50)
			var/image/C=image(icon='turfs.dmi',icon_state="3",pixel_y=32,pixel_x=-16,layer=50)
			var/image/D=image(icon='turfs.dmi',icon_state="4",pixel_y=32,pixel_x=16,layer=50)
			var/image/E=image(icon='turfs.dmi',icon_state="5",pixel_y=64,pixel_x=-16,layer=50)
			var/image/F=image(icon='turfs.dmi',icon_state="6",pixel_y=64,pixel_x=16,layer=50)
			overlays.Add(A,B,C,D,E,F)
	RoundTree
		density=1
		New()
			..()
			var/image/A=image(icon='turfs.dmi',icon_state="01",pixel_y=0,pixel_x=-16,layer=50)
			var/image/B=image(icon='turfs.dmi',icon_state="02",pixel_y=0,pixel_x=16,layer=50)
			var/image/C=image(icon='turfs.dmi',icon_state="03",pixel_y=32,pixel_x=-16,layer=50)
			var/image/D=image(icon='turfs.dmi',icon_state="04",pixel_y=32,pixel_x=16,layer=50)
			overlays.Add(A,B,C,D)
	Tree
		density=1
		icon='turfs.dmi'
		icon_state="bottom"
		New()
			..()
			var/image/B=image(icon='turfs.dmi',icon_state="middle",pixel_y=32,pixel_x=0,layer=50)
			var/image/C=image(icon='turfs.dmi',icon_state="top",pixel_y=64,pixel_x=0,layer=50)
			overlays.Add(B,C)
	Palm
		density=1
		New()
			..()
			var/image/A=image(icon='Trees2.dmi',icon_state="1",pixel_y=0,pixel_x=-16,layer=50)
			var/image/B=image(icon='Trees2.dmi',icon_state="2",pixel_y=0,pixel_x=16,layer=50)
			var/image/C=image(icon='Trees2.dmi',icon_state="3",pixel_y=32,pixel_x=-16,layer=50)
			var/image/D=image(icon='Trees2.dmi',icon_state="4",pixel_y=32,pixel_x=16,layer=50)
			var/image/E=image(icon='Trees2.dmi',icon_state="5",pixel_y=64,pixel_x=-16,layer=50)
			var/image/F=image(icon='Trees2.dmi',icon_state="6",pixel_y=64,pixel_x=16,layer=50)
			var/image/G=image(icon='Trees2.dmi',icon_state="7",pixel_y=96,pixel_x=-16,layer=50)
			var/image/H=image(icon='Trees2.dmi',icon_state="8",pixel_y=96,pixel_x=16,layer=50)
			overlays.Add(A,B,C,D,E,F,G,H)
	LargePine
		density=1
		New()
			..()
			var/image/A=image(icon='Tree Good.dmi',icon_state="1",pixel_y=0,pixel_x=-16,layer=50)
			var/image/B=image(icon='Tree Good.dmi',icon_state="2",pixel_y=0,pixel_x=16,layer=50)
			var/image/C=image(icon='Tree Good.dmi',icon_state="3",pixel_y=32,pixel_x=-16,layer=50)
			var/image/D=image(icon='Tree Good.dmi',icon_state="4",pixel_y=32,pixel_x=16,layer=50)
			var/image/E=image(icon='Tree Good.dmi',icon_state="5",pixel_y=64,pixel_x=-16,layer=50)
			var/image/F=image(icon='Tree Good.dmi',icon_state="6",pixel_y=64,pixel_x=16,layer=50)
			overlays.Add(A,B,C,D,E,F)
	TallBush
		density=1
		icon='Turf3.dmi'
		icon_state="tallPlantbottom"
		density=1
		New()
			..()
			var/image/A=image(icon='Turf3.dmi',icon_state="tallPlanttop",pixel_y=32,layer=50)
			overlays.Add(A)
	RamekTree
		density=1
		icon='turfs.dmi'
		icon_state="nt1"
		New()
			..()
			var/image/A=image(icon='turfs.dmi',icon_state="nt2",pixel_y=32,layer=50)
			overlays.Add(A)
obj/Edges
	Savable=0
	New()
		..()
		spawn(1) if(src) if(!Builder) for(var/turf/A in view(0,src)) if(A.Builder) del(src)
		spawn(1) if(src) for(var/obj/A in view(0,src)) if(A!=src) if(loc==initial(loc)) del(src)
	RockEdgeN
		icon='Edges1.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	RockEdgeW
		icon='Edges1.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	RockEdgeE
		icon='Edges1.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
	//---
	RockEdge2N
		icon='Edges2.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				//You can only enter edges if approached from the correct angle.
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	RockEdge2W
		icon='Edges2.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	RockEdge2E
		icon='Edges2.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
	//---
	Edge3N
		icon='Edges3.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				//You can only enter edges if approached from the correct angle.
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	Edge3W
		icon='Edges3.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	Edge3E
		icon='Edges3.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
	//---
	Edge4N
		icon='Edges4.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				//You can only enter edges if approached from the correct angle.
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	Edge4W
		icon='Edges4.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	Edge4E
		icon='Edges4.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
	//---
	Edge5N
		icon='Edges5.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				//You can only enter edges if approached from the correct angle.
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	Edge5W
		icon='Edges5.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	Edge5E
		icon='Edges5.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
	//---
	Edge6N
		icon='Edges6.dmi'
		icon_state="N"
		dir=NORTH
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=SOUTH&&A.dir!=SOUTHWEST&&A.dir!=SOUTHEAST) return ..()
				//You can only enter edges if approached from the correct angle.
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=NORTH|A.icon_state=="Flight") return ..()
			else return ..()
	Edge6W
		icon='Edges6.dmi'
		icon_state="W"
		dir=WEST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=EAST&&A.dir!=SOUTHEAST&&A.dir!=NORTHEAST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=WEST|A.icon_state=="Flight") return ..()
			else return ..()
	Edge6E
		icon='Edges6.dmi'
		icon_state="E"
		dir=EAST
		Enter(mob/A)
			if(ismob(A)) if(A.client)
				if(A.icon_state=="Flight") return ..()
				else if(A.dir!=WEST&&A.dir!=SOUTHWEST&&A.dir!=NORTHWEST) return ..()
				else return
			else return ..()
		Exit(mob/A)
			if(ismob(A)) if(A.client) if(A.dir!=EAST|A.icon_state=="Flight") return ..()
			else return ..()
turf/var/Water
obj/var
	Admin=1
mob/var
	Space_Breath=0
turf/Other
	Lava
		icon='turfs.dmi'
		icon_state="lava"
		Enter(mob/M)
			return ..()
			if(ismob(M)&&prob(5))
				M<<"You fell in the lava and died -_-"
				spawn M.Death()
	Blank
		opacity=1
		Enter(mob/M)
			if(M.Admin)
				return 1
			else return
	MountainCave
		density=1
		icon='Turf1.dmi'
		icon_state="mtn cave"

	Stars
		icon='Misc.dmi'
		icon_state="Stars"
		destroyable=0
	Orb
		icon='Turf1.dmi'
		icon_state="spirit"
		density=0
	Sky1
		icon='Misc.dmi'
		icon_state="Sky"
		Water=1
		Enter(mob/M)
			if(ismob(M)) if(M.icon_state=="Flight"|!M.density) return ..()
			else return ..()
	Sky2
		icon='Misc.dmi'
		icon_state="Clouds"
		Water=1
		Enter(mob/M)
			if(ismob(M)) if(M.icon_state=="Flight"|!M.density) return ..()
			else return ..()
	Ladder
		icon='Turf1.dmi'
		icon_state="ladder"
		density=0
var/HBTC_Open
proc/HBTC()
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will remain open for one hour, \
	if you do not exit before then you will be trapped until someone enters the time chamber a, \
	and you will continue aging at ten times the normal rate until you exit"
	sleep(6000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 50 more minutes"
	sleep(6000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 40 more minutes"
	sleep(6000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 30 more minutes"
	sleep(6000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 20 more minutes"
	sleep(6000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 10 more minutes"
	sleep(3000)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will be unlocked for 5 more minutes"
	sleep(2400)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber will remain unlocked for ONE more minute"
	sleep(600)
	for(var/mob/A in Players) if(A.z==13) A<<"The time chamber exit disappears. You are now trapped"
	HBTC_Open=0
turf
	Bridge1V
		icon='Turf 50.dmi'
		icon_state="1.8"
	Bridge1H
		icon='Turf 50.dmi'
		icon_state="3.3"
	Bridge2V
		icon='Turf 57.dmi'
		icon_state="26"
	Bridge2H
		icon='Turf 57.dmi'
		icon_state="123"
	Bridge1V
		icon='Turf 50.dmi'
		icon_state="1.8"
	Bridge1H
		icon='Turf 50.dmi'
		icon_state="3.3"
	Bridge2V
		icon='Turf 57.dmi'
		icon_state="26"
	Bridge2H
		icon='Turf 57.dmi'
		icon_state="123"
	GroundDirt
		icon='Turfs 14.dmi'
		icon_state="Dirt"
	GroundIce
		icon='Turf 57.dmi'
		icon_state="8"
	GroundIce2
		icon='Turf 55.dmi'
		icon_state="ice"
	GroundDirtSand
		icon='Turfs 96.dmi'
		icon_state="dirt"
	GroundSnow icon='Turf Snow.dmi'
	Ground4
		icon='Turfs 12.dmi'
		icon_state="desert"
	Ground10
		icon='Turf1.dmi'
		icon_state="light desert"
	Ground17
		icon='Turfs1.dmi'
		icon_state="dirt2"
	Ground18
		icon='turfs.dmi'
		icon_state="hellfloor"
	Ground19
		icon='Turfs 96.dmi'
		icon_state="darktile"
	GroundIce3
		icon='Turfs 12.dmi'
		icon_state="ice"
	GroundHell
		icon='Turf 57.dmi'
		icon_state="hellturf1"
	Ground16
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone"
	Ground12
		icon='Turfs 1.dmi'
		icon_state="dirt"
	Ground13
		icon='Turfs 1.dmi'
		icon_state="rock"
		density=1
	GroundPebbles
		icon='Turfs 7.dmi'
		icon_state="Sand"
	Ground11
		icon='Turfs 1.dmi'
		icon_state="crack"
		density=1
	GroundSandDark
		icon='Turf1.dmi'
		icon_state="dark desert"
		density=0
	Ground3
		icon='Turf1.dmi'
		icon_state="very dark desert"
		density=0
	Grass9
		icon='Turfs 96.dmi'
		icon_state="grass d"
	Grass13
		icon='Turf 57.dmi'
		icon_state="grass"
	Grass7
		icon='Turfs 1.dmi'
		icon_state="grass"
	Grass5
		icon='Turfs 14.dmi'
		icon_state="Grass"
	Grass11
		icon='Turfs 1.dmi'
		icon_state="Grass 50"
	Grass12
		icon='Turfs1.dmi'
		icon_state="grassremade"
	Grass1
		icon='Turfs 12.dmi'
		icon_state="grass2"
	Grass8
		icon='Turfs 96.dmi'
		icon_state="grass a"
	GrassRamek
		icon='turfs.dmi'
		icon_state="ngrass"
	Grass2
		icon='Turfs 5.dmi'
		icon_state="grass"
	Grass3
		icon='Turfs 96.dmi'
		icon_state="grass b"
	Grass4
		icon='Turfs 96.dmi'
		icon_state="grass c"
	Grass10
		icon='turfs.dmi'
		icon_state="ngrass"
	Ground14
		icon='Turfs 2.dmi'
		icon_state="desert"
	Grass14
		icon='Turfs 96.dmi'
		icon_state="grass a"
	Grass10
		icon='Turfs 1.dmi'
		icon_state="Grass!"
	Wall12
		icon='Turfs 3.dmi'
		icon_state="cliff"
		density=1
	Wall10
		icon='Turfs 4.dmi'
		icon_state="ice cliff"
		density=1
	Wall3
		icon='Turfs 4.dmi'
		icon_state="wall"
		density=1
	Wall17
		icon='Turf 57.dmi'
		icon_state="1"
		density=1
	Wall7
		icon='Turfs 1.dmi'
		icon_state="cliff"
		density=1
	Wall2
		icon='Turfs 1.dmi'
		icon_state="wall6"
		opacity=0
		density=1
	WallSand
		icon='Turf 50.dmi'
		icon_state="3.2"
		density=1
	WallStone
		icon='Turf 57.dmi'
		icon_state="stonewall2"
		density=1
	WallStone2
		icon='Turf 57.dmi'
		icon_state="stonewall4"
		density=1
	WallStone3
		icon='Turfs 96.dmi'
		icon_state="wall3"
		density=1
	WallTech
		icon='Space.dmi'
		icon_state="bottom"
		density=1
	Wall18
		icon='Turf 57.dmi'
		icon_state="2"
		density=1
	Wall19
		icon='Turf 57.dmi'
		icon_state="3"
		density=1
	Wall20
		icon='Turf 57.dmi'
		icon_state="6"
		density=1
	Wall13
		icon='turfs.dmi'
		icon_state="wall8"
		density=1
	Wall16
		icon='Turf 50.dmi'
		icon_state="2.6"
		density=1
	Wall11
		icon='Turfs 18.dmi'
		icon_state="stone"
		density=1
	Wall5
		icon='turfs.dmi'
		icon_state="tile1"
		density=1
	Wall6
		icon='Turfs 2.dmi'
		icon_state="brick2"
		density=1
	Wall15
		icon='Turf1.dmi'
		icon_state="1"
		density=1
	Wall1
		icon='turfs.dmi'
		icon_state="tile5"
		density=1
		opacity=0
	RoofTech
		icon='Space.dmi'
		icon_state="top"
		density=1
		opacity=1
		Enter(atom/A)
			if(ismob(A))
				if(FlyOverAble) return ..()
				else return
			else return ..()
	Roof1
		icon='Turfs 96.dmi'
		icon_state="roof3"
		density=1
		opacity=1
		Enter(atom/A)
			if(ismob(A))
				if(FlyOverAble) return ..()
				else return
			else return ..()
	Roof2
		icon='Turfs.dmi'
		icon_state="roof2"
		density=1
		opacity=1
		Enter(atom/A)
			if(ismob(A))
				if(FlyOverAble) return ..()
				else return
			else return ..()
	Roof3
		icon='Turfs 96.dmi'
		icon_state="roof4"
		density=1
		opacity=1
		Enter(atom/A)
			if(ismob(A))
				if(FlyOverAble) return ..()
				else return
			else return ..()
	RoofWhite
		icon='turfs.dmi'
		icon_state="block_wall1"
		density=1
		opacity=1
		Enter(atom/A)
			if(ismob(A))
				if(FlyOverAble) return ..()
				else return
			else return ..()
	TileWood
		icon='Turfs 96.dmi'
		icon_state="woodfloor"
	TileBlue
		icon='turfs.dmi'
		icon_state="tile11"
	Tile26
		icon='turfs.dmi'
		icon_state="tile9"
	Tile25
		icon='Turfs 4.dmi'
		icon_state="cooltiles"
	Tile21
		icon='Turfs 12.dmi'
		icon_state="Girly Carpet"
	Tile23
		icon='Turfs 12.dmi'
		icon_state="Wood_Floor"
	Tile17
		icon='turfs.dmi'
		icon_state="roof4"
	Tile15
		icon='Turfs 12.dmi'
		icon_state="stonefloor"
	Tile6
		icon='Turfs 12.dmi'
		icon_state="floor4"
	Tile14
		icon='turfs.dmi'
		icon_state="tile10"
	Tile22
		icon='FloorsLAWL.dmi'
		icon_state="SS Floor"
	TileStone
		icon='Turf 57.dmi'
		icon_state="55"
	Tile13
		icon='Turfs 1.dmi'
		icon_state="ground"
	TileWood
		icon='Turf 57.dmi'
		icon_state="woodfloor"
	Tile19
		icon='Turfs 12.dmi'
		icon_state="floor2"
	Tile20
		icon='turfs.dmi'
		icon_state="tile4"
	Tile2
		icon='FloorsLAWL.dmi'
		icon_state="Tile"
	Tile12
		icon='Turfs 15.dmi'
		icon_state="floor7"
	TileBlue2
		icon='turfs.dmi'
		icon_state="tile12"
	Tile13
		icon='Turfs 15.dmi'
		icon_state="floor6"
	Tile24
		icon='turfs.dmi'
		icon_state="bridgemid2"
	Tile10
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone Vegeta"
	Tile11
		icon='Turfs 2.dmi'
		icon_state="dirt"
	Tile18
		icon='Turfs 12.dmi'
		icon_state="Aluminum Floor"
	Tile8
		icon='Turfs 1.dmi'
		icon_state="woodenground"
	Tile16
		icon='Turfs 14.dmi'
		icon_state="Stone"
	Tile27
		icon='turfs.dmi'
		icon_state="tile7"
	Tile28
		icon='turfs.dmi'
		icon_state="floor"
	TileGold
		icon='Turf 55.dmi'
		icon_state="goldfloor"
	Tile9
		icon='Turfs 18.dmi'
		icon_state="wooden"
	Tile8
		icon='Turfs 18.dmi'
		icon_state="diagwooden"
	Tile1
		icon='Turfs 12.dmi'
		icon_state="Brick_Floor"
	TileWhite icon='White.dmi'
	Tile2
		icon='Turfs 12.dmi'
		icon_state="Stone Crystal Path"
	Tile3
		icon='Turfs 12.dmi'
		icon_state="Stones"
	Tile4
		icon='Turfs 12.dmi'
		icon_state="Black Tile"
	Tile5
		icon='Turfs 12.dmi'
		icon_state="Dirty Brick"
	Stairs1
		icon='Turfs 96.dmi'
		icon_state="steps"
	StairsHell
		icon='Turf 57.dmi'
		icon_state="hellstairs"
	Stairs4
		icon='Turfs 1.dmi'
		icon_state="stairs1"
	Stairs5
		icon='Turfs 1.dmi'
		icon_state="earthstairs"
	Stairs3
		icon='Turfs 1.dmi'
		icon_state="stairs2"
	Stairs2
		icon='Turfs 12.dmi'
		icon_state="Steps"
	Water6
		icon='Turfs 1.dmi'
		icon_state="water"
		Water=1
	WaterReal
		icon='Turfs 96.dmi'
		icon_state="water1"
		Water=1
	Water5
		icon='Turfs 4.dmi'
		icon_state="kaiowater"
		Water=1
	WaterFall
		icon='Turfs 1.dmi'
		icon_state="lightwaterfall"
		density=1
		layer=MOB_LAYER+1
		Enter(mob/M)
			if(ismob(M))
				if(M.icon_state=="Flight") return ..()
				else return
			else return ..()
	Water3
		icon='Misc.dmi'
		icon_state="Water"
		Water=1
	Wall8
		icon='Turfs 15.dmi'
		icon_state="wall2"
		density=1
		Enter(mob/M)
			if(ismob(M))
				if(M.icon_state=="Flight") return ..()
				else return
			else return ..()
	Water8
		icon='turfs.dmi'
		icon_state="nwater"
		Water=1

	Water1
		icon='Turfs 12.dmi'
		icon_state="water3"
		Water=1
	Water11
		icon='Turfs 12.dmi'
		icon_state="water1"
		Water=1
	Water7
		icon='turfs.dmi'
		icon_state="lava"
		density=0
	Water2
		icon='Turfs 96.dmi'
		icon_state="stillwater"
		Water=1
	Water12
		icon='Turfs 12.dmi'
		icon_state="water4"
		Water=1
	Water9
		icon='Turfs 12.dmi'
		icon_state="water1"
		Water=1
	Water10
		icon='Turf 50.dmi'
		icon_state="9.1"
		Water=1
	CaveEntrance
		icon='Turf 57.dmi'
		icon_state="13"
	Underground_E_entrance
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(156,299,23)
	Underground_E_Exit
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(296,299,1)
	Underground_V_Entrance
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(157,299,22)
	Underground_V_Exit
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(142,285,3)
	CaveEntrance1
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(169,25,10)//From AL to Heaven
	HBTC_2
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(1,150,15)
	HBTC_3
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(1,150,16)
	HBTC_4
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(1,150,17)
	HBTC_5
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(1,150,18)
	HBTC_6
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(299,150,17)
	HBTC_7
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(299,150,16)
	HBTC_8
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(299,150,15)
	HBTC_9
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="61"
		Enter(mob/M)
			if(istype(M))
				M.loc=locate(299,150,13)
	CaveEntrance2
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(ismob(M))
				M.loc=locate(64,297,9)//From AL to Hell
	CaveEntrance3
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(ismob(M))
				M.loc=locate(221,235,6)//From Hell to AL
	CaveEntrance4
		name = "CaveEntrance"
		icon='Turf 57.dmi'
		icon_state="13"
		Enter(mob/M)
			if(ismob(M))
				M.loc=locate(146,222,6)//From Heaven to AL
atom/var
	Builder
	Savable
obj/Surf
	layer=2
	Savable=0
	New()
		..()
		spawn(1) if(src) for(var/obj/A in view(0,src)) if(A!=src) if(loc==initial(loc)) del(src)
	Water10Surf
		icon='Surf1.dmi'
	Water10Surf2
		icon='Surf1.dmi'
		icon_state="N"
	Water9Surf
		icon='Surf6.dmi'
	Water9Surf2
		icon='Surf6.dmi'
		icon_state="N"
	Water2Surf
		icon='Surf2.dmi'
	Water2Surf2
		icon='Surf2.dmi'
		icon_state="N"
	Water8Surf
		icon='Surf4.dmi'
	Water8Surf2
		icon='Surf4.dmi'
		icon_state="N"
	Water3Surf
		icon='Surf3.dmi'
	Water3Surf2
		icon='Surf3.dmi'
		icon_state="N"
	Water5Surf
		icon='Surf5.dmi'
	Water5Surf2
		icon='Surf5.dmi'
		icon_state="S"
obj/Lightning
	icon='Lightning.dmi'
	New()
		..()
		spawn(600) if(src) del(src)
obj/Explosion
	icon='Explosion.dmi'
	New()
		..()
		for(var/obj/Explosion/A in view(0,src)) if(A!=src) del(A)
		pixel_x=rand(-8,8)
		pixel_y=rand(-8,8)
		spawn(rand(4,6)) if(src) del(src)
obj/Tornado
	icon='Tornado.dmi'
	New()
		..()
		spawn(600) if(src) del(src)