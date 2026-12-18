obj/DeadZone
	icon='Portal.dmi'
	icon_state="center"
	New()
		..()
		var/image/A=image(icon='Portal.dmi',icon_state="n")
		var/image/B=image(icon='Portal.dmi',icon_state="e")
		var/image/C=image(icon='Portal.dmi',icon_state="s")
		var/image/D=image(icon='Portal.dmi',icon_state="w")
		var/image/E=image(icon='Portal.dmi',icon_state="ne")
		var/image/F=image(icon='Portal.dmi',icon_state="nw")
		var/image/G=image(icon='Portal.dmi',icon_state="sw")
		var/image/H=image(icon='Portal.dmi',icon_state="se")
		A.pixel_y+=32
		B.pixel_x+=32
		C.pixel_y-=32
		D.pixel_x-=32
		E.pixel_y+=32
		E.pixel_x+=32
		F.pixel_y+=32
		F.pixel_x-=32
		G.pixel_y-=32
		G.pixel_x-=32
		H.pixel_y-=32
		H.pixel_x+=32
		overlays+=A
		overlays+=B
		overlays+=C
		overlays+=D
		overlays+=E
		overlays+=F
		overlays+=G
		overlays+=H
		spawn while(src)
			sleep(1)
			for(var/mob/M in oview(12,src)) if(prob(20)&&!M.expandlevel)
				M.move=1
				step_towards(M,src)
			for(var/mob/M in view(0,src))
				view(12,src)<<"[M] is sucked into the dead zone!!"
				M.loc=locate(153,151,7)
			if(prob(0.5)) del(src)
obj/Tournament_Register
	icon='Turfs 5.dmi'
	icon_state="computer"
	var/inprogress
	var/mob/e1
	var/mob/e2
	var/mob/e3
	var/mob/e4
	var/mob/e5
	var/mob/e6
	var/mob/e7
	var/mob/e8
	var/mob/round1 //round 1 winner
	var/mob/round2
	var/mob/round3
	var/mob/round4
	var/mob/semi1
	var/mob/semi2
	verb/Register()
		set category=null
		set src in oview(1)
		if(e1==usr|e2==usr|e3==usr|e4==usr|e5==usr|e6==usr|e7==usr|e8==usr)
			usr<<"You are already registered."
			return
		if(e1) if(e1.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e2) if(e2.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e3) if(e3.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e4) if(e4.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e5) if(e5.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e6) if(e6.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e7) if(e7.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e8) if(e8.client.computer_id==usr.client.computer_id)
			usr<<"You cannot register multikeys."
			return
		if(e1&&e2&&e3&&e4&&e5&&e6&&e7&&e8)
			usr<<"All entrees are filled already."
			return
		if(!e1) e1=usr
		else if(!e2) e2=usr
		else if(!e3) e3=usr
		else if(!e4) e4=usr
		else if(!e5) e5=usr
		else if(!e6) e6=usr
		else if(!e7) e7=usr
		else if(!e8) e8=usr
		usr<<"Registered!"
	New()
		..()
		while(src)
			if(e1&&e2&&e3&&e4&&e5&&e6&&e7&&e8&&!inprogress)
				inprogress=1
				e1.loc=locate(x-4,y,z)
				e2.loc=locate(x-3,y,z)
				e3.loc=locate(x-2,y,z)
				e4.loc=locate(x-1,y,z)
				e5.loc=locate(x+1,y,z)
				e6.loc=locate(x+2,y,z)
				e7.loc=locate(x+3,y,z)
				e8.loc=locate(x+4,y,z)
				view(src)<<"The tournament is about to begin!!"
				sleep(50)
				view(src)<<"**RULES**"
				view(src)<<"No killing."
				view(src)<<"No stealing."
				view(src)<<"Wins are by knockout only."
				view(src)<<"If it is not your turn to fight stay in your Place,"
				view(src)<<"and dont fire blasts or attack at all til its your turn."
				view(src)<<"All fights are 1-on-1, do not interfere."
				view(src)<<"If you cannot recover damage before your next fight begins, too bad."
				sleep(300)
				if(e1&&e2)
					sleep(50)
					view(src)<<"First match: [e1] VS [e2]. FIGHT!"
					e1.loc=locate(x-3,y-5,z)
					e2.loc=locate(x+3,y-5,z)
					e1.dir=EAST
					e2.dir=WEST
					while(e1&&e2)
						sleep(1)
						if(e1.KO)
							view(src)<<"[e2] wins due to a knockout."
							round1=e2
							sleep(50)
							e1.loc=locate(x,y,z)
							e2.loc=locate(x,y,z)
							e1.Un_KO()
							break
						else if(e2.KO)
							view(src)<<"[e1] wins due to a knockout."
							round1=e1
							sleep(50)
							e1.loc=locate(x,y,z)
							e2.loc=locate(x,y,z)
							e2.Un_KO()
							break
				else
					if(!e1&&!e2) view(src)<<"Contestant 1 and Contestant 2 were not found."
					if(!e1&&e2)
						view(src)<<"Contestant 1 was not found, #2 [e2] advances."
						round1=e2
					else
						view(src)<<"Contestant 2 was not found, #1 [e1] advances."
						round1=e1
				if(e3&&e4)
					sleep(50)
					view(src)<<"Second match: [e3] VS [e4]. FIGHT!"
					e3.loc=locate(x-3,y-5,z)
					e4.loc=locate(x+3,y-5,z)
					e3.dir=EAST
					e4.dir=WEST
					while(e3&&e4)
						sleep(1)
						if(e3.KO)
							view(src)<<"[e4] wins due to a knockout."
							round2=e4
							sleep(50)
							e3.loc=locate(x,y,z)
							e4.loc=locate(x,y,z)
							e3.Un_KO()
							break
						else if(e4.KO)
							view(src)<<"[e3] wins due to a knockout."
							round2=e3
							sleep(50)
							e3.loc=locate(x,y,z)
							e4.loc=locate(x,y,z)
							e4.Un_KO()
							break
				else
					if(!e3&&!e4) view(src)<<"Contestant 3 and Contestant 4 were not found."
					if(!e3&&e4)
						view(src)<<"Contestant 3 was not found, #4 [e4] advances."
						round2=e4
					else
						view(src)<<"Contestant 4 was not found, #3 [e3] advances."
						round2=e3
				if(e5&&e6)
					sleep(50)
					view(src)<<"Third match: [e5] VS [e6]. FIGHT!"
					e5.loc=locate(x-3,y-5,z)
					e6.loc=locate(x+3,y-5,z)
					e5.dir=EAST
					e6.dir=WEST
					while(e5&&e6)
						sleep(1)
						if(e5.KO)
							view(src)<<"[e6] wins due to a knockout."
							round3=e6
							sleep(50)
							e5.loc=locate(x,y,z)
							e6.loc=locate(x,y,z)
							e5.Un_KO()
							break
						else if(e6.KO)
							view(src)<<"[e5] wins due to a knockout."
							round3=e5
							sleep(50)
							e5.loc=locate(x,y,z)
							e6.loc=locate(x,y,z)
							e6.Un_KO()
							break
				else
					if(!e5&&!e6) view(src)<<"Contestant 5 and Contestant 6 were not found."
					if(!e5&&e6)
						view(src)<<"Contestant 5 was not found, #6 [e6] advances."
						round3=e6
					else
						view(src)<<"Contestant 6 was not found, #5 [e5] advances."
						round3=e5
				if(e7&&e8)
					sleep(50)
					view(src)<<"Fourth match: [e7] VS [e8]. FIGHT!"
					e7.loc=locate(x-3,y-5,z)
					e8.loc=locate(x+3,y-5,z)
					e7.dir=EAST
					e8.dir=WEST
					while(e7&&e8)
						sleep(1)
						if(e7.KO)
							view(src)<<"[e8] wins due to a knockout."
							round4=e8
							sleep(50)
							e7.loc=locate(x,y,z)
							e8.loc=locate(x,y,z)
							e7.Un_KO()
							break
						else if(e8.KO)
							view(src)<<"[e7] wins due to a knockout."
							round4=e7
							sleep(50)
							e7.loc=locate(x,y,z)
							e8.loc=locate(x,y,z)
							e8.Un_KO()
							break
				else
					if(!e7&&!e8) view(src)<<"Contestant 7 and Contestant 8 were not found."
					if(!e7&&e8)
						view(src)<<"Contestant 7 was not found, #8 [e8] advances."
						round4=e8
					else
						view(src)<<"Contestant 8 was not found, #7 [e7] advances."
						round4=e7
				//Semifinals
				if(round1&&round2)
					sleep(50)
					view(src)<<"Semifinal 1 match: [round1] VS [round2]. FIGHT!"
					round1.loc=locate(x-3,y-5,z)
					round2.loc=locate(x+3,y-5,z)
					round1.dir=EAST
					round2.dir=WEST
					while(round1&&round2)
						sleep(1)
						if(round1.KO)
							view(src)<<"[round2] wins due to a knockout."
							semi1=round2
							sleep(50)
							round1.loc=locate(x,y,z)
							round2.loc=locate(x,y,z)
							round1.Un_KO()
							break
						else if(round2.KO)
							view(src)<<"[round1] wins due to a knockout."
							semi1=round1
							sleep(50)
							round1.loc=locate(x,y,z)
							round2.loc=locate(x,y,z)
							round2.Un_KO()
							break
				else
					if(!round1&&!round2) view(src)<<"Contestant 1 and Contestant 2 were not found."
					if(!round1&&round2)
						view(src)<<"Contestant 1 was not found, #2 [round2] advances."
						semi1=round2
					else
						view(src)<<"Contestant 2 was not found, #1 [round1] advances."
						semi1=round1
				if(round3&&round4)
					sleep(50)
					view(src)<<"Semifinal 2 match: [round3] VS [round4]. FIGHT!"
					round3.loc=locate(x-3,y-5,z)
					round4.loc=locate(x+3,y-5,z)
					round3.dir=EAST
					round4.dir=WEST
					while(round3&&round4)
						sleep(1)
						if(round3.KO)
							view(src)<<"[round4] wins due to a knockout."
							semi2=round4
							sleep(50)
							round3.loc=locate(x,y,z)
							round4.loc=locate(x,y,z)
							round3.Un_KO()
							break
						else if(round4.KO)
							view(src)<<"[round3] wins due to a knockout."
							semi2=round3
							sleep(50)
							round3.loc=locate(x,y,z)
							round4.loc=locate(x,y,z)
							round4.Un_KO()
							break
				else
					if(!round3&&!round4) view(src)<<"Contestant 3 and Contestant 4 were not found."
					if(!round3&&round4)
						view(src)<<"Contestant 3 was not found, #4 [round4] advances."
						semi2=round4
					else
						view(src)<<"Contestant 4 was not found, #3 [round3] advances."
						semi2=round3
				//Finals
				if(semi1&&semi2)
					sleep(50)
					view(src)<<"Final match: [semi1] VS [semi2]. FIGHT!"
					semi1.loc=locate(x-3,y-5,z)
					semi2.loc=locate(x+3,y-5,z)
					semi1.dir=EAST
					semi2.dir=WEST
					while(semi1&&semi2)
						sleep(1)
						if(semi1.KO)
							sleep(50)
							view(src)<<"[semi2] has won the tournament."
							view(src)<<"[semi2] recieves 10000 zenni."
							view(src)<<"[semi1] recieves 5000 zenni."
							semi1.zenni+=5000
							semi2.zenni+=10000
							semi1.Un_KO()
							e1=null
							e2=null
							e3=null
							e4=null
							e5=null
							e6=null
							e7=null
							e8=null
							return
						else if(semi2.KO)
							sleep(50)
							view(src)<<"[semi1] has won the tournament."
							view(src)<<"[semi1] recieves 10000 zenni."
							view(src)<<"[semi2] recieves 5000 zenni."
							semi1.zenni+=10000
							semi2.zenni+=5000
							semi2.Un_KO()
							e1=null
							e2=null
							e3=null
							e4=null
							e5=null
							e6=null
							e7=null
							e8=null
							return
				else
					if(!semi1&&!semi2) view(src)<<"Neither finalists were found, the tournament is over."
					if(!semi1&&semi2) view(src)<<"Finalist 1 was not found. Nobody recieves a prize."
					else view(src)<<"Finalist 2 was not found. Nobody recieves a prize."
			sleep(600)
obj/MakeAmulet/verb/MakeAmulet()
	set category="Skills"
	var/obj/A=new/obj/items/Amulet
	usr.contents+=A
obj/items/Amulet
	icon='DeadZone.dmi'
	SaveItem=1
	var/tmp/using
	verb/Open()
		set category=null
		set src in usr
		if(!using)
			using=1
			view(1)<<"[usr] opens the amulet and a portal to the dead zone appears!!"
			new/obj/DeadZone(locate(usr.x,usr.y+5,usr.z))
			spawn(300) using=0
obj/var/Password
obj/items/Kryptonite icon='Kryptonite.dmi'
obj/var/mapsave
/*obj/New()
	..()
	spawn if(!mapsave)
		sleep(1)
		if(!istype(src,/obj/Contact)&&!istype(src,/obj/attack/blast)&&!istype(src,/obj/blastchoice)&&x&&y&&z) for(var/obj/A in view(0,src)) if(A!=src&&A.type==type) del(A)
*/
mob/Interceptor
	var/setting=1 //1 for follow, 0 for stay.
	verb/ChangeName()
		set src in oview(1)
		set category="Other"
		if(interceptorowner==usr) name=input() as text
		else usr<<"This is not your interceptor."
	verb/Follow()
		set src in oview(1)
		set category="Other"
		if(interceptorowner==usr)
			if(setting)
				setting=0
				usr<<"You tell [src] to stay."
			else
				setting=1
				usr<<"You tell [src] to follow."
		else usr<<"This is not your interceptor."
	var/interceptorowner
	attackable=1
	attacking=1
	density=1
	icon='Gochekbots.dmi'
	icon_state="5"
	RecordBP=1
	Base_BP=1
	MaxBP=1
	BP=1
	HP=100
	MaxKi=5
	Ki=5
	Str=1
	Pow=1
	Spd=1
	End=100
	Offense=1
	Defense=1
	GravMastered=100
	MaxBPpcnt=105
	MaxAnger=105
	BPMod=1
	KiMod=1
	PowMod=1
	StrMod=1
	SpdMod=1
	EndMod=1
	OffenseMod=1
	DefenseMod=1
	HPRegen=1
	KiRegen=1
	GravMod=1
	ZenkaiMod=1
	movespeed=1
	New()
		..()
		spawn InterceptorAI()
	proc/InterceptorAI()
		spawn while(src)
			sleep(5)
			if(HP<=0)
				view(12)<<"[src] is destroyed!"
				del(src)
			else if(setting)
				var/dostuff=1
				for(var/mob/M in view(2,src)) if(interceptorowner==M)
					dostuff=0
					break
				if(dostuff) for(var/mob/M) if(interceptorowner==M)
					z=M.z
					density=0
					step_towards(src,M)
					density=1
			for(var/mob/M in view(2,src)) if(interceptorowner!=M) if(prob(50)) step_away(src,M)
			for(var/obj/attack/blast/A in view(9)) if(A.owner!=interceptorowner)
				var/obj/B=new/obj
				B.icon='InterceptorBlast.dmi'
				B.icon+=rgb(blastR,blastG,blastB)
				missile(B,src,A)
				if(A) del(A)
obj/items
	FishingPole
		icon='FishingPole.dmi'
		NotSavable=1
/*
**PDA Features**
You can write anything on it
You can view bounties on the Planet, and eventually across the galaxy
You can view bounty hunters on the Planet, and eventually across the galaxy
Hacking passwords

It is what can be upgraded to send out spy droids and things like that, for bounty hunters
The PDA is essential for them. It creates and sets all the traps, and any other devices
for bounty hunting.

It can be upgraded to detect the energies of many different things, scouters, pods, and even
Magnitude_Spheres for a great cost and skill.
*/
obj/items/PDA
	icon='PDA.dmi'
	var/notes={"<html>
<head><title>Notes</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
</body><html>"}
	verb/Name()
		set category=null
		name=input("") as text
	verb/View()
		set category=null
		set src in oview(1)
		usr<<browse(notes,"window=Notes;size=500x500")
	verb/Input()
		set category=null
		notes=input(usr,"Notes","Notes",notes) as message
obj/items/Book
	icon='Books.dmi'
	var/book={"<html>
<head><title>Notes</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
</body><html>"}
	verb/Name()
		set category=null
		name=input("") as text
	verb/View()
		set category=null
		set src in oview(1)
		usr<<browse(book,"window=Book;size=500x500")
	verb/Input()
		set category=null
		book=input(usr,"Book","Book",book) as message
obj/var/WindmillShuriken
obj/items/Windmill_Shuriken/verb/Windmill_Shuriken()
	set category="Skills"
	icon='Windmill Shuriken.dmi'
	var/obj/A=new/obj/attack/blast/
	A.WindmillShuriken=1
	A.loc=locate(usr.x,usr.y,usr.z)
	A.icon='Windmill Shuriken.dmi'
	A.density=1
	A.Pow=usr.Str
	A.BP=10000
	A.KiSetting=0
	walk(A,usr.dir)
	spawn(100) if(A) del(A)
obj/GK_Well
	icon='props.dmi'
	icon_state="21"
	density=1
	var/effectiveness=2
	verb/Action()
		set category="Other"
		set src in oview(1)
		if(!usr.drinking&&!usr.train&&!usr.med)
			usr.drinking=1
			view(6)<<"<font color=red>* [usr] drinks some water. *"
			usr.HP+=(100/effectiveness)
			usr.Ki+=(usr.MaxKi/effectiveness)
			sleep(20)
			usr.drinking=0
mob/var/tmp/inhealtank=0
mob/var/firsttimehealtank
mob/var/tmp/weight=1
mob/var/tmp/SeedSaiba
obj/var/SBP=600
obj/var/SLVL=1
obj/var/SXP=0
mob/var/originator
obj
	items
		Raikenman_Seed
			icon='Saiba Seed.dmi'
			suffix="Level 1"
			var/sicon
			var/saibaout
			verb/Plant()
				set category=null
				set src in usr.contents
				if(!saibaout)
					view(usr)<<"[usr] Plants a [src.name]."
					var/mob/M=new/mob/Pet/Saiba
					M.petlvl=SLVL
					M.petxp=SXP
					M.loc=usr.loc
					M.originator=src
					M.petmaster=usr
					M.name=name
					M.RecordBP=SBP
					M.Base_BP=SBP
					M.MaxBP=SBP
					M.BP=SBP
					M.HP=100
					M.MaxKi=SBP/10
					M.Ki=SBP/10
					M.Str=SBP / 100
					if(M.Str<1) M.Str=1
					M.Pow=SBP / 100
					if(M.Pow<1) M.Pow=1
					M.Spd=SBP / 100
					if(M.Spd<1) M.Spd=1
					M.End=SBP / 100
					if(M.End<1) M.End=1
					M.Offense=SBP / 100
					if(M.Offense<1) M.Offense=1
					M.Defense=SBP / 100
					if(M.Defense<1) M.Defense=1
					saibaout=1
					if(sicon) M.icon=sicon
					spawn M.Pet_AI()
				else usr<<"You already have a saiba out, use recall."
			verb/Name()
				set category=null
				set src in usr.contents
				name=input("Set a name for your Raikenman") as text
			verb/Icon(icon as icon)
				set category=null
				set src in usr.contents
				sicon=icon
			verb/Recall()
				set category=null
				set src in usr.contents
				var/tsbp=1
				for(var/mob/M) if(M.originator==src)
					tsbp=M.petlvl/10
					del(M)
					src.SBP=tsbp
					src.SLVL=tsbp*10
					view(usr)<<"[usr] recalls [name]"
				saibaout=0
			verb/PetAttack()
				set category=null
				set src in usr.contents
				var/list/PeopleList=new/list
				PeopleList+="Stop Attacking"
				for(var/mob/A in view(usr)) if(A.attackable) PeopleList.Add(A.name)
				var/Choice=input("Attack who?") in PeopleList
				if(Choice=="Stop Attacking") for(var/mob/M) if(M.originator==src) M.Target=null
				else for(var/mob/M in view(usr)) if(M.originator==src)
					for(var/mob/A in view(M)) if(A.name==Choice) M.Target=A
		Weighted_Gi
			icon='Clothes_ShortSleeveShirt.dmi'
			equipped=0
			name = "Weights"
			verb/Equip()
				set category=null
				set src in usr
				if(usr.Apeshit)
					usr<<"You cant, your a fat-ass monkey."
					return
				for(var/obj/items/Sword/A in usr.contents) if(A!=src&&A.suffix=="*Equipped*")
					usr<<"Your sword is in the way of putting it on."
					return
				var/hasoneon=0
				for(var/obj/items/Weighted_Gi/G in usr.contents) if(G!=src&&G.equipped) hasoneon=1
				if(!hasoneon)
					if(!equipped)
						equipped=1
						usr.Weighted=1
						suffix="Equipped"
						usr.overlays+=icon
						usr<<"You put on the [src]."
					else
						equipped=0
						usr.Weighted=0
						usr.weight=1
						suffix=""
						usr.overlays-=icon
						usr<<"You take off the [src]."
				else usr<<"You already have one on."
		Artificial_Moon
			icon='Moon.dmi'
			icon_state="Off"
			var/mooning
			verb/Moon()
				set category=null
				set src in oview(1)
				if(!mooning)
					mooning=1
					icon_state="On"
					view(usr)<<"[usr] activates an artificial moon!"
					while(mooning)
						sleep(5)
						for(var/mob/M in view(src))
							if(M.Race=="Saiyan"|M.Race=="Half-Saiyan")
								if(!M.Apeshit&&M.Tail)
									M<<"You catch a glimpse of the moon."
									M.Apeshit()
								else if(!M.Tail) M.Tail_Grow()
						spawn(100) del(src)
				else usr<<"It has already been activated..."
		Emitter
			icon='Moon2.dmi'
			icon_state="On"
			var/mooning
			verb/Activate()
				set category=null
				set src in oview(1)
				if(!mooning)
					mooning=1
					flick("Turning",src)
					icon_state="On"
					view(usr)<<"[usr] activates the emitter!"
					while(mooning)
						sleep(5)
						for(var/mob/M in view(src))
							if(M.Race=="Saiyan"&&M.Class!="Reibi")
								if(!M.Tail) M.Tail_Grow()
								if(!M.Apeshit&&M.Tail&&M.hasssj) M.GoldenApeshit()
						spawn(100) del(src)
				else usr<<"It has already been activated..."
		Regenerator
			SaveItem=1
			New()
				..()
				var/image/A=image(icon='Heal Tank.dmi',icon_state="top",pixel_y=32)
				var/image/B=image(icon='Heal Tank.dmi',icon_state="bottom",pixel_y=-32)
				overlays.Remove(A,B)
				overlays.Add(A,B)
				while(src)
					if(usable)
						for(var/mob/M in view(0,src)) if(M.HP<100&&Energy>=0.002)
							if(!M.firsttimehealtank)
								M.firsttimehealtank=1
								M.RecordBP+=100000*M.BPMod*M.UPMod*(World_BP_Mod*100)
							M.HP+=0.1*efficiency*M.HPRegen
							Energy-=0.002*efficiency
							if(Energy<=0) view(src)<<"[src]: Battery has been completely drained."
							M.Zenkai()
							M.dir=SOUTH
							if(M.icon_state=="KO") M.icon_state=""
							if(M.KO&&M.HP>=100/M.HPRegen) M.Un_KO()
						for(var/turf/T in view(0,src)) if(T.gravity>10*Durability&&usable)
							usable=0
							icon_state="middlebroke"
							view(src)<<"The [src] is crushed by the force of the gravity!"
						if(prob(NanoCore*0.1)&&Energy<MaxEnergy*0.1)
							view(src)<<"[src]: Nanite Regeneration activated. Battery fully recharged."
							Energy=MaxEnergy
					else if(prob(NanoCore*0.1))
						usable=1
						view(src)<<"[src]: Nanite Regeneration activated. Damage fully restored."
						icon_state="middle"
					sleep(10)
			icon='Heal Tank.dmi'
			icon_state="middle"
			layer=MOB_LAYER+1
			var/usable=1
			var/efficiency=1
			var/Durability=1
			var/Energy=1
			var/MaxEnergy=1
			var/NanoCore=0
			verb/Info()
				set src in oview(1)
				set category=null
				usr<<"Battery Life: [Energy*100] / [MaxEnergy*100]"
				usr<<"Regeneration: +[efficiency]%"
				usr<<"Durability: [Durability*10]x"
				if(NanoCore) usr<<"Nano Regeneration: [NanoCore]"
				usr<<"Cost to make: [techcost]z"
			verb/Upgrade()
				set src in oview(1)
				set category=null
				if(usr.KO) return
				var/cost=0
				var/list/Choices=new/list
				Choices.Add("Cancel")
				if(usr.zenni>=500*MaxEnergy) Choices.Add("Battery Life ([500*MaxEnergy]z)")
				if(usr.zenni>=1000*efficiency) Choices.Add("Recovery Speed ([1000*efficiency]z)")
				if(usr.zenni>=1000*Durability) Choices.Add("Durability ([1000*Durability]z)")
				if(usr.zenni>=2000*(NanoCore+1)&&usr.techskill>=6) Choices.Add("Nano Regeneration ([2000*(NanoCore+1)]z)")
				var/A=input("Upgrade what?") in Choices
				if(A=="Cancel") return
				if(A=="Battery Life ([500*MaxEnergy]z)")
					cost=500*MaxEnergy
					if(usr.zenni<cost)
						usr<<"You do not have enough money ([cost]z)"
						return
					usr<<"Battery expanded and recharged."
					MaxEnergy+=1
					Energy=MaxEnergy
				if(A=="Recovery Speed ([1000*efficiency]z)")
					cost=1000*efficiency
					if(usr.zenni<cost)
						usr<<"You do not have enough money ([cost]z)"
						return
					usr<<"Healing Speed increased."
					efficiency+=1
				if(A=="Durability ([1000*Durability]z)")
					cost=1000*Durability
					if(usr.zenni<cost)
						usr<<"You do not have enough money ([cost]z)"
						return
					usr<<"Durability increased and fully repaired"
					Durability+=1
					if(!usable)
						usable=1
						icon_state="middle"
				if(A=="Nano Regeneration ([2000*(NanoCore+1)]z)")
					cost=2000*(NanoCore+1)
					if(usr.zenni<cost)
						usr<<"You do not have enough money ([cost]z)"
						return
					usr<<"Nanite Regeneration increased."
					NanoCore+=1
				usr<<"Cost: [cost]z"
				usr.zenni-=cost
				tech+=1
				techcost+=cost
			verb/Bolt()
				set category=null
				set src in oview(1)
				if(x&&y&&z&&!Bolted)
					switch(input("Are you sure you want to bolt this to the ground so nobody can ever pick it up? Not even you?","",text) in list("Yes","No",))
						if("Yes")
							view(src)<<"<font size=1>[usr] bolts the [src] to the ground."
							Bolted=1
mob/var/locateon=0
mob/var/yemmas=0
mob/var/might=0
mob/var/eden=0
mob/var/eating=0
mob/var
	Weighted=0
obj/var
	weight=1
	skill=1
	BulletIcon='Blasts.dmi'
	BulletState="Bullet"
obj/items
	Might_Fruit
		icon='Might Fruit.dmi'
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(!usr.might)
				usr.might=1
				usr<<"You eat the Might Fruit and feel your strenth miraculously increase."
				var/boost=World_BP_Mod*100000000*GG*usr.BPMod*power
				if(boost>usr.RecordBP) boost=usr.RecordBP
				usr.RecordBP+=boost
				usr.Str+=(500*usr.StrMod)*World_Stat_Mod
				usr.MaxKi+=(100*usr.KiMod)*World_Stat_Mod
				usr.Hunger=0
				del(src)
			else
				usr<<"You eat it, but nothing happens."
				del(src)
	Apple_Of_Eden
		icon='Might Fruit.dmi'
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(!usr.eden)
				usr.eden=1
				usr<<"You eat the Apple of Eden and feel your Speed and Endurance miraculously increase."
				var/boost=World_BP_Mod*100000000*GG*usr.BPMod*power
				if(boost>usr.RecordBP) boost=usr.RecordBP
				usr.RecordBP+=boost
				usr.End+=(500*usr.StrMod)*World_Stat_Mod
				usr.Spd+=(100*usr.KiMod)*World_Stat_Mod
				usr.Hunger=0
				del(src)
			else
				usr<<"You eat it, but nothing happens."
				del(src)
	Strange_Fruit
		icon='Might Fruit.dmi'
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			usr<<"You eat the fruit and feel yourself become faster, and more endurable."
			var/boost=usr.RecordBP/2
			usr.Ki+=(usr.MaxKi*500)/100*World_Stat_Mod
			usr.RecordBP+=boost
			usr.End+=(200*usr.StrMod)*World_Stat_Mod
			usr.Spd+=(200*usr.KiMod)*World_Stat_Mod
			usr.Hunger=0
			del(src)
	Apple
		icon='food.dmi'
		icon_state="apple"
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(!usr.eating)
				usr<<"You eat the Fruit and feel your hunger slip away, and your energy increase."
				usr.Hunger=0
				usr.Ki+=(usr.MaxKi*20)/100
				usr.eating=1
				del(src)
			else
				usr<<"You need to wait to eat a!"
	Candy
		icon='food.dmi'
		icon_state="candy"
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(!usr.eating)
				usr<<"You eat the Fruit and feel your hunger slip away, and your energy increase."
				usr.Hunger=0
				usr.Ki+=(usr.MaxKi*35)/100
				usr.eating=1
				del(src)
			else
				usr<<"You need to wait to eat a!"
	Orange
		icon='food.dmi'
		icon_state="orange"
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(!usr.eating)
				usr<<"You eat the Fruit and feel your hunger slip away, and your energy increase."
				usr.Hunger=0
				usr.Ki+=(usr.MaxKi*50)/100*World_Stat_Mod
				usr.eating=1
				del(src)
			else
				usr<<"You need to wait to eat a!"
	Yemma_Fruit
		icon='Yemma Fruit.dmi'
		var/power=1
		verb/Eat()
			set category=null
			set src in usr
			if(usr.yemmas<3)
				usr.yemmas+=1
				usr<<"Wow, these things are good, you feel a bit stronger now."
				var/boost=World_BP_Mod*GG*usr.BPMod*power
				if(boost>usr.RecordBP) boost=usr.RecordBP
				usr.RecordBP+=boost
				usr.MaxKi+=(100*usr.KiMod)*World_Stat_Mod
				usr.Spd+=(500*usr.SpdMod)*World_Stat_Mod
				del(src)
			else
				usr<<"Nothing happens..."
				del(src)
	Ammo
		icon='GUNS.dmi'
		icon_state="Ammo"
	Handgun
		icon='GUNS.dmi'
		icon_state="Handgun"
		var/ammo=30
		var/power=100
		var/powerlevel=300
		var/refire=10
		var/maxammo=30
		New()
			..()
			suffix="[ammo]"
		verb/Reload()
			set category=null
			for(var/obj/items/Ammo/A in usr.contents)
				ammo=maxammo
				suffix="[ammo]"
				del(A)
				break
			if(ammo!=maxammo) usr<<"You do not have any more ammo to reload with."
		Click()
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting)
				if(ammo)
					usr.blasting=1
					var/obj/A=new/obj/attack/blast
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon=BulletIcon //'Blasts.dmi'
					A.icon_state=BulletState //"Bullet"
					A.density=1
					A.Pow=power
					A.BP=powerlevel
					walk(A,usr.dir)
					ammo-=1
					suffix="[ammo]"
					spawn(refire)
					usr.blasting=0
					if(ammo<1) usr<<"Out of ammo, reload."
	SMG
		icon='GUNS.dmi'
		icon_state="SMG"
		var/ammo=200
		var/power=100
		var/powerlevel=500
		var/refire=5
		var/maxammo=200
		New()
			..()
			suffix="[ammo]"
		verb/Reload()
			set category=null
			for(var/obj/items/Ammo/A in usr.contents)
				ammo=maxammo
				suffix="[ammo]"
				del(A)
				break
			if(ammo!=maxammo) usr<<"You do not have any more ammo to reload with."
		Click()
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting)
				if(ammo)
					usr.blasting=1
					var/obj/A=new/obj/attack/blast
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon=BulletIcon
					A.icon_state=BulletState
					A.density=1
					A.Pow=power
					A.BP=powerlevel
					walk(A,usr.dir)
					ammo-=1
					suffix="[ammo]"
					spawn(refire)
					usr.blasting=0
					if(ammo<1) usr<<"Out of ammo, reload."
	Shotgun
		icon='GUNS.dmi'
		icon_state="Shotgun"
		var/ammo=6
		var/power=100
		var/powerlevel=2000
		var/refire=25
		var/maxammo=6
		New()
			..()
			suffix="[ammo]"
		verb/Reload()
			set category=null
			for(var/obj/items/Ammo/A in usr.contents)
				ammo=maxammo
				suffix="[ammo]"
				del(A)
				break
			if(ammo!=maxammo) usr<<"You do not have any more ammo to reload with."
		Click()
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting)
				if(ammo)
					usr.blasting=1
					var/obj/A=new/obj/attack/blast
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon='Blasts.dmi'
					A.icon_state="Bullet"
					A.density=1
					A.Pow=power
					A.BP=powerlevel
					walk(A,usr.dir)
					var/obj/B=new/obj/attack/blast
					B.loc=locate(usr.x,usr.y,usr.z)
					B.icon=BulletIcon
					B.icon_state=BulletState
					B.density=1
					B.Pow=power
					B.BP=powerlevel
					step(B,turn(usr.dir,45))
					if(B) walk(B,usr.dir)
					var/obj/C=new/obj/attack/blast
					C.loc=locate(usr.x,usr.y,usr.z)
					C.icon='Blasts.dmi'
					C.icon_state="Bullet"
					C.density=1
					C.Pow=power
					C.BP=powerlevel
					step(C,turn(usr.dir,-45))
					if(C) walk(C,usr.dir)
					ammo-=1
					suffix="[ammo]"
					spawn(refire)
					usr.blasting=0
					if(ammo<1) usr<<"Out of ammo, reload."
	Rifle
		icon='GUNS.dmi'
		icon_state="Rifle"
		var/ammo=20
		var/power=100
		var/powerlevel=1000
		var/refire=20
		var/maxammo=20
		New()
			..()
			suffix="[ammo]"
		verb/Reload()
			set category=null
			for(var/obj/items/Ammo/A in usr.contents)
				ammo=maxammo
				suffix="[ammo]"
				del(A)
				break
			if(ammo!=maxammo) usr<<"You do not have any more ammo to reload with."
		Click()
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting)
				if(ammo)
					usr.blasting=1
					var/obj/A=new/obj/attack/blast
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon=BulletIcon
					A.icon_state=BulletState
					A.density=1
					A.Pow=power
					A.BP=powerlevel
					walk(A,usr.dir)
					ammo-=1
					suffix="[ammo]"
					spawn(refire)
					usr.blasting=0
					if(ammo<1) usr<<"Out of ammo, reload."
	Rocket_Launcher
		icon='GUNS.dmi'
		icon_state="Rocket Launcher"
		var/ammo=5
		var/power=100
		var/powerlevel=4000
		var/refire=50
		var/maxammo=5
		New()
			..()
			suffix="[ammo]"
		verb/Reload()
			set category=null
			for(var/obj/items/Ammo/A in usr.contents)
				ammo=maxammo
				suffix="[ammo]"
				del(A)
				break
			if(ammo!=maxammo) usr<<"You do not have any more ammo to reload with."
		Click()
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting)
				if(ammo)
					usr.blasting=1
					var/obj/A=new/obj/attack/blast
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon=BulletIcon
					A.icon_state=BulletState
					A.density=1
					A.Pow=power
					A.BP=powerlevel
					walk(A,usr.dir)
					ammo-=1
					suffix="[ammo]"
					spawn(refire)
					usr.blasting=0
					if(ammo<1) usr<<"Out of ammo, reload."
	Blaster
		New()
			..()
			BlasterR=rand(0,255)
			BlasterG=rand(0,255)
			BlasterB=rand(0,255)
		icon='Ki_Blaster.dmi'
		var/BlasterR=0
		var/BlasterG=0
		var/BlasterB=0
		var/reserve=10
		var/maxreserve=10
		var/power=10
		var/powerlevel=100
		var/refire=1
		var/critical=1
		var/failure=1 //Sometimes the shot fails, 50% of the time.
		var/knockback //Can make it a knockback shot
		var/stun //Can make it a stun shot
		BulletIcon='23.dmi'
		BulletState="23"
		verb/Info()
			set src in oview(1)
			set category=null
			usr<<"Energy: [reserve] / [maxreserve]"
			usr<<"Force: [power*powerlevel]"
			usr<<"Refire: [refire]"
			usr<<"Failure Chance: [round(20/failure)]%"
			usr<<"Critical Hit: [critical]%"
			if(knockback) usr<<"Knockback feature installed."
			if(stun) usr<<"Stun feature installed."
			usr<<"Cost to make: [techcost]z"
		verb/Upgrade()
			set src in oview(1)
			set category=null
			if(usr.KO) return
			var/cost=0
			var/list/Choices=new/list
			Choices.Add("Cancel")
			if(usr.zenni>=10*maxreserve) Choices.Add("Energy Reserve ([10*maxreserve]z)")
			if(usr.zenni>=10*power) Choices.Add("Force ([10*power]z)")
			if(usr.zenni>=100*refire) Choices.Add("Refire ([100*refire]z)")
			if(usr.zenni>=100*failure) Choices.Add("Reduce Failure ([100*failure]z)")
			if(usr.zenni>=500*critical) Choices.Add("Critical Chance ([500*critical]z)")
			if(usr.zenni>=2000) Choices.Add("Knockback effect (2000z)")
			if(usr.zenni>=3000) Choices.Add("Stun effect (3000z)")
			var/A=input("Upgrade what?") in Choices
			if(A=="Cancel") return
			if(A=="Critical Chance ([500*critical]z)")
				cost=500*critical
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Critical hit chance increased."
				critical+=1
			if(A=="Energy Reserve ([10*maxreserve]z)")
				cost=10*maxreserve
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Energy Reserve increased. Energy fully restored."
				maxreserve*=2
				reserve=maxreserve
			if(A=="Force ([10*power]z)")
				cost=10*power
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Force increased."
				power*=2
				powerlevel*=2
			if(A=="Refire ([100*refire]z)")
				cost=100*refire
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Refire time decreased."
				refire+=1
			if(A=="Reduce Failure ([100*failure]z)")
				cost=100*failure
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Chance of failure decreased."
				failure+=1
			if(A=="Knockback effect (2000z)")
				cost=2000
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Knockback feature added."
				knockback=1
			if(A=="Stun effect (3000z)")
				cost=3000
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Stun feature added."
				stun=1
			usr<<"Cost: [cost]z"
			usr.zenni-=cost

			tech+=1
			techcost+=cost
		Click()
			set category=null
			if(!usr.med&&!usr.train&&!usr.KO&&!usr.blasting&&reserve>=1)
				if(prob(20/failure))
					usr<<"The shot was a dud."
					return
				usr.blasting=1
				var/obj/A=new/obj/attack/blast
				A.loc=locate(usr.x,usr.y,usr.z)
				A.icon=BulletIcon
				A.icon_state=BulletState
				A.icon+=rgb(BlasterR,BlasterG,BlasterB)
				A.density=1
				if(knockback) A.shockwave=1
				if(stun) A.paralysis=1
				A.Pow=power
				A.BP=powerlevel
				A.KiSetting=0
				if(prob(critical))
					A.BP*=10
					A.icon='16.dmi'
					A.icon_state="16"
					A.icon+=rgb(BlasterR,BlasterG,BlasterB)
				walk(A,usr.dir)
				reserve-=1
				spawn(100/refire)
				usr.blasting=0
				if(reserve<1) usr<<"[src]: Out of energy!"
obj/var/NotSavable
obj/var
	armorincrease=1
	armordecrease=1
obj/items/Armor
	icon='Clothes_Armor1.dmi'
	NotSavable=1
	verb/Description()
		set category=null
		usr<<"This armor increases endurance to [armorincrease*100]%, and reduces speed to [armordecrease*100]%"
	verb/Equip()
		set category=null
		set src in usr
		for(var/obj/items/Armor/A in usr.contents) if(A.equipped&&A!=src)
			usr<<"You already have armor equipped."
			return
		if(!equipped)
			equipped=1

			suffix="*Equipped*"
			usr.overlays+=icon
			usr<<"You put on the [src]."
			usr.End*=armorincrease
			usr.EndMod*=armorincrease
			usr.Spd*=armordecrease
			usr.SpdMod*=armordecrease
		else
			equipped=0
			suffix=""
			usr.overlays-=icon
			usr<<"You take off the [src]."
			usr.End/=armorincrease
			usr.EndMod/=armorincrease
			usr.Spd/=armordecrease
			usr.SpdMod/=armordecrease

mob/var/equipped=0
obj/var/zenni
obj/var/equipped=0
obj/var
	IP1
	IP2
	IP3
	key1
	key2
	key3
obj/items
	verb
		Get()
			set category=null
			set src in oview(1)
			if(Bolted)
				usr<<"It is bolted to the ground, you cannot get it."
				return
			if(usr.client&&world.host!=usr.key)
				if(IP1==usr.client.computer_id&&key1!=usr.key)
					usr<<"You cannot pick up items dropped by your multikey."
					return
				else if(IP2==usr.client.computer_id&&key2!=usr.key)
					usr<<"You cannot pick up items dropped by your multikey."
					return
				else if(IP3==usr.client.computer_id&&key3!=usr.key)
					usr<<"You cannot pick up items dropped by your multikey."
					return
			if(usr)
				if(!usr.KO)
					for(var/turf/G in view(src)) G.gravity=0
					Move(usr)
					view(usr)<<"<font color=teal><font size=1>[usr] picks up [src]."

					file("RPLog.log")<<"[usr] picks up [src]    ([time2text(world.realtime,"Day DD hh:mm")])"
				else usr<<"You cant, you are knocked out."
		Drop()
			set category=null
			set src in usr
			if(equipped|suffix=="*Equipped*")
				usr<<"You must unequip it first"
				return
			if(!IP1)
				IP1=usr.client.computer_id
				key1=usr.key
			else if(!IP2)
				IP2=usr.client.computer_id
				key2=usr.key
			else if(!IP3)
				key3=usr.key
				IP3=usr.client.computer_id
			else
				var/chance=rand(1,3)
				if(chance==1)
					IP1=null
					key1=null
				else if(chance==2)
					IP2=null
					key2=null
				else
					key3=null
					IP3=null
			usr.overlays-=icon
			loc=usr.loc

			step(src,usr.dir)
			view(usr)<<"<font size=1><font color=teal>[usr] drops [src]."
obj/Zenni
	icon='Misc.dmi'
	icon_state="ZenniBag"
	SaveItem=1
	var/getkey
	var/getIP
	verb/Drop()
		set category=null
		set src in usr
		var/zenni=input("Drop how much zenni?") as num
		if(zenni>usr.zenni) zenni=usr.zenni
		if(zenni<=0) usr<<"You must atleast drop 1 zenni."
		if(zenni>=1)
			usr.zenni-=zenni
			zenni=round(zenni)
			var/obj/Zenni/A=new/obj/Zenni
			A.loc=locate(usr.x,usr.y,usr.z)
			A.zenni=zenni
			A.name="[num2text(A.zenni,20)] zenni"
			A.getkey=usr.key
			A.getIP=usr.client.computer_id
			step(A,usr.dir)
			view(usr)<<"<font size=1><font color=teal>[usr] drops [num2text(zenni,20)] zenni."
			if(A.zenni<100) A.icon_state="Zenni1"
			else if(A.zenni<200) A.icon_state="Zenni2"
			else if(A.zenni<500) A.icon_state="Zenni3"
			else if(A.zenni<1000) A.icon_state="Zenni4"
			else
				A.icon_state="Zenni4"
				var/Size=round(A.zenni/1000)
				var/Offset=10+round(A.zenni/2000)
				if(Size>2000) Size=2000
				if(Offset>256) Offset=256
				while(Size&&src)
					Size-=1
					var/image/I=image(icon='Misc.dmi',icon_state="Zenni4",pixel_y=rand(-Offset,Offset),pixel_x=rand(-Offset,Offset))
					A.underlays.Add(I)
					sleep(1)
obj/items/Nav_System
	icon='Misc2.dmi'
	icon_state="Radar"
	verb/Power_Switch()
		set category=null
		set src in usr
		if(equipped==0)
			usr.hasnav=1
			usr<<"<b>You turn on your navigation system.(Only works while in space)"
			equipped=1
		else
			usr.hasnav=0
			usr<<"<b>You turn off your navigation system"
			equipped=0
mob/var
	hasdrill=0

obj/items/Hand_Drill
	icon='Ki_Blaster.dmi'
	verb/Power_Switch()
		set category=null
		set src in usr
		if(equipped==0)
			usr.hasdrill=1
			usr<<"<b>You turn on your Hand Drill. This will enable more zenni obtained while digging."
			equipped=1
		else
			usr.hasdrill=0
			usr<<"<b>You turn off your Hand Drill."
			equipped=0

obj/items/Radar
	icon='Misc2.dmi'
	icon_state="Radar"
	SaveItem=1
	New()
		..()
	verb/Locate()
		set category=null
		if(!eactive) usr<<"Active Magnitude_Spheres not detected."
		for(var/obj/items/dbs/edbs/O) if(O.z==usr.z) if(eactive) usr<<"<font color=green>------------<br>Dragonball found at ([O.x],[O.y],[O.z])"
		for(var/mob/M) if(M.z==usr.z) for(var/obj/items/dbs/edbs/A in M.contents) if(eactive) usr<<"<font color=green>------------<br>Dragonball found at ([M.x],[M.y],[M.z])"
		//-----------------------------
		if(!nactive) usr<<"Active Magnitude_Spheres not detected."
		for(var/obj/items/dbs/ndbs/O) if(O.z==usr.z) if(nactive) usr<<"<font color=green>------------<br>Dragonball found at ([O.x],[O.y],[O.z])"
		for(var/mob/M) if(M.z==usr.z) for(var/obj/items/dbs/ndbs/A in M.contents) if(nactive) usr<<"<font color=green>------------<br>Dragonball found at ([M.x],[M.y],[M.z])"
mob/var/scouteron //if you do or do not hear scouter speak
mob/var/sword
mob/var/spacesuit=0
obj/items
	Scouter
		icon='Scouter.dmi'
		var/maxscan=500
		verb
			Scouter_Speak(msg as text)
				set category=null
				if(Noobs.Find(usr.key)) usr<<"<font size=5>LOLOLOLOLOLOLOLOLOLOLOLOLOLOLOLOLOLOLOL!!24"
				else for(var/mob/M) if(usr.scouteron&&M.scouteron&&M.dead==usr.dead) M<<"(Scouter)<[usr.SayColor]>[usr] says, '[msg]'"
			Equip()
				set category=null
				set src in usr
				if(!usr.scouteron)
					usr.scouteron=1

					usr<<"You put on the [src]."
					usr.overlays+=icon
					suffix="*Equipped*"
				else
					usr.scouteron=0
					usr<<"You take off the [src]."
					usr.overlays-=icon

					suffix=""
			Scan(mob/M in view(usr))
				set category=null
				var/accuracy
				if(M.BP<1000) accuracy=10
				else if(M.BP<10000) accuracy=100
				else if(M.BP<100000) accuracy=1000
				else if(M.BP<1000000) accuracy=10000
				else if(M.BP<10000000) accuracy=100000
				else accuracy=1000000
				if(usr.scouteron)
					if(M.BP<maxscan|Noobs.Find(usr.key))
						usr<<"<font color=green><br>-----<br>Scanning..."
						sleep(20)
						usr<<"<font color=green>Battle Power: [num2text((round(M.BP,accuracy)),20)]<br>-Scan Complete-"
						if(M.Race=="Saiyan") usr<<"<font color=green>Records show this [M.Race] was born with [M.FirstYearPower] Battle Power."
					else
						usr<<"<font color=green><br>-----<br>Scanning..."
						sleep(20)
						usr<<"<font color=green>..."
						sleep(20)
						if(M.Race=="Saiyan") usr<<"<font color=green>Records show this [M.Race] was born with [M.FirstYearPower] Battle Power."
						view(usr)<<"<font color=red>*[usr]'s scouter explodes!*"
						usr.scouteron=0
						usr.overlays-=icon
						suffix=""
						del(src)
				else usr<<"You must equip the scouter."
			Upgrade()
				set category=null
				set src in oview(1)
				if(usr.KO) return
				if((usr.techskill**3)*1000>maxscan)

					maxscan=(usr.techskill**3)*1000
					view(6)<<"[usr] upgrades the scouters max scan to [num2text((round(maxscan)),20)]"
				else usr<<"This is already beyond any of your machine skills."
			Scan_Planet()
				set category=null
				for(var/mob/M)
					var/accuracy
					if(M.BP<1000) accuracy=10
					else if(M.BP<10000) accuracy=100
					else if(M.BP<100000) accuracy=1000
					else if(M.BP<1000000) accuracy=10000
					else if(M.BP<10000000) accuracy=100000
					else accuracy=1000000
					if(usr.scouteron&&M.Player&&M.key!=usr.key&&M.BP>=100&&M.z==usr.z)
						if(M.BP<=maxscan) usr<<"<font color=green>[num2text((round(M.BP,accuracy)),20)] at ([M.x],[M.y])"
						else usr<<"<font color=green>Immeasurable BP at ([M.x],[M.y])"
	Sword
		icon='Sword_Trunks.dmi'
		desc="This two handed sword doubles attack power but halves how fast you can attack. It also sacrifices energy effectiveness for its melee fighting effectiveness."
		var/Power=3
		var/Speed=2
		verb/Equip()
			set category=null
			set src in usr
			for(var/obj/items/Sword/A in usr.contents) if(A!=src&&A.suffix=="*Equipped*")
				usr<<"You already have a sword equipped."
				return
			if(!suffix)
				suffix="*Equipped*"
				usr.Str*=Power

				usr.StrMod*=Power
				usr.orefire*=Speed
				usr.overlays+=icon
				usr<<"You put on the [src]."
				equipped=1
			else
				suffix=null
				usr.Str/=Power
				usr.StrMod/=Power
				usr.orefire/=Speed
				usr.overlays-=icon

				usr<<"You take off the [src]."
				equipped=0
	Wristband
		icon='Clothes_Wristband.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Turban
		icon='Clothes_Turban.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	TankTop
		icon='Clothes_TankTop.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	ShortSleeveShirt
		icon='Clothes_ShortSleeveShirt.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Shoes
		icon='Clothes_Shoes.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Sash
		icon='Clothes_Sash.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Pants
		icon='Clothes_Pants.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	NamekianScarf
		icon='Clothes_NamekianScarf.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	LongSleeveShirt
		icon='Clothes_LongSleeveShirt.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	GodSuit
		icon='Clothes_KaioSuit.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Jacket
		icon='Clothes_Jacket.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Headband
		icon='Clothes_Headband.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Gloves
		icon='Clothes_Gloves.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Energy_Drain_Gloves
		icon='Clothes_Gloves.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			for(var/obj/items/Energy_Drain_Gloves/A in usr.contents) if(A!=src&&A.suffix=="*Equipped*")
				usr<<"You already have one equipped."
				return
			if(equipped==0)
				equipped=1
				suffix="*Worn*"
				usr.overlays+=icon
				usr.restriction=10
				usr<<"You put on the [src]."
			else
				equipped=0
				if(suffix=="*Worn*")
					usr.restriction=1
				suffix=""
				usr.overlays-=icon
				usr<<"You take off the [src]."
	Energy_Drain_Boots
		icon='Clothes_Boots.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			for(var/obj/items/Energy_Drain_Boots/A in usr.contents) if(A!=src&&A.suffix=="*Equipped*")
				usr<<"You already have one equipped."
				return
			if(equipped==0)
				equipped=1
				suffix="*Worn*"
				usr.overlays+=icon
				usr.restriction=20
				usr<<"You put on the [src]."
			else
				equipped=0
				if(suffix=="*Worn*")
					usr.restriction=1
				suffix=""
				usr.overlays-=icon
				usr<<"You take off the [src]."
	Boots
		icon='Clothes_Boots.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Bandana
		icon='Clothes_Bandana.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Rebreather
		icon='Clothes_Bandana.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.spacesuit=1
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""
				usr.spacesuit=0
				usr.overlays-=icon
				usr<<"You take off the [src]."
	Belt
		icon='Clothes_Belt.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Cape
		icon='Clothes_Cape.dmi'
		NotSavable=1
		verb
			Equip()
				set category=null
				set src in usr
				if(equipped==0)
					equipped=1

					suffix="*Equipped*"
					usr.overlays+=icon
					usr<<"You put on the [src]."
				else
					equipped=0
					suffix=""

					usr.overlays-=icon
					usr<<"You take off the [src]."
	Gi_Bottom
		icon='Clothes_GiBottom.dmi'
		NotSavable=1
		verb
			Equip()
				set category=null
				set src in usr
				if(equipped==0)
					equipped=1

					suffix="*Equipped*"
					usr.overlays+=icon
					usr<<"You put on the [src]."
				else
					equipped=0
					suffix=""

					usr.overlays-=icon
					usr<<"You take off the [src]."
	Gi_Top
		icon='Clothes_GiTop.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Nocci_Suit
		icon='Red cool Custom Suit(edited).dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
				usr<<"You take off the [src]."
	Hood
		icon='Clothes_Hood.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	WaistRobe
		icon='Clothes_WaisRobe.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	Shades
		icon='Clothing_Shades.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	RedMask
		icon='Clothing_WhiteandRedMask.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	EyePatch
		icon='EyePatchL.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	Energy_Boost_EyePatch
		icon='EyePatchL.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr.RecordBP*=2
				usr.BP_Unleechable=1
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""
				usr.RecordBP/=2
				usr.BP_Unleechable=1
				usr.overlays-=icon
			usr<<"You take off the [src]."
	EyePatch1
		name="EyePatch"
		icon='EyePatchR.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)
				equipped=1

				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	YellowSuit
		icon='Yellow suit.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)

				equipped=1
				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	BlueSuit
		icon='Blue suit.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)

				equipped=1
				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."
	GoldSuit
		icon='Guild Armor Gold.dmi'
		NotSavable=1
		verb/Equip()
			set category=null
			set src in usr
			if(equipped==0)

				equipped=1
				suffix="*Equipped*"
				usr.overlays+=icon
				usr<<"You put on the [src]."
			else
				equipped=0
				suffix=""

				usr.overlays-=icon
			usr<<"You take off the [src]."





mob/var/Senzu
obj/items/Senzu
	icon='Senzu.dmi'
	name="Senzu"
	var/Increase=4
	var/division=1
	New()
		..()
		pixel_x+=rand(-16,16)
		pixel_y+=rand(-16,16)
	verb
		Eat()
			set category=null
			if(!usr.KO)
				usr.icon=usr.oicon
				while(prob(95)) usr.Zenkai()
				usr.Senzu+=Increase
				usr<<"You eat a Senzu Bean"
				del(src)
			else usr<<"You cant eat a Senzu while unconscious"
		Throw(mob/M in oview(usr))
			set category=null
			view(usr)<<"[usr] throws a Senzu to [M]"
			missile('Senzu.dmi',usr,M)
			sleep(2)
			view(usr)<<"[M] catches the Senzu"
			Move(M)
		Use_on(mob/M in oview(1))
			set category=null
			if(M.KO)
				view(usr)<<"[usr] gives a Senzu to [M]"
				M.icon_state=""
				M.icon=M.oicon
				M.Un_KO()
				while(prob(95)) M.Zenkai()
				M.Senzu+=Increase
				del(src)
			else usr<<"You can only use this on an unconscious person."
		Split()
			set category=null
			view(usr)<<"[usr] Splits a senzu in half"
			var/amount=2
			while(amount)
				var/obj/items/Senzu/A=new/obj/items/Senzu
				A.division=division*2
				A.Increase=Increase*0.5
				A.name="1/[A.division] Senzu"
				usr.contents+=A
				amount-=1
			del(src)
		Plant()
			set category=null
			loc=locate(usr.x,usr.y,usr.z)
			view(src)<<"[usr] Plants a senzu bean in the ground..."
			while(x&&y&&z)
				sleep(100)
				if(prob(0.1))
					var/blarg=name
					division*=0.5
					Increase*=2
					if(division>1) name="1/[division] Senzu"
					else
						icon='Senzu.dmi'
						name="Senzu"
					view(src)<<"The [blarg] grows into a [name]..."