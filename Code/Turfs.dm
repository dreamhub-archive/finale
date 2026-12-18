turf/New()
	..()
	name="o_o"
turf/Del()
	if(istype(src,/turf)) return
	..()
turf/Other
	Curses
		icon='Icons.dmi'
		icon_state="CURSES!"
		density=1
	Blank
	Stars
		icon='Misc.dmi'
		icon_state="Stars"
	earthrock
		icon='Turfs 2.dmi'
		icon_state="rock"
	firewood
		icon='roomobj.dmi'
		icon_state="firewood"
		density=1
	Orb
		icon='Turf1.dmi'
		icon_state="spirit"
		density=0
	Sky1
		icon='Misc.dmi'
		icon_state="Sky"
		density=1
	toeg
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(usr.flight)
					usr.loc=locate(142,2,12)
					return 1
				else return 1
	fromeg
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(usr.flight)
					usr.loc=locate(264,294,1)
					return 1
				else return 1
	tospace
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(2,usr.y,26)
				return 1
			else return 1

	fromspace
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(999,usr.y,25)
				return 1
			else return 1
	tospace2
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(usr.x,999,27)
				return 1
			else return 1

	fromspace2
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(usr.x,2,25)
				return 1
			else return 1
	tospace3
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(999,usr.y,28)
				return 1
			else return 1

	fromspace3
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(2,usr.y,25)
				return 1
			else return 1
	tospace4
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(usr.x,2,29)
				return 1
			else return 1

	fromspace4
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				usr.loc=locate(usr.x,999,25)
				return 1
			else return 1



	Sky2
		icon='Misc.dmi'
		icon_state="Clouds"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(!usr.flight)
					usr.loc=locate(63,260,9)
					return 1
				else return 1
	tohbtc
		icon='Door.dmi'
		icon_state="Closed"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(!usr.flight&&usr.permission==1)
					usr.loc=locate(146,160,13)
					return 1
				else return
	fromhbtc
		icon='Door.dmi'
		icon_state="Closed"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(!usr.flight)
					usr.loc=locate(154,151,12)
					return 1
				else return 1
turf/ManMade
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
	bridgeW
		icon='Misc.dmi'
		icon_state="W"
		density=1
	Ladder
		icon='Turf1.dmi'
		icon_state="ladder"
		density=0
	Chest
		icon='Turf3.dmi'
		icon_state="161"
	Apples
		icon='Turf3.dmi'
		icon_state="163"
	Book
		icon='Turf3.dmi'
		icon_state="167"
	Bed
		icon='Turfs 2.dmi'
		icon_state="bedN"
		density=1
		New()
			..()
			var/image/A=image(icon='Turfs 2.dmi',icon_state="bedS",pixel_y=-32)
			overlays.Add(A)
	Torch1
		icon='Turf2.dmi'
		icon_state="168"
		density=1
	Torch2
		icon='Turf2.dmi'
		icon_state="169"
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
turf/Plant6
	density=1
	icon='Tree Snow.png'
obj/Lightning
	icon='Lightning.dmi'
obj/Explosion
	icon='Explosion.dmi'
obj/Tornado
	icon='Tornado.dmi'
turf/SpaceStation
	icon='Space.dmi'
	bottom
		icon_state="bottom"
		density=1
	top
		icon_state="top"
		density=1
	light
		icon_state="light"
		density=1
	glass1
		icon_state="glass1"
		density=1
		layer=MOB_LAYER+1
	glasssw
		icon_state="glass sw"
		density=0
		layer=MOB_LAYER+1
	glassne
		icon_state="glass ne"
		density=0
		layer=MOB_LAYER+1
	glassS
		icon_state="glass s"
		density=1
		layer=MOB_LAYER+1
	bar
		icon_state="bar"
		density=1
	bar2
		icon_state="bar2"
		density=1
	bar3
		icon_state="bar3"
		density=1
	glassnw
		icon_state="glass nw"
		density=0
		layer=MOB_LAYER+1
	glassn
		icon_state="glass n"
		density=1
		layer=MOB_LAYER+1
	glassse
		icon_state="glass se"
		layer=MOB_LAYER+1
		density=0
mob/var/drinking=0
turf/var/destroyable=1
turf/Special
	Teleporter
		destroyable=0
		density=1
		var/gotox
		var/gotoy
		var/gotoz
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.grabbee) for(var/mob/A in view(1,M)) if(A.name==M.grabbee) A.loc=locate(gotox,gotoy,gotoz)
				usr.loc=locate(gotox,gotoy,gotoz)
			else if(M) M.loc=locate(gotox,gotoy,gotoz)
turf/HBTC
	Teleporter
		var/gotoz
		var/gotox
		destroyable=0
		density=1
		Enter(mob/M)
			if(M.z==13&&M.x>=299)
				gotoz=15
				gotox=2
			if(M.z==15&&M.x>=299)
				gotoz=16
				gotox=2
			if(M.z==16&&M.x>=299)
				gotoz=17
				gotox=2
			if(M.z==17&&M.x>=299)
				gotoz=18
				gotox=2
			if(M.z==18&&M.x<=2)
				gotoz=17
				gotox=299
			if(M.z==17&&M.x<=2)
				gotoz=16
				gotox=299
			if(M.z==16&&M.x<=2)
				gotoz=15
				gotox=299
			if(M.z==15&&M.x<=2)
				gotoz=13
				gotox=299
			if(istype(M,/mob))
				if(M.grabbee) for(var/mob/A in view(1,M))
					if(A.name==M.grabbee)
						A.loc=locate(gotox,A.y,gotoz)
				usr.loc=locate(gotox,usr.y,gotoz)
			else if(M) M.loc=locate(gotox,M.y,gotoz)
mob/var/spacewalker
turf
	Wall15
		icon='Turf1.dmi'
		icon_state="1"
		density=1
	Table6
		icon='turfs.dmi'
		icon_state="Table"
		density=1
		layer=TURF_LAYER+1
	Plant12
		icon='Plants.dmi'
		icon_state="Plant1"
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
turf
	Wall1
		icon='turfs.dmi'
		icon_state="tile5"
		density=1
		opacity=0
	Tile13
		icon='Turfs 15.dmi'
		icon_state="floor6"
	Grass1
		icon='Turfs 12.dmi'
		icon_state="grass2"
	Grass2
		icon='Turfs 5.dmi'
		icon_state="grass"
	Grass3
		icon='NewTurf.dmi'
		icon_state="grass b"
	Grass4
		icon='NewTurf.dmi'
		icon_state="grass c"
	Tile24
		icon='turfs.dmi'
		icon_state="bridgemid2"
	Ground12
		icon='Turfs 1.dmi'
		icon_state="dirt"
	Ground13
		icon='Turfs 1.dmi'
		icon_state="rock"
		density=1
	Ground11
		icon='Turfs 1.dmi'
		icon_state="crack"
		density=1
	Table5
		icon='Turfs 2.dmi'
		icon_state="tableL"
		density=1
	Table3
		icon='Turfs 2.dmi'
		icon_state="tableR"
		density=1
	Table4
		icon='Turfs 2.dmi'
		icon_state="tableM"
		density=1
	Stairs1
		icon='NewTurf.dmi'
		icon_state="steps"
	Grass9
		icon='NewTurf.dmi'
		icon_state="grass d"
	Grass7
		icon='Turfs 1.dmi'
		icon_state="grass"
	Grass12
		icon='Turfs1.dmi'
		icon_state="grassremade"
	Plant17
		icon='Turfs 1.dmi'
		icon_state="bushes"
		density=1
	Water6
		destroyable=0
		icon='Turfs 1.dmi'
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
	Ground16
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone"
	Stairs5
		icon='Turfs 1.dmi'
		icon_state="earthstairs"
	Wall7
		icon='Turfs 1.dmi'
		icon_state="cliff"
		density=1
	Water5
		destroyable=0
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
	Wall13
		icon='turfs.dmi'
		icon_state="wall8"
		density=1
	Stairs3
		icon='Turfs 1.dmi'
		icon_state="stairs2"
		destroyable=0
	Water4
		icon='Turfs 1.dmi'
		icon_state="lightwaterfall"
		density=1
		layer=MOB_LAYER+1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Wall12
		icon='Turfs 3.dmi'
		icon_state="cliff"
		density=1
	Plant13
		icon='turfs.dmi'
		icon_state="bush"
	Tile26
		icon='turfs.dmi'
		icon_state="tile9"
	Wall10
		icon='Turfs 4.dmi'
		icon_state="ice cliff"
		density=1
	Plant14
		icon='Turfs 1.dmi'
		icon_state="frozentree"
		density=1
	Tile25
		icon='Turfs 4.dmi'
		icon_state="cooltiles"
	Wall3
		destroyable=0
		icon='Turfs 4.dmi'
		icon_state="wall"
		density=1
	Water3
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
	Stairs4
		icon='Turfs 1.dmi'
		icon_state="stairs1"
	Wall8
		icon='Turfs 15.dmi'
		icon_state="wall2"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight) return 1
				else return
			else return 1
	Tile22
		icon='FloorsLAWL.dmi'
		icon_state="SS Floor"
	Tile12
		icon='Turfs 15.dmi'
		icon_state="floor7"
	Ground14
		icon='Turfs 2.dmi'
		icon_state="desert"
	Wall5
		icon='turfs.dmi'
		icon_state="tile1"
		density=1
	Wall6
		icon='Turfs 2.dmi'
		icon_state="brick2"
		density=1
	Grass10
		destroyable=0
		icon='turfs.dmi'
		icon_state="ngrass"
	Water8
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

	Tile10
		icon='FloorsLAWL.dmi'
		icon_state="Flagstone Vegeta"
	Tile11
		icon='Turfs 2.dmi'
		icon_state="dirt"
	Tile8
		icon='Turfs 1.dmi'
		icon_state="woodenground"
	Ground7
		icon='Turf Snow.dmi'
	Ground10
		icon='Turf1.dmi'
		icon_state="light desert"
	Tile13
		icon='Turfs 1.dmi'
		icon_state="ground"
	Ground15
		icon='Turfs 1.dmi'
		icon_state="dirt"
	Ground17
		icon='Turfs1.dmi'
		icon_state="dirt"
	Ground18
		icon='turfs.dmi'
		icon_state="hellfloor"
	Plant8
		icon='Turfs 1.dmi'
		icon_state="smalltree"
		density=1
	Plant9
		icon='Turfs 2.dmi'
		icon_state="treeb"
		density=1
	Ground6
		icon='Turfs 2.dmi'
		icon_state="grass"
	Ground19
		icon='NewTurf.dmi'
		icon_state="darktile"
	Water1
		Water=1
		destroyable=0
		icon='Turfs 12.dmi'
		icon_state="water3"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	proc/KiWater() for(var/obj/attack/blast/M in view(1,src))
		var/image/I=image(icon='KiWater.dmi',dir=M.dir)
		overlays.Add(I)
		spawn(5) overlays.Remove(I)
		break
	Water11
		Water=1
		destroyable=0
		icon='Turfs 12.dmi'
		icon_state="water1"
		density=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Tile19
		icon='Turfs 12.dmi'
		icon_state="floor2"
	Tile20
		icon='turfs.dmi'
		icon_state="tile4"
	Ground9
		icon='Turfs 12.dmi'
		icon_state="ice"
	Tile2
		icon='FloorsLAWL.dmi'
		icon_state="Tile"
	Water7
		icon='turfs.dmi'
		icon_state="lava"
		density=0
		Enter(mob/M)
			if(istype(M,/mob))
				if(usr.Race!="Changeling")
					if(!usr.flight)
						M.HP-=(500/usr.End)
						if(M.HP<=0)
							view(M)<<"[M] walks into the lava and dies!"
							M.Death()
					else return 1
				else return 1
			else return 1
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
	Wall4
		icon='Turfs.dmi'
		icon_state="roof2"
		density=1
	Tile14
		icon='turfs.dmi'
		icon_state="tile10"
	Stairs2
		icon='Turfs 12.dmi'
		icon_state="Steps"
	Tile18
		icon='Turfs 12.dmi'
		icon_state="Aluminum Floor"
	Ground4
		icon='Turfs 12.dmi'
		icon_state="desert"
	Water2
		Water=1
		destroyable=0
		icon='NewTurf.dmi'
		icon_state="stillwater"
		density=1
		Enter(mob/M)
			if(istype(M,/mob)) if(M.flight|!M.density|M.swim) return 1
			else return 1
	Tile16
		icon='Turfs 14.dmi'
		icon_state="Stone"
	Ground8
		icon='Turfs 14.dmi'
		icon_state="Dirt"
	Tile27
		icon='turfs.dmi'
		icon_state="tile7"
	Tile28
		icon='turfs.dmi'
		icon_state="floor"
	Wall9
		icon='turfs.dmi'
		icon_state="wall6"
		density=1
	Grass8
		icon='NewTurf.dmi'
		icon_state="grass a"
	Wall2
		icon='Turfs 1.dmi'
		icon_state="wall6"
		opacity=0
		density=1
	Tile9
		icon='Turfs 18.dmi'
		icon_state="wooden"
	Tile8
		icon='Turfs 18.dmi'
		icon_state="diagwooden"
	Wall11
		icon='Turfs 18.dmi'
		icon_state="stone"
		density=1
	Wall14
		icon='Turfs 19.dmi'
		icon_state="jwall"
		density=1
	Plant18
		icon='Trees.dmi'
		icon_state="Dead Tree1"
		density=1
	Plant21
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
	Ground5
		icon='Turf1.dmi'
		icon_state="dark desert"
		density=0
	Ground6
		icon='Turf1.dmi'
		icon_state="light desert"
		density=0
	Ground3
		icon='Turf1.dmi'
		icon_state="very dark desert"
		density=0
	Table7
		icon='Turf3.dmi'
		icon_state="168"
		density=1
	Table8
		icon='Turf3.dmi'
		icon_state="169"
		density=1
	Tile1
		icon='Turfs 12.dmi'
		icon_state="Brick_Floor"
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
	Water12
		icon='Turfs 12.dmi'
		icon_state="water4"
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Water9
		icon='Turfs 12.dmi'
		icon_state="water1"
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Water10
		icon='Turfs 1.dmi'
		icon_state="Water 50"
		Water=1
		Enter(mob/M)
			if(istype(M,/mob))
				if(M.flight|!M.density|M.swim) return 1
				else return
			else
				KiWater()
				return 1
	Grass5
		icon='Turfs 14.dmi'
		icon_state="Grass"
	Grass10
		icon='Turfs 1.dmi'
		icon_state="Grass 1"
	Grass11
		icon='Turfs 1.dmi'
		icon_state="Grass 50"
	Ground1
		icon='Turfs 7.dmi'
		icon_state="Sand"
	Tile6
		icon='Turfs 12.dmi'
		icon_state="floor4"