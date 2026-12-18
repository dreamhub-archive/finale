mob/var
	asc=0
	ascat
	//---------------
	snj=0
	snjat=1000000
	snjmult=10
	//----------------
	legendary=0

	hasssj=0
	rssj=0
	urssj=0
	lssj=0
	restssjat=150000
	unrestssjat=70000000
	lssjat=232000000
	restssjmult=1.25
	unrestssjmult=2
	lssjmult=2
	restssjmod=1
	unrestssjmod=1.5
	lssjmod=2
	restssjdrain=100
	restssjadd=30000000
	unrestssjadd=50000000
	unrestssjdrain=200
	lssjdrain=1000
	lssjadd=80000000
	ssj=0
	ssjat=1000000
	ssjadd=10000000
	ssjmult=1.25
	ssjdrain=150
	ssjmod=1
	ultrassjat=120000000
	ultrassjmult=1.2
	ultrassjadd=25000000
	ultrassjdrain=100
	firsttime=0
	trans=0
	hastrans=0
	hastrans2=0

	hasssj2=0
	haslssj=0
	ssj2=0
	ssj2at=200000000
	ssj2add=50000000
	ssj2mult=1.5
	ssj2drain=150
	ssj2permdrain=200
	ssj2mod=1

	ssj3able=0
	ssj3hitreq=5000
	ssj3=0
	ssj3at=400000000
	ssj3mult=1.75
	ssj3drain=100
	ssj3permdrain=100
	ssj3mod=1
	//---------------
	//Based on Frieza...
	f2=0
	f2at=1000
	f2mult=417000

	f3=0
	f3at=3000
	f3mult=1941700

	f4=0
	f4at=15000
	f4mult=4935870
	//----------------
	cell2at=10000000
	cell2=0
	cell2mult=3

	cell3at=40000000
	cell3=0
	cell3mult=2

	cell4=0
	cell4mult=1.5 //this is the only temp form, others are perm.
	cell4drain=200
//-----------------------------------------------------------------------
mob/proc/Revert()
	if(Race=="Bio-Android")
		if(ssj)
			ssj=0
			icon='Bio Android 3.dmi'
			RecordBP/=cell4mult
			usr<<"You regress to your original form."
	if(Race=="Alien(Random)"||Race=="Alien (Random)"||Race=="Alien"||Race=="Torndat")
		if(ssj)
			ssj=0
			RecordBP/=2
			Str/=2
			Spd/=2
			End/=2
			Res/=2
			Offense/=2
			Defense/=2
			Pow/=2
			usr<<"You regress to your original form."
	if(Race=="Changeling"||Race=="Half-Breed"&&ChangieType)
		if(Class=="King Kold Type")
			if(f2)
				icon=oicon
				f2=0
				RecordBP/=1.6
				BPMod/=1.5
				absorbadd-=f2mult
			if(f3)
				icon=oicon
				f3=0
				RecordBP/=1.9
				BPMod/=1.5
				absorbadd-=f3mult
		else
			if(f2)
				icon=oicon
				f2=0
				RecordBP/=1.1
				BPMod/=1.1
				absorbadd-=f2mult
			if(f3)
				icon='BaseCooler.dmi'
				f3=0
				f2=1
				RecordBP/=1.1
				BPMod/=1.1
				absorbadd-=f3mult
			if(f4)
				icon='Changeling Form 3.dmi'
				if(Class=="Koola Type") icon='Cooler Form 4.dmi'
				f4=0
				f3=1
				RecordBP/=1.3
				BPMod/=1.1
				absorbadd-=f4mult
	else
		if(ssj==1)
			RecordBP/=ssjmult
			BPMod/=ssjmult
		else if(lssj==1)
			RecordBP/=restssjmult
			BPMod/=restssjmult
		else if(lssj==2)
			RecordBP/=restssjmult
			RecordBP/=unrestssjmult
			BPMod/=restssjmult
			BPMod/=unrestssjmult
		else if(lssj==3)
			RecordBP/=restssjmult
			RecordBP/=unrestssjmult
			RecordBP/=lssjmult
			BPMod/=restssjmult
			BPMod/=unrestssjmult
			BPMod/=lssjmult
		else if(ssj==1.5)
			RecordBP/=ssjmult
			RecordBP/=ultrassjmult
			BPMod/=ssjmult
			BPMod/=ultrassjmult
			Spd*=2
			Str/=2
			End/=1.5
		else if(ssj==2)
			RecordBP/=ssjmult
			if(Class=="Elite")
				RecordBP/=ultrassjmult
			RecordBP/=ssj2mult
			BPMod/=ssjmult
			if(Class=="Elite")
				BPMod/=ultrassjmult
			BPMod/=ssj2mult
		else if(ssj==3)
			RecordBP/=ssjmult
			if(Class=="Elite")
				RecordBP/=ultrassjmult
			RecordBP/=ssj2mult
			RecordBP/=ssj3mult
			BPMod/=ssjmult
			if(Class=="Elite")
				BPMod/=ultrassjmult
			BPMod/=ssj2mult
			BPMod/=ssj3mult
		if(ssj==4)
			KiRegen*=10
			Spd/=1.5 //SSj4 increases running speed but decreases offense and defense.
			SpdMod/=1.5
			Offense*=1.5
			OffenseMod*=1.5
			Defense*=1.5
			DefenseMod*=1.5
			RecordBP/=ssj4mult
			RecordBP-=60000000
			BPMod/=ssj4mult
		absorbadd=0
		ssj=0
		lssj=0
		trans=0
		overlays-='SSj Aura.dmi'
		overlays-='Elec.dmi'
		overlays-='Electric_Blue.dmi'
		overlays-=ssjhair
		overlays-=ussjhair
		overlays-=ssjfphair
		overlays-=ssj2hair
		overlays-=ssj3hair
		overlays-=ssj4hair
		overlays-='Electric_Yellow.dmi'
		overlays-='SSj Aura.dmi'
		overlays-='Elec.dmi'
		overlays-='Electric_Red.dmi'
		overlays-='Electric_Red.dmi'
		overlays-='Electric_Blue.dmi'
		overlays-='SSj4_Body.dmi'
		overlays-=ssjhair
		overlays-=ussjhair
		overlays-=ssjfphair
		overlays-=ssj2hair
		overlays-=ssj3hair
		overlays-=ssj4hair
		overlays-=hair
		overlays-=hair
		overlays-=hair
		overlays-=hair
		overlays-=hair
		overlays-=truehair
		overlays-=truehair
		overlays-=hair
		overlays-=hair
		overlays-=hair
		overlays+=hair
		spawn(50) overlays-=ssjhair
mob/proc/Cell4()
	if(!ssj&&Race=="Bio-Android"&&cell3==1)
		ssj=1
		overlays+='SNj Elec.dmi'
		icon='Bio Android 4.dmi'
		RecordBP*=cell4mult
		BP_Unleechable=1
		for(var/mob/M in oview(10))
			if(!M.ftransinfluence)
				M.BPMod+=1.5
				M.ftransinfluence=1
mob/proc/Alien_Trans_2()
	if(!ssj&&Race=="Alien"&&AlienT==1||!ssj&&Race=="Alien(Random)"&&AlienT==1||!ssj&&Race=="Alien (Random)"&&AlienT==1||!ssj&&Race=="Torndat"&&AlienT==1)
		ssj=1
		overlays+='SNj Elec.dmi'
		RecordBP*=2
		Pow*=2
		Str*=2
		End*=2
		Res*=2
		Spd*=2
		Offense*=2
		Defense*=2
		BP_Unleechable=1
		for(var/mob/M in oview(10))
			if(!M.stransinfluence)
				M.BPMod+=1.5
				M.stransinfluence=1
mob/proc/Super_Saiyan_Stats()
	firsttime+=1
	var/amount=2
	while(amount)
		amount-=1
		var/chance=rand(1,7)
		if(chance==1) Str+=500*StrMod
		if(chance==2) End+=500*EndMod
		if(chance==3) Pow+=500*PowMod
		if(chance==4) Res+=500*ResMod
		if(chance==5) Spd+=500*SpdMod
		if(chance==6) Offense+=500*OffenseMod
		if(chance==7) Defense+=500*DefenseMod
		BLASTSTATE="[rand(1,36)]"
		CBLASTSTATE="[rand(1,36)]"
mob/proc/Quake()
	var/duration=30
	if(client) while(duration)
		duration-=1
		for(var/mob/M in view(src))
			if(M.client)
				M.client.pixel_x=rand(-8,8)
				M.client.pixel_y=rand(-8,8)
			if(!duration) if(M.client)
				M.client.pixel_x=0
				M.client.pixel_y=0
		sleep(1)
mob/var/tmp/transing
mob/proc/Full_Power()
	if(!transing)
		transing=1
		if(ssjdrain<180)
			move=0
			dir=SOUTH
			if(!firsttime) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			spawn if(src)
				overlays-=hair
				overlays+=truehair
				sleep(rand(3,10))
				overlays-=truehair
				overlays+=hair
				sleep(rand(3,10))
				overlays-=hair
				overlays+=truehair
				sleep(rand(3,10))
				overlays-=truehair
				overlays+=hair
				for(var/turf/T in view(src))
					if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
					if(prob(5)) spawn(rand(10,150)) T.overlays+='DelayedElectricBlue.dmi'
					else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(100,200)) T.overlays-='Electric_Blue.dmi'
					spawn(rand(100,200)) T.overlays-='DelayedElectricBlue.dmi'
					spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
				spawn EliteGroundGrind()
				var/kiamount=8
				while(kiamount)
					sleep(1)
					var/obj/attack/A=new/obj/attack/blast
					A.icon='36.dmi'
					A.icon_state="36"
					A.icon+=rgb(50,200,200)
					A.loc=locate(x,y,z)
					A.dir=kiamount
					A.BP=BP
					A.Pow=Pow
					spawn(rand(10,50)) if(A) new/obj/BigCrater(locate(A.x,A.y,A.z))
					spawn(200) if(A) del(A)
					spawn walk(A,A.dir,2)
					if(prob(80)&&!kiamount) kiamount=8
					kiamount-=1
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=8
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			spawn Quake()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam.dmi'
				if(amount==8) spawn walk(A,NORTH,2)
				if(amount==7) spawn walk(A,SOUTH,2)
				if(amount==6) spawn walk(A,EAST,2)
				if(amount==5) spawn walk(A,WEST,2)
				if(amount==4) spawn walk(A,NORTHWEST,2)
				if(amount==3) spawn walk(A,NORTHEAST,2)
				if(amount==2) spawn walk(A,SOUTHWEST,2)
				if(amount==1) spawn walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			var/image/Y=image(icon='Craters.dmi',icon_state="small crater")
			spawn for(var/turf/T in view(src)) if(prob(5))
				spawn(rand(1,50)) T.overlays+=Y
				spawn(rand(100,150)) T.overlays-=Y
		trans=1
		hastrans=1
		overlays-='SSj Aura.dmi'
		view(src)<<"<font color=green>*A great wave of power emanates from [src] as they unleash there full power!*"
		if(ssjdrain<200) Quake()
		spawn if(ssjdrain<250) Quake()
		sleep((300/ssjdrain)*10)
		view(src)<<"<font color=green>*[src]'s hair stands on end and turns grows!*"
		overlays-=hair
		overlays-=hair
		overlays+=truehair
		ssj=1
		RecordBP*=ssjmult
		BPMod*=ssjmult
		absorbadd+=ssjadd
		for(var/mob/M in oview(10))
			if(!M.transinfluence)
				M.BPMod+=2
				M.transinfluence=1
		transing=0
mob/proc/True_Full_Power()
	if(!transing)
		transing=1
		if(ssj2drain<200)
			move=0
			dir=SOUTH
			if(firsttime==1) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			for(var/turf/T in view(src))
				if(prob(10)) spawn(rand(10,150)) T.overlays+='Electric_Red.dmi'
				else if(prob(10)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
				else if(prob(30)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
				spawn(rand(200,400)) T.overlays-='Electric_Red.dmi'
				spawn(rand(200,400)) T.overlays-='SSj Lightning.dmi'
				spawn(rand(200,400)) T.overlays-='Rising Rocks.dmi'
			spawn(rand(40,60)) for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=16
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			Quake()
			Quake()
			spawn Quake()
			spawn SSj2GroundGrind()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam2.dmi'
				if(amount==8) spawn(rand(1,50)) walk(A,NORTH,2)
				if(amount==7) spawn(rand(1,50)) walk(A,SOUTH,2)
				if(amount==6) spawn(rand(1,50)) walk(A,EAST,2)
				if(amount==5) spawn(rand(1,50)) walk(A,WEST,2)
				if(amount==4) spawn(rand(1,50)) walk(A,NORTHWEST,2)
				if(amount==3) spawn(rand(1,50)) walk(A,NORTHEAST,2)
				if(amount==2) spawn(rand(1,50)) walk(A,SOUTHWEST,2)
				if(amount==1) spawn(rand(1,50)) walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			spawn for(var/turf/T in view(src)) spawn(rand(1,50)) if(prob(1)) new/obj/BigCrater(locate(T.x,T.y,T.z))
			trans=2
			if(!hastrans2) ssj2at/=2
			hastrans2=1
			overlays-='Electric_Red.dmi'
			overlays+='Electric_Red.dmi'
			view(6)<<"<font color=green>*A great wave of power emanates from [usr] as they uneleash there true power!!!*"
			spawn if(ssj2drain<250) Quake()
			sleep((300/ssj2drain)*10)
			view(6)<<"<font color=green>*Red sparks begin to burst around [usr]!*"
			overlays-=hair
			overlays-=hair
			ssj=2
			overlays+=truehair
			RecordBP*=ssj2mult
			BPMod*=ssj2mult
			absorbadd+=ssj2add
			for(var/mob/M in oview(10))
				if(!M.stransinfluence)
					M.BPMod+=1.5
					M.stransinfluence=1
		transing=0
mob/proc/SSj()
	if(!transing)
		transing=1
		if(ssjdrain<180)
			move=0
			dir=SOUTH
			if(!firsttime) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			spawn if(src)
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
				sleep(rand(3,10))
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
			if(elite)
				for(var/turf/T in view(src))
					if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
					if(prob(5)) spawn(rand(10,150)) T.overlays+='DelayedElectricBlue.dmi'
					else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(100,200)) T.overlays-='Electric_Blue.dmi'
					spawn(rand(100,200)) T.overlays-='DelayedElectricBlue.dmi'
					spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
				spawn EliteGroundGrind()
				var/kiamount=8
				while(kiamount)
					sleep(1)
					var/obj/attack/A=new/obj/attack/blast
					A.icon='36.dmi'
					A.icon_state="36"
					A.icon+=rgb(50,200,200)
					A.loc=locate(x,y,z)
					A.dir=kiamount
					A.BP=BP
					A.Pow=Pow
					spawn(rand(10,50)) if(A) new/obj/BigCrater(locate(A.x,A.y,A.z))
					spawn(200) if(A) del(A)
					spawn walk(A,A.dir,2)
					if(prob(80)&&!kiamount) kiamount=8
					kiamount-=1
			else
				for(var/turf/T in view(src))
					if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Yellow.dmi'
					else if(prob(5)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
					else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(100,200)) T.overlays-='Electric_Yellow.dmi'
					spawn(rand(100,200)) T.overlays-='SSj Lightning.dmi'
					spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=8
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			spawn Quake()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam.dmi'
				if(amount==8) spawn walk(A,NORTH,2)
				if(amount==7) spawn walk(A,SOUTH,2)
				if(amount==6) spawn walk(A,EAST,2)
				if(amount==5) spawn walk(A,WEST,2)
				if(amount==4) spawn walk(A,NORTHWEST,2)
				if(amount==3) spawn walk(A,NORTHEAST,2)
				if(amount==2) spawn walk(A,SOUTHWEST,2)
				if(amount==1) spawn walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			var/image/Y=image(icon='Craters.dmi',icon_state="small crater")
			spawn for(var/turf/T in view(src)) if(prob(5))
				spawn(rand(1,50)) T.overlays+=Y
				spawn(rand(100,150)) T.overlays-=Y
		if(!ssj&&!Apeshit)
			if(!hasssj)
				if(elite&&Race=="Saiyan")
					RecordBP*=1.5
				else
					RecordBP*=1.2
			ssj=1
			hasssj=1
			overlays-='SSj Aura.dmi'
			overlays+='SSj Aura.dmi'
			view(src)<<"<font color=yellow>*A great wave of power emanates from [src] as a yellow aura bursts around them!*"
			if(ssjdrain<200) Quake()
			spawn if(ssjdrain<250) Quake()
			sleep((300/(ssjdrain+1))*10)
			view(src)<<"<font color=yellow>*[src]'s hair stands on end and turns yellow!*"
			overlays-=hair
			overlays-=hair
			if(legendary) overlays+=ussjhair
			else if(ssjdrain>=300) overlays+=ssjfphair
			else overlays+=ssjhair
			RecordBP*=ssjmult
			BPMod*=ssjmult
			absorbadd+=ssjadd
			for(var/mob/M in oview(10))
				if(!M.transinfluence)
					M.BPMod+=2
					M.transinfluence=1
		transing=0
mob/proc/Ultra_SSj()
	if(!transing)
		transing=1
		if(ultrassjdrain<180)
			move=0
			dir=SOUTH
			if(firsttime==1) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			spawn if(src)
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
				sleep(rand(3,10))
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
			if(elite)
				for(var/turf/T in view(src))
					if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
					if(prob(5)) spawn(rand(10,150)) T.overlays+='DelayedElectricBlue.dmi'
					else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(100,200)) T.overlays-='Electric_Blue.dmi'
					spawn(rand(100,200)) T.overlays-='DelayedElectricBlue.dmi'
					spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
				spawn EliteGroundGrind()
				var/kiamount=8
				while(kiamount)
					sleep(1)
					var/obj/attack/A=new/obj/attack/blast
					A.icon='36.dmi'
					A.icon_state="36"
					A.icon+=rgb(50,200,200)
					A.loc=locate(x,y,z)
					A.dir=kiamount
					A.BP=BP
					A.Pow=Pow
					spawn(rand(10,50)) if(A) new/obj/BigCrater(locate(A.x,A.y,A.z))
					spawn(200) if(A) del(A)
					spawn walk(A,A.dir,2)
					if(prob(80)&&!kiamount) kiamount=8
					kiamount-=1
			else
				for(var/turf/T in view(src))
					if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Yellow.dmi'
					else if(prob(5)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
					else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(100,200)) T.overlays-='Electric_Yellow.dmi'
					spawn(rand(100,200)) T.overlays-='SSj Lightning.dmi'
					spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=8
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			spawn Quake()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam.dmi'
				if(amount==8) spawn walk(A,NORTH,2)
				if(amount==7) spawn walk(A,SOUTH,2)
				if(amount==6) spawn walk(A,EAST,2)
				if(amount==5) spawn walk(A,WEST,2)
				if(amount==4) spawn walk(A,NORTHWEST,2)
				if(amount==3) spawn walk(A,NORTHEAST,2)
				if(amount==2) spawn walk(A,SOUTHWEST,2)
				if(amount==1) spawn walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			var/image/Y=image(icon='Craters.dmi',icon_state="small crater")
			spawn for(var/turf/T in view(src)) if(prob(5))
				spawn(rand(1,50)) T.overlays+=Y
				spawn(rand(100,150)) T.overlays-=Y
		if(ssj==1)
			if(!hasussj)
				if(Race=="Saiyan")
					RecordBP*=1.5
				else
					RecordBP*=1.25
			ssj=1.5
			hasussj=1
			overlays-='SSj Aura.dmi'
			overlays+='SSj Aura.dmi'
			view(src)<<"<font color=yellow>*[src] begins to power up beyond their Super Saiyan power*"
			if(ultrassjdrain<200) Quake()
			spawn if(ultrassjdrain<250) Quake()
			sleep((300/(ultrassjdrain+1))*10)
			view(src)<<"<font color=yellow>*[src] expands their muscles to nearly five times their previous size*"
			view(src)<<"<font color=yellow>[src]: This is it...I am...An Ultra Super Saiyan!"
			overlays-=hair
			overlays-=hair
			if(legendary) overlays+=ussjhair
			else if(ultrassjdrain>=300) overlays+=ssjfphair
			else overlays+=ssjhair
			RecordBP*=ultrassjmult
			BPMod*=ultrassjmult
			Spd/=2
			Str*=2
			End*=1.5
			absorbadd+=ultrassjadd
			for(var/mob/M in oview(10))
				if(!M.stransinfluence)
					M.BPMod+=1.5
					M.stransinfluence=1
		transing=0
mob/proc/Restrained_SSj()
	if(!transing)
		transing=1
		if(restssjdrain<180)
			move=0
			dir=SOUTH
			if(!firsttime) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			spawn if(src)
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
				sleep(rand(3,10))
				overlays-=hair
				overlays+=ssjhair
				sleep(rand(3,10))
				overlays-=ssjhair
				overlays+=hair
			for(var/turf/T in view(src))
				if(prob(5)) spawn(rand(10,150)) T.overlays+='Electric_Yellow.dmi'
				else if(prob(5)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
				else if(prob(15)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
				spawn(rand(100,200)) T.overlays-='Electric_Yellow.dmi'
				spawn(rand(100,200)) T.overlays-='SSj Lightning.dmi'
				spawn(rand(100,200)) T.overlays-='Rising Rocks.dmi'
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=8
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			spawn Quake()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam.dmi'
				if(amount==8) spawn walk(A,NORTH,2)
				if(amount==7) spawn walk(A,SOUTH,2)
				if(amount==6) spawn walk(A,EAST,2)
				if(amount==5) spawn walk(A,WEST,2)
				if(amount==4) spawn walk(A,NORTHWEST,2)
				if(amount==3) spawn walk(A,NORTHEAST,2)
				if(amount==2) spawn walk(A,SOUTHWEST,2)
				if(amount==1) spawn walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			var/image/Y=image(icon='Craters.dmi',icon_state="small crater")
			spawn for(var/turf/T in view(src)) if(prob(5))
				spawn(rand(1,50)) T.overlays+=Y
				spawn(rand(100,150)) T.overlays-=Y
		if(!lssj&&!Apeshit)
			if(!hasssj)
				BPMod*=16
			lssj=1
			hasssj=1
			overlays-='SSj Aura.dmi'
			overlays+='SSj Aura.dmi'
			icon = 'White Male Muscular.dmi'
			view(src)<<"<font color=yellow>*A great wave of power emanates from [src] as a yellow aura bursts around them!*"
			if(ssjdrain<200) Quake()
			spawn if(restssjdrain<250) Quake()
			sleep((300/(restssjdrain+1))*10)
			view(src)<<"<font color=yellow>*[src]'s hair stands on end and turns yellow!*"
			overlays-=hair
			overlays-=hair
			if(legendary) overlays+=ussjhair
			else if(ssjdrain>=300) overlays+=ssjfphair
			else overlays+=ssjhair
			RecordBP*=restssjmult
			BPMod*=restssjmult
			absorbadd+=restssjadd
			for(var/mob/M in oview(10))
				if(!M.transinfluence)
					M.BPMod+=2
					M.transinfluence=1
		transing=0


mob/proc/SSj2GroundGrind()
	for(var/turf/T in view(2,src))
		if(prob(20)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
	for(var/turf/T in view(4,src))
		if(prob(20)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
	for(var/turf/T in view(6,src))
		if(prob(20)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
	for(var/turf/T in view(8,src))
		if(prob(20)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
mob/proc/EliteGroundGrind()
	for(var/turf/T in view(2,src))
		if(prob(10)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
	for(var/turf/T in view(4,src))
		if(prob(10)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
	for(var/turf/T in view(6,src))
		if(prob(10)) sleep(1)
		var/image/I=image(icon='Dirt.dmi',dir=rand(1,8))
		I.pixel_x+=rand(-16,16)
		I.pixel_y+=rand(-16,16)
		if(prob(50)) T.overlays+=I
		spawn(600) if(I)
			T.overlays-=I
			del(I)
mob/proc/Unrestrained_SSj()
	if(!transing)
		transing=1
		if(unrestssjdrain<200)
			move=0
			dir=SOUTH
			if(firsttime==1) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			for(var/turf/T in view(src))
				if(prob(10)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
				else if(prob(10)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
				else if(prob(30)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
				spawn(rand(200,400)) T.overlays-='Electric_Blue.dmi'
				spawn(rand(200,400)) T.overlays-='SSj Lightning.dmi'
				spawn(rand(200,400)) T.overlays-='Rising Rocks.dmi'
			spawn(rand(40,60)) for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=16
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			Quake()
			Quake()
			spawn Quake()
			spawn SSj2GroundGrind()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam2.dmi'
				if(amount==8) spawn(rand(1,50)) walk(A,NORTH,2)
				if(amount==7) spawn(rand(1,50)) walk(A,SOUTH,2)
				if(amount==6) spawn(rand(1,50)) walk(A,EAST,2)
				if(amount==5) spawn(rand(1,50)) walk(A,WEST,2)
				if(amount==4) spawn(rand(1,50)) walk(A,NORTHWEST,2)
				if(amount==3) spawn(rand(1,50)) walk(A,NORTHEAST,2)
				if(amount==2) spawn(rand(1,50)) walk(A,SOUTHWEST,2)
				if(amount==1) spawn(rand(1,50)) walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			spawn for(var/turf/T in view(src)) spawn(rand(1,50)) if(prob(1)) new/obj/BigCrater(locate(T.x,T.y,T.z))
		if(lssj==1)
			lssj=2
			if(!hasssj2)
				KiRegen*=10
				Spd*=1.5
				SpdMod*=1.5
				Offense*=1.5
				OffenseMod*=1.5
				Defense*=1.5
				DefenseMod*=1.5
				unrestssjat/=2
			hasssj2=1
			icon = 'White Male Muscular 2.dmi'
			overlays-='Elec.dmi'
			overlays+='Elec.dmi'
			view(6)<<"<font color=yellow>*A great wave of power emanates from [usr] as a yellow aura bursts around them!*"
			spawn if(ssj2drain<250) Quake()
			sleep((300/(unrestssjdrain+1))*10)
			view(6)<<"<font color=yellow>*Blue sparks begin to burst around [usr]!*"
			overlays-=hair
			overlays-=hair
			overlays-=ssjhair
			overlays-=ussjhair
			overlays-=ssjfphair
			overlays+=ssj2hair
			RecordBP*=unrestssjmult
			BPMod*=unrestssjmult
			absorbadd+=unrestssjadd
			for(var/mob/M in oview(10))
				if(!M.stransinfluence)
					M.BPMod+=1.5
					M.stransinfluence=1
		transing=0
mob/proc/LSSj()
	if(!transing)
		transing=1
		if(lssj==2)
			//Flashy stuff
			for(var/turf/T in view(24,src))
				if(prob(20))
					spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(600,3000)) T.overlays-='Rising Rocks.dmi'
				if(prob(1))
					spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
					spawn(rand(600,3000)) T.overlays-='Electric_Blue.dmi'
				if(prob(1))
					spawn(rand(10,150)) T.overlays+='DelayedElectricBlue.dmi'
					spawn(rand(600,3000)) T.overlays-='DelayedElectricBlue.dmi'
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			spawn(100) overlays-=I
			spawn(100) overlays-='Aurabigbottom.dmi'
			//---
			lssj=3
			if(!haslssjboost)
				Str+=500*StrMod
				End+=500*EndMod
			haslssjboost=1
			overlays-='Elec.dmi'
			overlays-='Electric_Blue.dmi'
			overlays+='Electric_Blue.dmi'
			view(6)<<"<font color=yellow>*A great wave of power emanates from [usr] as a yellow aura bursts around them!*"
			Quake()
			spawn Quake()
			sleep(300/(lssjdrain+1))
			icon = 'White Male Muscular 3.dmi'
			view(6)<<"<font color=yellow>*[usr]'s aura spikes upward as their BPMod grows longer!*"
			overlays-=hair
			overlays-=hair
			overlays-=ssjhair
			overlays-=ussjhair
			overlays-=ssjfphair
			overlays-=ssj2hair
			overlays+=ussjhair
			RecordBP*=lssjmult
			BPMod*=lssjmult
			for(var/mob/M in oview(10))
				if(!M.ftransinfluence)
					M.BPMod+=2.5
					M.ftransinfluence=1
		transing=0
mob/var
	haslssjboost=0
mob/proc/SSj2()
	if(!transing)
		transing=1
		if(ssj2drain<200)
			move=0
			dir=SOUTH
			if(firsttime==1) Super_Saiyan_Stats()
			BLASTICON='BlastsAscended.dmi'
			blastR=200
			blastG=200
			blastB=50
			for(var/turf/T in view(src))
				if(prob(10)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
				else if(prob(10)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
				else if(prob(30)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
				spawn(rand(200,400)) T.overlays-='Electric_Blue.dmi'
				spawn(rand(200,400)) T.overlays-='SSj Lightning.dmi'
				spawn(rand(200,400)) T.overlays-='Rising Rocks.dmi'
			spawn(rand(40,60)) for(var/turf/T in view(10))
				var/image/W=image(icon='Lightning flash.dmi',layer=MOB_LAYER+1)
				T.overlays+=W
				spawn(2) T.overlays-=W
			var/amount=16
			sleep(50)
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			sleep(100)
			Quake()
			Quake()
			Quake()
			spawn Quake()
			spawn SSj2GroundGrind()
			while(amount)
				var/obj/A=new/obj
				A.loc=locate(x,y,z)
				A.icon='Electricgroundbeam2.dmi'
				if(amount==8) spawn(rand(1,50)) walk(A,NORTH,2)
				if(amount==7) spawn(rand(1,50)) walk(A,SOUTH,2)
				if(amount==6) spawn(rand(1,50)) walk(A,EAST,2)
				if(amount==5) spawn(rand(1,50)) walk(A,WEST,2)
				if(amount==4) spawn(rand(1,50)) walk(A,NORTHWEST,2)
				if(amount==3) spawn(rand(1,50)) walk(A,NORTHEAST,2)
				if(amount==2) spawn(rand(1,50)) walk(A,SOUTHWEST,2)
				if(amount==1) spawn(rand(1,50)) walk(A,SOUTHEAST,2)
				spawn(50) del(A)
				amount-=1
			spawn(20) new/obj/BigCrater(locate(x,y,z))
			move=1
			spawn(30) overlays-=I
			spawn(30) overlays-='Aurabigbottom.dmi'
			spawn for(var/turf/T in view(src)) spawn(rand(1,50)) if(prob(1)) new/obj/BigCrater(locate(T.x,T.y,T.z))
		if(!legendary&&ssj==1)
			ssj=2
			if(!hasssj2) ssj2at/=2
			hasssj2=1
			overlays-='Elec.dmi'
			overlays+='Elec.dmi'
			view(6)<<"<font color=yellow>*A great wave of power emanates from [usr] as a yellow aura bursts around them!*"
			spawn if(ssj2drain<250) Quake()
			sleep((300/ssj2drain)*10)
			view(6)<<"<font color=yellow>*Blue sparks begin to burst around [usr]!*"
			overlays-=hair
			overlays-=hair
			overlays-=ssjhair
			overlays-=ussjhair
			overlays-=ssjfphair
			overlays+=ssj2hair
			RecordBP*=ssj2mult
			BPMod*=ssj2mult
			absorbadd+=ssj2add
			for(var/mob/M in oview(10))
				if(!M.stransinfluence)
					M.BPMod+=1.5
					M.stransinfluence=1
		transing=0
mob/proc/SSj3()
	if(!transing)
		transing=1
		if(ssj==2)
			//Flashy stuff
			for(var/turf/T in view(24,src))
				if(prob(20))
					spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
					spawn(rand(600,3000)) T.overlays-='Rising Rocks.dmi'
				if(prob(1))
					spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
					spawn(rand(600,3000)) T.overlays-='Electric_Blue.dmi'
				if(prob(1))
					spawn(rand(10,150)) T.overlays+='DelayedElectricBlue.dmi'
					spawn(rand(600,3000)) T.overlays-='DelayedElectricBlue.dmi'
			var/image/I=image(icon='Aurabigtop.dmi')
			I.pixel_y+=32
			overlays+=I
			overlays+='Aurabigbottom.dmi'
			spawn(100) overlays-=I
			spawn(100) overlays-='Aurabigbottom.dmi'
			//---
			ssj=3
			overlays-='Elec.dmi'
			overlays-='Electric_Blue.dmi'
			overlays+='Electric_Blue.dmi'
			view(6)<<"<font color=yellow>*A great wave of power emanates from [usr] as a yellow aura bursts around them!*"
			Quake()
			spawn Quake()
			sleep(((300/ssj3drain)+1)*10)
			view(6)<<"<font color=yellow>*[usr]'s aura spikes upward as their hair grows longer!*"
			overlays-=hair
			overlays-=hair
			overlays-=ssjhair
			overlays-=ussjhair
			overlays-=ssjfphair
			overlays-=ssj2hair
			overlays+=ssj3hair
			RecordBP*=ssj3mult
			BPMod*=ssj3mult
			for(var/mob/M in oview(10))
				if(!M.ftransinfluence)
					M.BPMod+=2.5
					M.ftransinfluence=1
		transing=0
mob/var
	hasssj4
	ssj4hair
	ssj4mult=7.8 //SSj2 mult is 6, SSj3 mult is 9.9
mob/proc/SSj4()
	if(!transing)
		transing=1
		if(hitcountermain>=5000)
			var/thehair='Hair_SSj4.dmi'
			thehair+=rgb(HairR,HairG,HairB)
			ssj4hair=thehair
			if(!ssj)
				if(firsttime==2)
					move=0
					dir=SOUTH
					Super_Saiyan_Stats()
					BLASTICON='BlastsAscended.dmi'
					blastR=200
					blastG=200
					blastB=50
					for(var/turf/T in view(src))
						if(prob(10)) spawn(rand(10,150)) T.overlays+='Electric_Blue.dmi'
						else if(prob(10)) spawn(rand(10,150)) T.overlays+='SSj Lightning.dmi'
						else if(prob(30)) spawn(rand(10,150)) T.overlays+='Rising Rocks.dmi'
						spawn(rand(200,400)) T.overlays-='Electric_Blue.dmi'
						spawn(rand(200,400)) T.overlays-='SSj Lightning.dmi'
						spawn(rand(200,400)) T.overlays-='Rising Rocks.dmi'
					var/amount=32
					sleep(50)
					var/image/I=image(icon='Aurabigtop.dmi')
					I.pixel_y+=32
					overlays+=I
					overlays+='Aurabigbottom.dmi'
					sleep(100)
					while(amount)
						var/obj/A=new/obj
						A.loc=locate(x,y,z)
						A.icon='Electricgroundbeam2.dmi'
						if(amount==8) spawn(rand(1,100)) walk(A,NORTH,2)
						if(amount==7) spawn(rand(1,100)) walk(A,SOUTH,2)
						if(amount==6) spawn(rand(1,100)) walk(A,EAST,2)
						if(amount==5) spawn(rand(1,100)) walk(A,WEST,2)
						if(amount==4) spawn(rand(1,100)) walk(A,NORTHWEST,2)
						if(amount==3) spawn(rand(1,100)) walk(A,NORTHEAST,2)
						if(amount==2) spawn(rand(1,100)) walk(A,SOUTHWEST,2)
						if(amount==1) spawn(rand(1,100)) walk(A,SOUTHEAST,2)
						spawn(100) del(A)
						amount-=1
					move=1
					spawn(30) overlays-=I
					spawn(30) overlays-='Aurabigbottom.dmi'
				ssj=4
				hasssj4=1
				KiRegen/=10
				overlays-='Elec.dmi'
				overlays-='Electric_Blue.dmi'
				overlays-=hair
				overlays-=ssjhair
				overlays-=ussjhair
				overlays-=ssjfphair
				overlays-=ssj2hair
				overlays-=ssj3hair
				overlays+=ssj4hair
				overlays+='SSj4_Body.dmi'
				overlays+='Electric_Yellow.dmi'
				RecordBP*=ssj4mult
				RecordBP+=60000000
				BPMod*=ssj4mult
				Spd*=1.5 //SSj4 increases running speed but decreases offense and defense.
				SpdMod*=1.5
				Offense/=1.5
				OffenseMod/=1.5
				Defense/=1.5
				DefenseMod/=1.5
				for(var/mob/M in oview(10))
					if(!M.fftransinfluence)
						M.BPMod+=3
						M.fftransinfluence=1
		transing=0
mob/proc/SNj()
	if(Race=="Ancient Ramek"|Race=="Namekian"|Race=="New Ramek")
		if(!snj&&RecordBP*Age>=2000000)
			RecordBP+=100000
			BPMod=snjmult
			BP_Unleechable=1
			MaxKi+=100*KiMod
			kimanip+=10
			snj=1
			flightskill+=100
			for(var/mob/M in oview(10))
				if(!M.transinfluence)
					M.BPMod+=2
					M.transinfluence=1
mob/proc/Alien_Trans_1()
	if(Race=="Alien(Random)"|Race=="Alien (Random)"|Race=="Alien"|Race=="Torndat")
		if(!AlienT&&RecordBP*Age>=1000000)
			BPMod*=1.5
			Pow*=1.5
			Str*=1.5
			End*=1.5
			Spd*=1.5
			Offense*=1.5
			Defense*=1.5
			Res*=1.5
			BP_Unleechable=1
			MaxKi+=100*KiMod
			kimanip+=10
			AlienT=1
			flightskill+=100
			for(var/mob/M in oview(10))
				if(!M.transinfluence)
					M.BPMod+=2
					M.transinfluence=1
mob/var
	ChangieType=0
	SaiyanType=0
	SPType=0
	LSSJType=0
	AlienT=0

mob/proc/Changeling_Forms()
	if(Race=="Changeling"||Race=="Half-Breed"&&ChangieType)
		if(Class=="Frieza Type"||ChangieType)
			if(!f2&&f3&&!f4&&BP>=f4at)
				f2=0
				f3=0
				f4=0
				f4=1
				absorbadd+=f4mult
				RecordBP*=1.3
				flightskill+=100
				BPMod*=1.1
				icon='Changeling Form 4.dmi'
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.ftransinfluence)
						M.BPMod+=2.5
						M.ftransinfluence=1
			if(f2&&!f3&&!f4&&BP>=f3at)
				f2=0
				f3=0
				f4=0
				f3=1
				absorbadd+=f3mult
				RecordBP*=1.2
				BPMod*=1.1
				icon='Changeling Form 3.dmi'
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.stransinfluence)
						M.BPMod+=1.5
						M.stransinfluence=1
			if(!f2&&!f3&&!f4&&BP>=f2at)
				f2=0
				f3=0
				f4=0
				f2=1
				absorbadd+=f2mult
				RecordBP*=1.1
				BPMod*=1.1
				icon='BaseCooler.dmi'
				BP_Unleechable=1
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.transinfluence)
						M.BPMod+=2
						M.transinfluence=1
		if(Class=="Koola Type"|Class=="Reibi")
			if(!f2&&f3&&!f4&&BP>=f4at)
				f2=0
				f3=0
				f4=0
				f4=1
				absorbadd+=f4mult
				RecordBP*=1.5
				BPMod*=1.1
				flightskill+=100
				icon='Koola Final Form.dmi'
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.ftransinfluence)
						M.BPMod+=2.5
						M.ftransinfluence=1
			if(f2&&!f3&&!f4&&BP>=f3at)
				f2=0
				f3=0
				f4=0
				f3=1
				absorbadd+=f3mult
				RecordBP*=1.4
				BPMod*=1.1
				icon='Cooler Form 4.dmi'
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.stransinfluence)
						M.BPMod+=1.5
						M.stransinfluence=1
			if(!f2&&!f3&&!f4&&BP>=f2at)
				f2=0
				f3=0
				f4=0
				f2=1
				absorbadd+=f2mult
				RecordBP*=1.3
				BPMod*=1.1
				icon='BaseCooler.dmi'
				BP_Unleechable=1
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.transinfluence)
						M.BPMod+=2
						M.transinfluence=1
		if(Class=="King Kold Type")
			if(f2&&!f3&&!f4&&RecordBP*Age>=f3at)
				f2=0
				f3=0
				f4=0
				f3=1
				absorbadd+=f3mult
				RecordBP*=1.9
				BPMod*=1.5
				icon='King Kold Form 2.dmi'
				flightskill+=100
				BP_Unleechable=1
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.stransinfluence)
						M.BPMod+=1.5
						M.stransinfluence=1
			if(!f2&&!f3&&!f4&&BP>=f2at)
				f2=0
				f3=0
				f4=0
				f2=1
				absorbadd+=f2mult
				RecordBP*=1.6
				BPMod*=1.5
				icon='BaseCooler.dmi'
				flightskill+=100
				overlays-=overlays
				for(var/mob/M in oview(10))
					if(!M.ftransinfluence)
						M.BPMod+=2.5
						M.ftransinfluence=1

mob/var
	geteye //when you actually get the ability
	tmp/thirdeyeing
	thirdeye
obj/Third_Eye/verb/Third_Eye()
	set category="Skills"
	if(!usr.thirdeyeing)
		usr.thirdeyeing=1
		if(!usr.thirdeye)
			usr.see_invisible=1 //A permanent change.
			usr.MaxAnger/=1.3
			usr.BPMod*=1.3
			usr.RecordBP*=1.3
			usr.Pow*=1.1
			usr.PowMod*=1.1
			usr.BP_Unleechable=1
			usr.overlays+='Third Eye.dmi'
			usr<<"You concentrate on the power of your mind and unlock your third eye chakra, increasing your power ability significantly."
			usr.thirdeye=1
		else
			usr.MaxAnger*=1.3
			usr.BPMod/=1.3
			usr.RecordBP/=1.3
			usr.Pow/=1.1
			usr.PowMod/=1.1
			usr.BP_Unleechable=0
			usr.overlays-='Third Eye.dmi'
			usr<<"You repress the power of your third eye chakra."
			usr.thirdeye=0
		sleep(10)
		usr.thirdeyeing=0
mob/var
	gain1=0
	form=0
	gain2=0
	gain3=0
	formgain=0
	transinfluence=0
	stransinfluence=0
	ftransinfluence=0
	fftransinfluence=0
	ultrassj=0
	hasussj=0

mob/proc/Auto_Gain()
	if(Race=="Immecka-Jin"|Race=="Yukeno-Jin") if(!formgain&&RecordBP*BPMod>=5000000)
		formgain=1
		BPMod+=5.2
		OffenseMod*=2.1
		DefenseMod*=2.1
	if(Race=="Konatsu-Jin") if(!formgain&&RecordBP*BPMod>=5000000)
		formgain=1
		BPMod+=5
		OffenseMod*=2
		DefenseMod*=2
	if(Race=="Cyborg"&&!formgain&&RecordBP*BPMod>=6000000)
		formgain=1
		BPMod+=6
		OffenseMod*=2
		DefenseMod*=2
	if(Race=="Demigod"&&RecordBP*BPMod>=8000000&&!formgain)
		formgain=1
		BPMod+=4.5
		OffenseMod*=2
		DefenseMod*=2
	if(RecordBP*BPMod>=ascat&&Race=="1/16th Saiyan"&&!formgain)
		if(kimanip>=10&&flightskill>=50&&MaxBPpcnt>=500)
			formgain=1
			asc=1
			BPMod+=3
			OffenseMod*=2
			DefenseMod*=2
			usr<<"Your not sure how, but something is different about you now..."
	if(Race=="Spirit Doll"&&!formgain&&RecordBP*BPMod>=4000000)
		BPMod+=7
		formgain=1
		MaxKi*=2
		KiMod*=2
		OffenseMod*=2
		DefenseMod*=2
	if(RecordBP*BPMod>=ascat)
		if(Race=="Human"&&!formgain)
			if(kimanip>=10)
				formgain=1
				asc=1
				BPMod+=8.5 //brings mod to 180, using third eye is 234
				RecordBP*=1.1
				MaxKi*=2
				KiMod*=2
				OffenseMod*=1.5
				DefenseMod*=1.5
				usr<<"Your not sure how, but something is different about you now..."
	if(RecordBP*BPMod>=50000000&&!formgain)
		if(Race=="Namekian")
			BPMod+=5 //brings mod to 225
			formgain=1
			OffenseMod*=1.02
			DefenseMod*=1.02
	if(RecordBP*BPMod>=120000000&&!formgain)
		if(Race=="Changeling")
			formgain=1
			BPMod+=1.5
			OffenseMod*=2
			DefenseMod*=2
	if(RecordBP*BPMod>=5000000&&!formgain&&Race=="Kanassa-Jin")
		formgain=1
		BPMod+=6 //brings it to 225
		OffenseMod*=2
		DefenseMod*=2
	if(RecordBP*BPMod>=4000000&&!formgain&&!HellStar)
		if(Race=="Spicer")
			formgain=1
			BPMod+=6 //brings mod to 300
			OffenseMod*=2
			DefenseMod*=2
	if(RecordBP*BPMod>=4500000&&!formgain)
		if(Race=="Baseniojin"&&!formgain)
			BPMod+=5.5
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Arlian"&&!formgain)
			BPMod+=7
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Demon"&&!formgain)
			BPMod+=6.25
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Alien"&&!formgain)
			BPMod+=6
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Intelijin"&&!formgain)
			BPMod+=8.5
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Android"&&!formgain)
			BPMod+=8
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Bio-Android"&&!formgain)
			BPMod+=3
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Yardrat"&&!formgain)
			BPMod+=8
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Kaio"&&!formgain)
			BPMod+=6
			formgain=1
			OffenseMod*=2
			DefenseMod*=2
		if(Race=="Meta"&&!formgain)
			BPMod+=6
			formgain=1
			OffenseMod*=2
			DefenseMod*=2