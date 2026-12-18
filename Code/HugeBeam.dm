//Blaster Shell
mob/var/hasbustershell
obj/KiAttacks/BusterShell
	icon='deathball.dmi'
	icon_state="small"
	verb/Description()
		set category=null
		usr<<"A fairly strong attack."
	Click()
		set category="Skills"
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=4&&!usr.blasting)
				usr.blasting=1
				kixp+=16*usr.Cblastpower
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.032*usr.kimanipmod)
				usr.Ki-=4+usr.Cblastpower
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				sleep((usr.refire*usr.Cblastpower)*2)
				var/balls=0
				while(balls<4)
					balls+=1
					var/obj/A=new/obj/attack/blast/
					spawn(usr.Pow+(kilevel/10)) if(A) del(A)
					A.icon=usr.DEATHBALLICON
					A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
					A.icon_state="[balls]"
					A.dir=usr.dir
					A.mega=1
					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,A.dir)
					A.density=1
					A.Pow=(usr.Pow+(kilevel/10))*16*usr.Cblastpower
					A.BP=usr.BP
					A.KiSetting=usr.KiSet
					A.owner=usr
					A.ownkey=usr.displaykey
					spawn A.BusterShell()
					A.density=0
					spawn walk(A,usr.dir,2)
					A.density=1
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0
obj/proc/BusterShell()
	while(src)
		if(dir==NORTH|dir==SOUTH)
			x+=1
			sleep(1)
			x-=1
		else
			y+=1
			sleep(1)
			y-=1
		sleep(1)

obj/KiAttacks/Relentless_Barrage
	icon='deathball.dmi'
	icon_state="small"
	verb/Description()
		set category=null
		usr<<"A fairly strong attack that fires 900 shots very fast, becoming stronger than most Ki blast techniques.."
	Click()
		set category="Skills"
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=4&&!usr.blasting)
				usr.blasting=1
				kixp+=16*usr.Cblastpower
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=25
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.Ki-=80+usr.Cblastpower
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				sleep((usr.refire*usr.Cblastpower)*2)
				var/balls=0
				while(balls<9)
					balls+=1
					var/obj/A=new/obj/attack/blast/
					spawn(usr.Pow+(kilevel/10)) if(A) del(A)
					A.icon=usr.DEATHBALLICON
					A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
					A.dir=usr.dir
					A.mega=1
					usr.kimanip+=(0.05*usr.kimanipmod*balls)
					A.loc=locate(usr.x,usr.y,usr.z)
					step(A,A.dir)
					A.density=1
					A.Pow=(usr.Pow+(kilevel/10))*16*usr.Cblastpower
					A.BP=usr.BP
					A.KiSetting=usr.KiSet
					A.owner=usr
					A.ownkey=usr.displaykey
					spawn A.BusterShell()
					A.density=0
					spawn walk(A,usr.dir,2)
					A.density=1
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0
//Death Ball
mob/var/hasdeathball
mob/var/DEATHBALLICON='deathball.dmi'
obj/KiAttacks/DeathBall
	icon='deathball.dmi'
	icon_state="small"
	verb/Description()
		set category=null
		usr<<"CACACACACACACA"
	Click()
		set category="Skills"
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=4&&!usr.blasting)
				usr.blasting=1
				kixp+=16*usr.Cblastpower
				if(!firstfire)
					firstfire=1
					kinxt=usr.kinxt
				while(kixp>=kinxt)
					kixp-=kinxt
					kilevel+=1
					kinxt+=usr.kinxtadd
					usr.Learn_Attack()
					usr<<"<font color=yellow>[src] level +1"
				suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
				usr.kimanip+=(0.032*usr.kimanipmod)
				usr.Ki-=4+usr.Cblastpower
				var/bicon=usr.bursticon
				bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
				var/image/I=image(icon=bicon,icon_state=usr.burststate)
				usr.overlays+=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				spawn(50) usr.overlays-=I
				sleep((usr.refire*usr.Cblastpower)*2)
				var/obj/A=new/obj/attack/blast/
				A.icon=usr.DEATHBALLICON
				A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
				spawn(usr.Pow+(kilevel/10)) if(A) del(A)
				step(A,usr.dir)
				A.density=1
				A.Pow=(usr.Pow+(kilevel/10))*16*usr.Cblastpower
				A.BP=usr.BP
				A.dir=usr.dir
				A.KiSetting=usr.KiSet
				A.owner=usr
				A.ownkey=usr.displaykey
				walk(A,usr.dir,2)
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.Blast_Gain()
				usr.blasting=0

