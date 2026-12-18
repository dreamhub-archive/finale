obj/KiAttacks/BusterBarrage
	icon='28.dmi'
	icon_state="28"
	var/POWER=5
	var/REFIRE=1 //Half that for legendaries.
	var/DEFAULTUNDERLAY='Brolly1.dmi'
	var/USEDUNDERLAY
	verb/Description()
		set category=null
		usr<<"You can just click this and balls of ki will start flying randomly in all directions, its got average power and average drain"
	Click()
		set category="Skills"
		if(!usr.med&&!usr.train)
			if(!usr.KO&&usr.Ki>=1)
				if(!usr.blasting)
					usr.blasting=1
					USEDUNDERLAY=DEFAULTUNDERLAY
					USEDUNDERLAY+=rgb(usr.blastR,usr.blastG,usr.blastB)
					usr.overlays+=USEDUNDERLAY
					spawn while(usr.blasting)
						if(usr.Ki>=1&&!usr.KO&&!usr.med&&!usr.train)
							usr.Ki-=1
							sleep(usr.refire/2*REFIRE)
							var/obj/A=new/obj/attack/blast/
							A.icon='28.dmi'
							A.icon_state="28"
							A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
							A.Pow=((usr.Pow*POWER)+(kilevel/5))
							A.BP=usr.BP
							A.owner=usr
							A.ownkey=usr.displaykey
							A.loc=locate(usr.x,usr.y,usr.z)
							spawn(3) if(A)
								A.x+=rand(-1,1)
								A.y+=rand(-1,1)
							A.KiSetting=usr.KiSet
							var/dir=rand(1,8)
							if(dir==1) A.dir=NORTH
							if(dir==2) A.dir=SOUTH
							if(dir==3) A.dir=EAST
							if(dir==4) A.dir=WEST
							if(dir==5) A.dir=NORTHWEST
							if(dir==6) A.dir=NORTHEAST
							if(dir==7) A.dir=SOUTHWEST
							if(dir==8) A.dir=SOUTHEAST
							walk(A,A.dir,rand(1,2))
							spawn(3) if(A) A.density=1
							spawn(usr.Pow+(kilevel/10)) if(A) del(A)
							var/obj/B=new/obj/attack/blast/
							B.icon='28.dmi'
							B.icon_state="28"
							B.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
							B.Pow=((usr.Pow*POWER)+(kilevel/5))
							B.BP=usr.BP
							B.owner=usr
							B.ownkey=usr.displaykey
							dir=rand(1,8)
							if(dir==1) B.dir=NORTH
							if(dir==2) B.dir=SOUTH
							if(dir==3) B.dir=EAST
							if(dir==4) B.dir=WEST
							if(dir==5) B.dir=NORTHWEST
							if(dir==6) B.dir=NORTHEAST
							if(dir==7) B.dir=SOUTHWEST
							if(dir==8) B.dir=SOUTHEAST
							B.loc=locate(usr.x,usr.y,usr.z)
							spawn(3) if(B)
								B.x+=rand(-1,1)
								B.y+=rand(-1,1)
							B.KiSetting=usr.KiSet
							B.dir=rand(1,8)
							walk(B,B.dir,rand(1,2))
							spawn(3) if(B) B.density=1
							spawn(usr.Pow+(kilevel/10)) if(B) del(B)
							usr.Blast_Gain()
							usr.kimanip+=(0.005*usr.kimanipmod)
							kixp+=5
							if(!firstfire)
								usr<<"<font size=1>Press it a to stop firing."
								firstfire=1
								kinxt=usr.kinxt
							while(kixp>=kinxt)
								kixp-=kinxt
								kilevel+=1
								kinxt+=usr.kinxtadd
								usr.Learn_Attack()
								usr<<"<b><font size=1><font color=yellow>[src] level +1"
							suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
						else
							usr.overlays-=USEDUNDERLAY
							usr.blasting=0
				else
					usr.overlays-=USEDUNDERLAY
					usr.blasting=0
