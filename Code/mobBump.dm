obj/ShootingStar
	density=0
	layer=MOB_LAYER+1
	icon='Shooting Star.dmi'
	New()
		..()
		spawn ShootingStar()
obj/proc/ShootingStar()
	spawn(300) if(src) del(src)
	var/image/I=image(icon='Shooting Star.dmi',icon_state="tail")
	var/dirr=rand(1,4)
	if(dirr==1)
		x-=10
		y+=rand(-2,2)
		I.pixel_y-=32
		overlays+=I
		walk(src,NORTH,1)
	if(dirr==2)
		x+=10
		y+=rand(-2,2)
		I.pixel_y+=32
		overlays+=I
		walk(src,SOUTH,1)
	if(dirr==3)
		x-=10
		y+=rand(-2,2)
		I.pixel_x-=32
		overlays+=I
		walk(src,EAST,1)
	if(dirr==4)
		x+=10
		y+=rand(-2,2)
		I.pixel_x+=32
		overlays+=I
		walk(src,WEST,1)
mob/var/destroyable
mob/Bump(mob/A)
	if(istype(A,/obj/Planets))
		if(A.icon_state=="Earth")
			usr.loc=locate(rand(1,500),rand(1,500),1)
			usr.Planet="Earth"
		if(A.icon_state=="Namek")
			usr.loc=locate(rand(1,500),rand(1,500),2)
			usr.Planet="Ramek"
		if(A.icon_state=="Vegeta")
			usr.loc=locate(rand(1,500),rand(1,500),3)
			usr.Planet="Vegeta"
		if(A.icon_state=="New Vegeta")
			usr.loc=locate(rand(1,500),rand(1,500),19)
			usr.Planet="Big Gete Star"
		if(A.icon_state=="Arconia")
			usr.loc=locate(rand(1,500),rand(1,500),5)
			usr.Planet="Arconia"
		if(A.icon_state=="Desert Planet")
			usr.loc=locate(rand(1,500),rand(1,500),21)
			usr.Planet="Arlia"
		if(A.icon_state=="Jungle Planet")
			usr.loc=locate(rand(1,500),rand(1,500),17)
		if(A.icon_state=="Changeling Planet")
			usr.loc=locate(rand(1,500),rand(1,500),4)
			usr.Planet="Changeling Planet"
		if(A.icon_state=="Android Ship")
			usr.loc=locate(73,78,15)
		if(A.icon_state=="Space Station")
			usr.loc=locate(146,201,29)
	if(Walkthroughwalls) if(istype(A,/turf)) if(A.destroyable&&A.type!=/turf/Special/Teleporter&&A.type!=/turf/build/SecurityDoor&&A.type!=/turf/build/SecurityWall) new/turf/Ground8(locate(A.x,A.y,A.z))
	if(istype(A,/turf/Water1))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water2))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water3))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water4))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water5))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water6))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water7))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water8))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water9))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water10))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water11))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/Water12))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/turf/WaterReal))
		if(usr.icon_state=="Flight"|!usr.density) return ..()
	if(istype(A,/mob)) if(Apeshit|pet|monster||istype(src,/mob/Meta)||istype(src,/mob/Splitform))
		if(istype(A,/mob/Splitform))
			var/mob/Splitform/S=A
			if(S.function!=3) return
		if(A.monster) return
		if(Apeshitskill<10) spawn MeleeAttack()
		if(sim&&A.HP<=20)
			usr<<"Simulator: Simulation cancelled due to safety protocols."
			del(src)
		if(A.HP<=0&&monster&&!istype(src,/mob/Splitform)&&!istype(src,/mob/Meta)&&!istype(src,/mob/Pet/Saiba))
			move=0
			sleep(50)
			for(var/mob/B in oview(1)) if(B==A)
				view(src)<<"[A] was killed by [src]!"
				spawn A.Death()
			if(!KO) move=1