mob/var
	haszanzo=0
	zanzoskill=1
	zanzomod=1
turf/Click(turf/T)
	if(!usr.observingnow&&!usr.ReibiAbsorber)
		if(T) if(T.icon)
			if(!usr.Explosionon)
				for(var/turf/A in view(0,usr)) if(A==src) return
				if(!istype(T,/turf/build/SecurityWall)&&!istype(T,/turf/build/SecurityDoor)&&!T.density)
					if(usr.move&&!usr.Apeshit&&!usr.KB&&!usr.blasting&&usr.haszanzo&&!usr.KO&&!usr.med&&!usr.train&&usr.Ki>=(5/usr.zanzoskill))
						flick('Zanzoken.dmi',usr)
						var/formerdir=usr.dir
						usr.Move(src)
						usr.dir=formerdir
						usr.Ki-=(5/usr.zanzoskill)
						usr.zanzoskill+=(0.1*usr.zanzomod)
						if(usr.Ki<0) usr.Ki=0
					else if(usr.blasting&&usr.ITskill>=10&&!usr.KO&&!usr.med&&!usr.train&&usr.Ki>=usr.MaxKi*0.2)
						flick('Zanzoken.dmi',usr)
						usr.invisibility+=1
						sleep(10)
						usr.Ki-=usr.MaxKi*0.2
						var/formerdir=usr.dir
						usr.Move(src)
						usr.dir=formerdir
						usr.dir=turn(usr.dir,180)
						usr.invisibility-=1
						flick('Zanzoken.dmi',usr)
			else if(usr.Ki>=5)
				if(T.type!=/turf/build/SecurityDoor&&T.type!=/turf/build/SecurityWall&&T.type!=/turf/Special/Teleporter&&T.type!=/turf/Other/Stars&&T.type!=/turf/Other/fromhbtc&&T.type!=/turf/Other/tohbtc)
					if(!usr.usingExplosion)
						usr.Ki-=5
						usr.usingExplosion=1
						T.overlays+='Explosion.dmi'
						spawn(5) T.overlays-='Explosion.dmi'
						for(var/obj/buildables/B in view(0,T)) del(B)
						spawn(5) new/turf/Ground8(locate(T.x,T.y,T.z))
						for(var/mob/M in view(0,T)) if(!M.flight)
							var/dmg1=((usr.BP+1)/(M.BP+1))
							var/dmg2=(usr.Pow/M.End)
							var/dmg=(dmg1*dmg2)
							dmg*=rand(10,20)
							M.HP-=dmg
							M<<"You are hit by [usr]'s Explosion!"
							var/kbdist=dmg
							if(kbdist>50) kbdist=50
							if(M) M.dir=turn(M.dir,180)
							spawn while(kbdist>=1)
								if(M) step(M,M.dir)
								sleep(1)
								kbdist-=1
							if(M.HP<=0)
								if(usr.KiSet) M.Death()
								else M.KO()
						//Radius
						var/LEVEL
						for(var/obj/KiAttacks/Explosion/A in usr.contents) LEVEL=round(A.setting-1)
						for(var/turf/A in orange(round(LEVEL*0.1),T))
							if(prob(3)) sleep(1)
							if(A.type!=/turf/build/SecurityDoor&&A.type!=/turf/build/SecurityWall&&A.type!=/turf/Special/Teleporter)
								A.density=0
								A.overlays+='Explosion.dmi'
								spawn(5) A.overlays-='Explosion.dmi'
								for(var/obj/buildables/Y in view(0,A)) del(Y)
								spawn(5) new/turf/Ground8(locate(A.x,A.y,A.z))
								for(var/mob/M in view(0,A)) if(!M.flight)
									var/dmg1=((usr.BP+1)/(M.BP+1))
									var/dmg2=(usr.Pow/M.End)
									var/dmg=(dmg1*dmg2)
									dmg*=rand(10,20)
									M.HP-=dmg
									M<<"You are hit by [usr]'s Explosion!"
									var/kbdist=dmg
									if(kbdist>50) kbdist=50
									M.dir=turn(M.dir,180)
									spawn while(kbdist>=1)
										if(M) step(M,M.dir)
										sleep(1)
										kbdist-=1
									if(M.HP<=0)
										if(usr.KiSet) M.Death()
										else M.KO()
						for(var/obj/KiAttacks/Explosion/A in usr.contents)
							A.kixp+=13.5
							if(!A.firstfire)
								A.firstfire=1
								A.kinxt=usr.kinxt
							while(A.kixp>=A.kinxt)
								A.kixp-=A.kinxt
								if(A.setting==A.kilevel) A.setting+=1
								A.kilevel+=1
								A.kinxt+=usr.kinxtadd
								usr.Learn_Attack()
								usr<<"<font color=yellow>Explosion level +1"
								if(A.kinxt<5)
									A.kinxt=5
								sleep(2)
							A.suffix="Level [A.kilevel-2] ([round(A.kixp)]/[round(A.kinxt)])"
						sleep(usr.refire*3)
						if(usr) usr.usingExplosion=0
			else usr<<"You do not have enough energy."
mob/var/Mutations=0
mob/proc/Variance() //Makes each character unique.
	while(prob(80))
		sleep(1)
		Mutations+=1
		//Increase
		var/choice=rand(1,9)
		if(choice==1) OffenseMod*=(rand(11,13)/10)
		if(choice==2) DefenseMod*=(rand(11,13)/10)
		if(choice==3) StrMod*=(rand(11,13)/10)
		if(choice==4) EndMod*=(rand(11,13)/10)
		if(choice==5) SpdMod*=(rand(11,13)/10)
		if(choice==6) PowMod*=(rand(11,13)/10)
		if(choice==7) ResMod*=(rand(11,13)/10)
		if(choice==8) HPRegen*=(rand(11,13)/10)
		if(choice==9) KiRegen*=(rand(11,13)/10)
		//Decrease
		choice=rand(1,9)
		if(choice==3) OffenseMod/=(rand(11,13)/10)
		if(choice==4) DefenseMod/=(rand(11,13)/10)
		if(choice==5) SpdMod/=(rand(11,13)/10)
		if(choice==6) PowMod/=(rand(11,13)/10)
		if(choice==7) ResMod/=(rand(11,13)/10)
		if(choice==8) HPRegen/=(rand(11,13)/10)
		if(choice==9) KiRegen/=(rand(11,13)/10)
	while(prob(10))
		sleep(1)
		UPMod*=(rand(20,25)/10)
	while(prob(20))
		sleep(1)
		kimanip+=(rand(10,30)/10)
	if(prob(1))
		if(!elite&&prob(0.1)) Elite()
mob/proc/AdminMutate() //Makes each character unique.
	sleep(1)
	Mutations+=1
	//Increase
	var/choice=rand(1,9)
	if(choice==1) OffenseMod*=(rand(11,15)/10)
	if(choice==2) DefenseMod*=(rand(11,15)/10)
	if(choice==3) StrMod*=(rand(11,15)/10)
	if(choice==4) EndMod*=(rand(11,15)/10)
	if(choice==5) SpdMod*=(rand(11,15)/10)
	if(choice==6) PowMod*=(rand(11,15)/10)
	if(choice==7) ResMod*=(rand(11,15)/10)
	if(choice==8) HPRegen*=(rand(11,15)/10)
	if(choice==9) KiRegen*=(rand(11,15)/10)
	//Decrease
	choice=rand(1,9)
	if(choice==3) OffenseMod/=(rand(11,13)/10)
	if(choice==4) DefenseMod/=(rand(11,13)/10)
	if(choice==5) SpdMod/=(rand(11,13)/10)
	if(choice==6) PowMod/=(rand(11,13)/10)
	if(choice==7) ResMod/=(rand(11,13)/10)
	if(choice==8) HPRegen/=(rand(11,13)/10)
	if(choice==9) KiRegen/=(rand(11,13)/10)
	while(prob(10))
		sleep(1)
		UPMod*=(rand(20,45)/10)
	while(prob(20))
		sleep(1)
		kimanip+=(rand(50,250)/10)
	if(!elite&&prob(10)) Elite()
mob/var/elite=0
mob/proc/Elite()
	RecordBP=AverageBP*(rand(11,25)/10)
	elite=1
mob/Admin3/verb/SpawnZombies()
	set category="Admin"
	var/amount=input("How many? Probably shouldnt go past 1000") as num
	var/strength=input("How much BP each?") as num
	amount=round(amount)
	while(amount)
		var/mob/A=new/mob/Enemy/Zombie
		A.BP=strength*0.1
		A.loc=locate(x+rand(-20,20),y+rand(-20,20),z)
		A.movespeed=rand(1,10)
		A.BP*=A.movespeed
		amount-=1
		if(prob(10)) sleep(1)
mob/Enemy/Zombie
	icon='Zombie.dmi'
	attackable=1
	monster=1
	Base_BP=1000
	Str=20
	Spd=20
	End=40
	Offense=30
	Defense=10
	MaxBP=1000
	HP=100
	BP=1000
	zenni=200