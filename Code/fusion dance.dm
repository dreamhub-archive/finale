mob
	proc
		fusionfollow()
			for(var/mob/M in world)
				if(src.follow == usr.name)
					src.loc = usr.loc
					usr.dir=src.dir
					sleep(1)
					src.fusionfollow()
				else
					..()

mob/var
	FusionPower=0
obj/Fusion_dance/verb/Fusion_Dance()
	set category="Skills"
	var/mob/M=input("Who?") as null|mob in oview(1)
	if(!M) return
	if(M==usr) return
	if(M.Nfuse>=2) usr<<"They have already fused too many times."
	switch(input(M,"[usr] wishes to do the fusion Dance with you, you will receive the offerer's power.", "", text) in list ("No", "Yes",))
		if("Yes")
			if(usr.dfused==0)
				view(9)<<"<font color=yellow>[usr] fuses with [M]!"
				var/fusename = input("What is your name, Fused Warrior?") as text
				usr.oldname=usr.name
				M.oldname=M.name
				usr.name=fusename
				M.name=fusename
				usr.tpower=usr.RecordBP
				M.tpower=M.RecordBP
				M.FusionPower=(M.RecordBP+usr.RecordBP)*1.5
				M.RecordBP+=5000 //+5'000 bp...
				M.RecordBP=M.FusionPower
				usr.RecordBP+=5000 //+5'000 bp...
				usr.RecordBP=M.FusionPower
				M.dfused+=1
				M.overlays-=M.hair
				M.overlays+=usr.hair
				usr.dfused+=1
				var/STR=M.Str
				var/END=M.End
				var/POW=M.Pow
				var/RES=M.Res
				var/SPD=M.Spd
				var/OFF=M.Offense
				var/DEF=M.Defense
				if(usr.Str>M.Str)
					M.Str=usr.Str
				if(usr.End>M.End)
					M.End=usr.End
				if(usr.Pow>M.Pow)
					M.Pow=usr.Pow
				if(usr.Spd>M.Spd)
					M.Spd=usr.Spd
				if(usr.Res>M.Res)
					M.Res=usr.Res
				if(usr.Offense>M.Offense)
					M.Offense=usr.Offense
				if(usr.Defense>M.Defense)
					M.Defense=usr.Defense
				usr.fusionfollow()
				M.invisibility = 1
				usr.density=0
				M.loc=locate(usr.x,usr.y,usr.z)
				M.fusionfollow()
				usr.follow = usr.name
				sleep(12000)
				usr.move=1
				usr.invisibility = 0
				usr.density=1
				usr.follow=0
				M.Str=STR
				M.End=END
				M.Spd=SPD
				M.Res=RES
				M.Pow=POW
				M.Offense=OFF
				M.Defense=DEF
				M.name=M.oldname
				M.FusionPower=0
				usr.name=usr.oldname
				M.overlays-=usr.hair
				M.overlays+=M.hair
				usr.RecordBP=usr.tpower
				M.RecordBP=M.tpower
				usr.dfused=0
				M.dfused=0
				view(9)<<"<font color=yellow>[usr] unfuses with [M]!"
			else usr<<"You cannot fuse with the same person twice."

obj/Mate1/verb/Breed()
	set category="Skills"
	var/mob/M=input("Who?") as null|mob in oview(1)
	if(!M) return
	if(M==usr) return
	if(M.Race=="Ramek"|M.Race=="Ancient Ramek"|M.Race=="New Ramek") return
	if(usr.pgender=="Male"&&M.pgender=="Male") return
	for(var/obj/Contact/A in usr.contents) if(A.name=="[M.name] ([M.displaykey])")
		if(A.familiarity<=299&&A.relation=="Love")
			usr<<"You cannot breed with them, you don't know them enough!(300 familiarity And relation set to Love)"
			return
	for(var/obj/Contact/A in M.contents) if(A.name=="[usr.name] ([usr.displaykey])")
		if(A.familiarity<=299&&A.relation=="Love")
			usr<<"You cannot breed with them, they don't know you enough!(300 familiarity And relation set to Love)"
			return
	switch(input(M,"[usr] wishes to breed with you, you will produce a chid if anyone creates a Half-Breed(Hybrid/Second Generation) while you are on.", "", text) in list ("No", "Yes",))
		if("Yes")
			view(9)<<"<font color=yellow>[usr] breeds with [M]!"
			sleep(10)
			if(M.pgender=="Female"&&usr.pgender=="Male")
				M.Pregnant=1
				M.Husband="[usr]"
				M.Husband_Race="[usr.Race]"
				M.Husband_BP=usr.RecordBP/4
				if(M.Husband_BP>=10000)
					M.Husband_BP=10000
				view(9)<<"<font color=red><b>[usr] impregnated [M]!"
			else if(usr.pgender=="Female"&&M.pgender=="Male")
				usr.Pregnant=1
				usr.Husband="[M]"
				usr.Husband_Race="[M.Race]"
				usr.Husband_BP=M.RecordBP/4
				if(usr.Husband_BP>=10000)
					usr.Husband_BP=10000
				view(9)<<"<font color=red><b>[M] impregnated [usr]!"
			else if(usr.pgender=="Female"&&M.pgender=="Female")
				usr.Pregnant=1
				M.Pregnant=1
				usr.Husband="[M]"
				usr.Husband_Race="[M.Race]"
				usr.Husband_BP=M.RecordBP/4
				M.Husband="[usr]"
				M.Husband_Race="[usr.Race]"
				M.Husband_BP=usr.RecordBP/4
				if(usr.Husband_BP>=10000)
					usr.Husband_BP=10000
				if(M.Husband_BP>=10000)
					M.Husband_BP=10000
				view(9)<<"<font color=red><b>[M] and [usr] have found out how to get pregnant while having lesbian sex!!"

obj/Mate2/verb/Lay_Egg()
	set name = "Breed"
	set category="Skills"
	view(9)<<"<font color=yellow>[usr] lays an egg!"
	sleep(10)
	var/mob/Z = new /mob/Egg/
	Z.loc=locate(src.x,src.y,src.z)
	Z.name="[usr.name]'s Egg"
	Z.Parent="[src.name]"
	Z.Father_BP=usr.RecordBP/4
	if(Z.Father_BP>=10000)
		Z.Father_BP=10000

mob/var
	Egg=0
	Husband=""
	Father=""
	Father_BP=0