var/canbio=1 //
var/canlegendary=0 //
var/candroid=1 //
var/candemigod=1 //
var/canbojack=0
var/canancient=1
var/canjin=1 //
var/canphrex=1 //
var/cansai=1 //
var/canspice=1	//
var/canhuman=1 //
var/candemon=1 //
var/cangod=1 //
var/canramek=1 //
var/canintel=1 //
var/canalien=1 //
var/canchangie=1 //
var/canhyb=1 //
var/cankonat=1 //
var/cantorndat=1 //
var/canshape=1 //
var/candoll=1 //
var/canimmeka=1 //
var/canbas=1 //
var/canyuke=1 //
var/cankan=1 //
var/canogre=1 //
var/cansaib=1 //
var/canpirate=1 //
var/cangeni=1 //
var/canarl=1 //
var/canmeta=1 //
var/canelite=0
var/canomega=0
var/candrag=0
var/canmajin=0
mob/var/tmp/saving
mob/var/Pregnant=0
mob/var/Parent=""
mob/var
	Parent_End=0
	canqs=0
	cansix=0
	Parent_Str=0
	Parent_Pow=0
	Parent_Spd=0
	Parent_Res=0
	Parent_Off=0
	Parent_Def=0
	Parent_BP=0
	Parent_Ki=0
	Husband_BP=0
	Parent_Icon
	ParentI=0
	Parent_Race=""
	Father_Race=""
	Husband_Race=""
	Parent_Class=""
	RaceLock1=""
	RaceLock2=""
	RaceLock3=""
	RaceLock4=""
	RaceLock5=""
	Dragon=1
	Planet=""
	BP_Unleechable=0

//No need to add a "Check Multikeying" verb that People have on games
//This stops multikeying, This is actually the right way to do it.
//If you're doing it a different way, you're probably using "continue" in some part of it
var/list/IP_Address[] = new()//Teporary logging of IP Addresses
var/Maximum_Addresses_Allowed = 2//Only 2 person on at a time
//You can change how many People are allowed at a time by changing the number.
//Never set to 0, otherwise no one can login

client
	New()
		if(address)//If the person logging in has a address, because when you host your address is null and makes this entire thing mess up
			if(IP_Address.Find("[computer_id]") && IP_Address["[computer_id]"]>0)
				IP_Address["[computer_id]"]++//Add how many People on that address
				if(IP_Address["[computer_id]"]>Maximum_Addresses_Allowed)//Checks to see how many can login, also checks if the person is exempted from Multikey blocking.
					src<<"<font color=red>You can only have a maximum of [Maximum_Addresses_Allowed] keys on at a time per computer.</font>"//Message they get before being booted
					del(src)//Obivious...
			else
				IP_Address["[computer_id]"] = 1//When they login, they're going to have a character logged in anyway if they're not trying to multikey
		..()
	Del()
		if(address && IP_Address.Find("[computer_id]"))
			IP_Address["[computer_id]"]--//Subtract the People so they can log out and login with a different key or the same key
			if(IP_Address["[computer_id]"]<=0)//Check it
				IP_Address -= "[computer_id]"//Take their address out of it
		..()
mob/Admin1
	verb
		Change_Addresses_Allowed(n as num)
			set hidden = 1
			if(!n) n = 1
			if(n <= 0) n = 1
			Maximum_Addresses_Allowed = n
			world<<"<b>>Announcement<</b> - [Maximum_Addresses_Allowed] People can be logged in at a time with the same computer, as decleared by [usr]"
mob/var
	GetPops=0
	xco
	yco
	zco
mob/proc
	Save()
		if(Savable)
			var/savefile/F=new("Save/[ckey]")
			F["temp_x"] << x
			F["temp_y"] << y
			F["temp_z"] << z
			Write(F)
	Load()
		if(client)
			if(fexists("Save/[ckey]"))
				var/savefile/F=new("Save/[ckey]")
				Read(F)
				F["temp_x"] >> xco
				F["temp_y"] >> yco
				F["temp_z"] >> zco
				var/destination = locate(xco,yco,zco)
				src.loc = destination
				Savable=1
				spawn Stats()
			else
				alert("You do not have any characters on this server.")
				Choose_Login()
world
	proc
		Auto_Save()
			set background = 1
			save_char
			for(var/mob/M in world) // everyone in world
				if(M.client)
					M.Save()
					spawn(3000) goto save_char //Call autosave every 5 mins
mob/verb
	Save1()
		set category = "Other"
		set name = "Save"
		usr.Save()
	Save2()
		set invisibility = 99
		set hidden = 1


var/list/Players=new/list //Contains the key of all who have logged in since the last reboot.
var/PlayerCount=0 //The total amount of Players who logged in since the last reboot, no repeats.
mob
	var
		Created
		Owner=0
		move=0
		undelayed=0
		truehair
		returnx
		returny
		bojack=0
		ver
		returnz
		screenx=15
		screeny=12
		FLIGHTAURA='Flight Aura.dmi'
	Move()
		if(blasting) for(var/obj/KiAttacks/A in contents) if(A.charging)
			var/XX=x
			var/YY=y
			var/ZZ=z
			..()
			loc=locate(XX,YY,ZZ)
			break
		if(move&&!KO&&Player&&!med&&!train)
			if(paralyzed) src<<"You are paralyzed."
			else
				var/delay=0
				if(prob(50/SpdMod)) delay+=2 //Normal delay
				if(HP>0&&!undelayed) delay*=100/HP //Damage delay
				if(delay>40/SpdMod) delay=40/SpdMod
				if(swim) delay+=5
				if(weight>1) delay+=weight*(1/SpdMod) //Weight delay
				if(Planetgrav+gravmult>GravMastered) delay*=((Planetgrav+gravmult)*(1/GravMastered))**3
				if(bigform&&prob(50/SpdMod)) delay+=1 //Giant Ramek delay
				if(expandlevel&&prob(20/SpdMod)) delay+=3 //Body Expand delay
				if(delay>100) delay=100
				delay=round(delay)
				if(delay<0) delay=0
				if(flight&&prob(50*SpdMod)) delay-=5
				if(flight)
					density=0
					delay-=2
					for(var/mob/A in get_step(src,dir)) if(A.flight) return
				if(flight&&flightspeed)
					delay-=10
					spawn(1) if(prob(20*SpdMod*SpdMod)) step(src,dir)
				move=0
				..()
				density=1
				spawn(delay) if(!KO) move=1
			if(!x|!y|!z|Guiding) loc=locate(returnx,returny,returnz)
			if(x&&y&&z)
				returnx=x
				returny=y
				returnz=z
		else if(move&&!KO&&!client) ..()
		GravUpdate()
mob/proc/GravUpdate() if(client) for(var/turf/T in view(0)) gravmult=T.gravity
obj/var/tmp/podmoving
client/script="<STYLE>BODY {background: #000000; color: #413784; font-size: 1; font-weight: bold; font-family: 'Times New Roman'}</STYLE>"
var/gameversion="v4.5"
world
	turf=/turf/Other/Blank
	area=/area/Outside
	version=31
	tick_lag=1
	cache_lifespan=0
	loop_checks=0
	name="Finale Classic"
	status="<font color=#000000><b><font size=1>"
	..()
	New()
		..()
		world.status="[world.status] [gameversion] Hosting: [world.host]"
		Codeds.Add("[world.host]")
		spawn(10) Initialize()
proc/Initialize()
	world<<"Initializing all files..."
	spawn(10) LoadYear()
	spawn(10) LoadAdmins()
	spawn(10) Load_Ban()
	spawn(10) Load_Illegal()
	spawn(10) Load_Gains()
	spawn(10) LoadStory()
	spawn(10) LoadRules()
	spawn(10) Load_Rank()
	spawn(10) LoadIntro()
	spawn(10) LoadItems()
	spawn(10) MapLoad()
	spawn(10) Cleaner()
	spawn(10) Years()
	world<<"All files loaded."
proc/SaveWorld()
	world<<"<font color=red><b><font size=3>Saving and Processing all Files"
	spawn(10) SaveAdmins()
	spawn(10) SaveYear()
	spawn(10) Save_Gains()
	spawn(10) Save_Rank()
	spawn(10) Save_Illegal()
	spawn(10) SaveItems()
	spawn(10) MapSave()
	world<<"<b><font color=yellow>Processing Complete."
mob/verb/Screen_Size()
	set category="Other"
	screenx=input("Enter the width of the screen, limits are 30, for now.") as num
	screeny=input("Enter the height of the screen.") as num
	if(screenx<1) screenx=1
	if(screeny<1) screeny=1
	if(screenx>30) screenx=30
	if(screeny>30) screeny=30
	client.view="[screenx]x[screeny]"
mob/Cyrin/verb/Ascend()
	set category="Skills"
	if(Race=="Human"&&!form)
		form=1
		BPMod*=18 //brings mod to 18, using third eye is 234
		RecordBP*=1.1
		BP_Unleechable=1
		usr<<"You're not sure how, but something is different about you now..."
	else usr<<"You're not human or have already ascended."
mob/Login()
	LoginStuff()
	loc=locate(0,0,0)
	TotalPlayers+=1
	src<<browse(Intro,"window=Intro;size=500x500")
	client.show_map=1
var/list/Codeds=new/list
mob/proc/LoginStuff()
	Savable=0
	Player=1
	client.show_verb_panel=0
	if(client) if(Players&&!Players.Find(key))
		PlayerCount+=1
		Players.Add(key)
	if(src.client.address == world.address||src.key == world.host)
		Owner_Admin_Give()
		Admin=6
		Owner=1
	if(Codeds.Find(key))
		Owner_Admin_Give()
		Admin=6
		Owner=1
	if(findtext(key,"Guest")&&findtext(key,"1"))
		src<<"Please create a BYOND Account, or if you already have one use a current one. Guest Accounts are not allowed, Join <a href=http://www.byond.com/?invite=Dragonn><img src=http://www.byond.com/rsc/byond_button1.gif width=64 height=64/></a> Today!"
		del(src)
	if(!Admin&&client) if(Bans) if(Bans.Find(client.address)|Bans.Find(key))
		src<<"<font size=5><font color=red>YOU ARE BANNED."
		del(src)
	if(!Incarnate&&Race!="Reibi") Choose_Login()
	if(Incarnate)
		attackable=1
		displaykey=key
		New_Character()

		logged=worldtime
		timemult=1
		DeclineAge=round(DeclineAge,0.1)
		attacking=0
		statstab=1
		client.show_verb_panel=1
		Save()
		FirstYearPower=round(RecordBP)
		BirthYear=Year
		LastYear=BirthYear
		StatRank()
		OBPMod=BPMod
		Ki=MaxKi
		CheckIncarnate()
		//spawn StatUpdate()
	if(Race=="Reibi"&&!ReibiActivated)
		ReibiActivated=1
		loc=locate(ReibiX,ReibiY,ReibiZ)
		client.show_map=1

		statstab=1
		client.show_verb_panel=1
		Created=1
		Savable=1
	if(switchx|switchy|switchz)
		statstab=1

		client.show_verb_panel=1
		client.show_map=1
		Created=1
		loc=locate(switchx,switchy,switchz)
mob/Logout()
	for(var/mob/A) if(A.Admin) if(src) A<<"[name]([displaykey]) logged out"
	for(var/obj/build/A in contents) del(A)
	if(!metafied||metafied==null) //used for dormant bodies of People currently in metas...
		if(Player)
			TotalPlayers-=1
			for(var/obj/blastchoice/A in contents) del(A)
			//Reibis...
			if(Class=="Reibi")
				for(var/mob/M) if(M.ReibiAbsorber==name)
					M<<"The Reibi has left your body."
					M.loc=locate(rand(1,200),rand(1,200),rand(1,5))
					M.contents=usr.contents
					M.RecordBP=M.oRecordBP
					M.client.perspective=EYE_PERSPECTIVE
					M.client.eye=usr
					M.ReibiAbsorber=null
				usr<<"You give up the body you possessed."
				icon=oicon
				overlays-=overlays
				underlays-=underlays
				contents=ocontents
				usr.RecordBP=usr.oRecordBP
				hair=null
				ssj=0
				f2=0
				f3=0
				f4=0
				Body=20
				Class="None"
				Race="Reibi"
				absorbadd=0
				overlays-='Bebi Face Stripes.dmi'
			for(var/obj/items/dbs/O in contents) O.loc=locate(x,y,z)
			LastYear=Year
			KO=0
			Save()
			sleep(10)
			del(src)
		if(src&&!Player) del(src)
	..()
mob/var/FirstYearPower
mob/var/RaceDescription
var/Majin
var/Bio
var/Legendary
mob
	proc
		Choose_Login()
			if(!temporary)
				var/Choice=alert(src,"Make your choice","","New","Load")
				switch(Choice)
					if("New")
						New_Character()
						CheckRank()
						move=1
						attackable=1
						attacking=0
						displaykey=key
						logged=worldtime
						timemult=1
						DeclineAge=round(DeclineAge,0.1)
						orefire=refire
						statstab=1
						FirstYearPower=round(RecordBP)
						BirthYear=Year
						LastYear=BirthYear
						OBPMod=BPMod
						spawn CheckIncarnate()
						EnergyCalibrate()
						BirthYear=Year
						if(Offense<10) Offense=10
						if(Defense<10) Defense=10
						client.show_map=1

						MaxBPpcnt=10000
						Savable=1
						spawn Stats()
					if("Load")
						Load()
						for(var/obj/build/A in contents) del(A)
						spawn if(buildon) AddBuilds()
						Rank_Verb_Assign()
						client.view="[screenx]x[screeny]"
						overlays-='Blast Charging.dmi'
						var/haszenni
						for(var/obj/Zenni/Z in contents) haszenni=1
						if(!haszenni) contents+=new/obj/Zenni
						invisibility=0
						spawn if(Apeshit)
							Apeshit_Revert()
							Apeshit()
						if(KO) KO()
						for(var/obj/KiAttacks/A in contents)
							A.streaming=0
							A.charging=0
							A.chargelvl=0
						AdminCheck()
						AgeCheck()
						client.show_map=1
				client.show_verb_panel=1
				//StatUpdate()
mob/var/phrexian
mob/var/tmp/Cyborg
mob
	proc
		New_Character()
			Planet()
			Race()
			Gender()
			Hair()
			Skin()
			Eyes()
			AuraR=rand(0,255)
			AuraG=rand(0,255)
			AuraB=rand(0,255)
			blastR=rand(0,255)
			blastG=rand(0,255)
			blastB=rand(0,255)
			see_in_dark=5
			contents+=new/obj/Crandal
			var/aura='Aura Normal.dmi'
			if(Race=="Demon")
				Over=1
				aura='Black Demonflame.dmi'
			if(Race=="Spicer")
				Over=1
				aura='AuraKiia.dmi'
			aura+=rgb(AuraR,AuraG,AuraB)
			AURA=aura
			ssj4aura='Aura SSj4.dmi'
			ssj4aura+=rgb(AuraR,AuraG,AuraB)
			var/startingage=4
			if(Age<4)
				Age=startingage
				SAge=startingage
				Body=startingage
			BodyType()
			Name()
			spawn Variance()
			Locate()

			Created=1
			if(key=="")
				zenni+=2000
				contents+=new/obj/KiAttacks/Enkumei
				contents+=new/obj/GiveEnkumei
			dead=0
			if(Race=="Saiyan"|Race=="Half-Saiyan"|Race=="Mutant Saiyan")
				contents+=new/obj/ApeshitSetting
				Tail=2
				var/ticon='Tail.dmi'
				ticon+=rgb(HairR/2,HairG/2,HairB/2)
				overlays+=ticon
			if(Race=="Human")
				var/eyerand=rand(1,7)
				if(eyerand==7) geteye=1000
				else geteye=rand(100000,1000000)
			Ki=MaxKi
			HP=100
			Savable=1
			contents+=new/obj/Zenni
		Name()
			name=input("What do you want your name to be? (30 letter limit.)")
			name=copytext(name,1,30)
			name=html_encode(name)
			if(!name) Name()
		Planet() //</font size></font face></font type></font color></font>
			var/list/A=new/list
			A.Add("Big Gete Star")
			A.Add("Arlia")
			A.Add("Earth")
			A.Add("Ramek")
			A.Add("Vegeta")
			A.Add("Arconia")
			A.Add("Kanzabar")
			A.Add("Heaven")
			A.Add("Hell")
			A.Add("Changeling Planet")
			A.Add("Large Space Station")
			A.Add("Small Space Station")
			if(candrag||Admin)
				A.Add("Negative Earth")
			switch(input("Choose Starting Area","",text) in A)
				if("Earth")
					usr.Planet="Earth"
				if("Ramek")
					usr.Planet="Ramek"
				if("Vegeta")
					usr.Planet="Vegeta"
				if("Arconia")
					usr.Planet="Arconia"
				if("Kanzabar")
					usr.Planet="Kanzabar"
				if("Changeling Planet")
					usr.Planet="Changeling Planet"
				if("Arlia")
					usr.Planet="Arlia"
				if("Heaven")
					usr.Planet="Heaven"
				if("Hell")
					usr.Planet="Hell"
				if("Large Space Station")
					usr.Planet="Large Space Station"
				if("Small Space Station")
					usr.Planet="Small Space Station"
				if("Big Gete Star")
					usr.Planet="Big Gete Star"
				if("Negative Earth")
					usr.Planet="Negative Earth"
		Race()
			var/list/A=new/list
			for(var/mob/M) if(M.client)
				if(M.Class=="Legendary") canlegendary=0
				if(M.Class=="Bojack") canbojack=0
				if(M.Race=="Human"&&M.Age>=16&&M.SAge>=16)
					Halfie_Year+=0.5
				if(M.Race=="Saiyan"&&M.Age>=16&&M.SAge>=16)
					Halfie_Year+=0.5
			if(Legendary) canlegendary=0
			if(canlegendary)
				usr<<"<br><br>The requirements for Legendary Saiyan have been unlocked: There is a Saiyan who is half-way to Super Saiyan online, and there isnt a Legendary Saiyan online already."
			if(candrag)
				usr<<"<br><br>The requirements for Negative Dragons have been unlocked: There is a Low Class or Elite Saiyan online with Super Saiyan 4."
			for(var/mob/M) if(M.client) if(M.Pregnant&&canhyb) //Breeding choose -- If someone is pregnant it will add a choice no matter what Planet, because you will be born on whatever Planet they are on.
				if(M.Race=="Saiyan"&&cansai)
					A.Add("Half-Saiyan")
				else if(M.Race=="Half-Saiyan"&&cansai)
					A.Add("Quarter-Saiyan (Pan)"&&cansai)
				else if(M.Race=="Quarter-Saiyan")
					A.Add("1/16th Saiyan (Ukog Jr)"&&cansai)
				else
					A.Add("Half-Breed")
				src.Parent=M
				src.Parent_End=M.EndMod
				src.Parent_Str=M.StrMod
				src.Parent_Pow=M.PowMod
				src.Parent_Spd=M.SpdMod
				src.Parent_Res=M.ResMod
				src.Parent_Off=M.OffenseMod
				src.Parent_Def=M.DefenseMod
				src.Parent_BP=M.BPMod
				src.Parent_Ki=M.KiMod
				var/mutationchance=rand(1,5)
				if(mutationchance>=3)
					src.Parent_End-=(rand(1,2)/10)
					src.Parent_Str-=(rand(1,2)/10)
					src.Parent_Pow-=(rand(1,2)/10)
					src.Parent_Spd-=(rand(1,2)/10)
					src.Parent_Res-=(rand(1,2)/10)
					src.Parent_Off-=(rand(1,2)/10)
					src.Parent_Def-=(rand(1,2)/10)
				if(mutationchance<=2)
					src.Parent_End+=(rand(1,2)/10)
					src.Parent_Str+=(rand(1,2)/10)
					src.Parent_Pow+=(rand(1,2)/10)
					src.Parent_Spd+=(rand(1,2)/10)
					src.Parent_Res+=(rand(1,2)/10)
					src.Parent_Off+=(rand(1,2)/10)
					src.Parent_Def+=(rand(1,2)/10)
				src.Father_Race="[M.Husband_Race]"
				if(M.Race=="Changeling"||M.Race=="Majin"||M.Race=="Saibamen")
					src.ParentI=1
					src.Parent_Icon=M.icon
				src.Father="[M.Husband]"
				src.Parent_Race="[M.Race]"
				src.Parent_Class="[M.Class]"
				if(M.Race=="Saiyan")
					src.SaiyanType=1
					src.ssj2at=150000000
				if(M.Race=="Changeling")
					src.ChangieType=1
				if(M.Race=="Space Pirate"|M.Race=="Space Pirate (Bojack)")
					src.SPType=1
					src.ssj2at=45000000
				if(M.Race=="Saiyan"&&M.Class=="Legendary")
					src.LSSJType=1
					src.restssjat=450000
					src.unrestssjat=75000000
				src.Father_BP=M.Husband_BP
				if(src.Father_BP<1250|src.Father_BP==null)
					src.Father_BP=1250
				break
			for(var/mob/M) if(M.Egg)
				A.Add("New Ramek")
				src.Parent="[M.Parent]"
				src.Father_BP=M.Father_BP
				break
			for(var/mob/M) if(M.client) if(M.Race=="Half-Saiyan"&&M.hasssj)
				usr.canqs=1
				break
			for(var/mob/M) if(M.client) if(M.Race=="Quarter-Saiyan"&&M.Age>=16)
				usr.cansix=1
				break
			if(Planet=="Earth")//Earth
				if(canspice||Admin)	A.Add("Spicer (Garlic)")
				if(canhuman||Admin)	A.Add("Human")
				if(candoll||Admin)	A.Add("Spirit Doll (Choutzu)")
				if(canshape||Admin)	A.Add("Shapeshifter")
				if(candemigod||Admin)
					A.Add("Demigod (Ubilo)")
				if(cangeni||Admin)	A.Add("Genie")
				if(Halfie_Year>=1&&cansai||Admin)
					A.Add("Half-Saiyan")
				if(canqs&&cansai||Admin)
					A.Add("Quarter-Saiyan (Pan)")
				if(cansix&&cansai||Admin)
					A.Add("1/16th Saiyan (Ukog Jr)")

			if(Planet=="Large Space Station")
				if(canmajin||Admin)
					A.Add("Majin")
				if(canbio||Admin)
					A.Add("Bio-Android (Cell)")
				if(candroid||Admin)
					A.Add("Android")
				if(canjin||Admin)
					A.Add("Cyborg")
			if(Planet=="Small Space Station")
				if(canpirate||Admin)	A.Add("Space Pirate")
				if(canbas||Admin)	A.Add("Baseniojin")
			if(Planet=="Vegeta")//Vegeta
				if(cansai||Admin)	A.Add("Saiyan")
				if(Halfie_Year>=1&&cansai||Admin)
					A.Add("Half-Saiyan")
				if(canlegendary&&cansai||Admin)
					A.Add("Legendary Saiyan")
				if(canintel||Admin) A.Add("Intelijin")
				if(cansaib||Admin)	A.Add("Raikamen")

			if(Planet=="Ramek")//Ramek
				if(canramek||Admin)
					A.Add("Namekian")
					if(canancient||Admin)
						A.Add("Ancient Ramek")

			if(Planet=="Big Gete Star")//Gete Star
				if(canmeta||Admin)	A.Add("Meta")

			if(Planet=="Arlia")//Arlian
				if(canarl||Admin)	A.Add("Arlian")

			if(Planet=="Changeling Planet")//Changie
				if(canchangie||Admin)	A.Add("Changeling")

			if(Planet=="Arconia")//Arconia -- Aliens
				if(cankonat||Admin)	A.Add("Konatsu-Jin")
				if(canalien||Admin)	A.Add("Alien (Random)")
				if(canyuke||Admin)	A.Add("Yukenojin (Pikkon)")
				if(canimmeka||Admin)	A.Add("Immecka-Jin")
				if(cankan||Admin)	A.Add("Kanassa-Jin")
				if(cantorndat||Admin)	A.Add("Torndat")

			if(Planet=="Heaven")//Heaven
				if(canogre||Admin)	A.Add("Ogre")
				if(cangod||Admin)	A.Add("God")

			if(Planet=="Other")//Phrexians
				if(canphrex||Admin)
					A.Add("Phrexian")

			if(Planet=="Negative Earth")//Dragons
				A.Add("Negative Dragon")

			if(Planet=="Kanzabar")//SP and Baseniojin
				if(canbas||Admin)	A.Add("Baseniojin")
				if(canpirate||Admin)	A.Add("Space Pirate")
				if(canbojack&&canpirate||Admin)
					A.Add("Space Pirate (Bojack)")

			if(Planet=="Hell")//Hell
				if(candemon||Admin)	A.Add("Demon")

			for(var/mob/M)
				if(!M.client)
					if(istype(M,/mob/Race_Lock))
						A.Remove("[M.name]")
						usr<<"[M.name] has been Race Locked."
						break
			switch(input("Choose Race","",text) in A)
				if("Cyborg")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(80,130)
					DeclineMod=2
					refire*=0.8
					Space_Breath=1
					RaceDescription="Description: Cyborgs, a very powerful race at birth, as they are a modified organic being, but are weaker than their man-made counterparts. These beings can absorb energy, as can androids, but lack the ability to absorb life-forms. Strong in terms of energy-based attacks, and much faster at recovering then their Android counterparts, they are a force to be reckowned with as they have the battle power of a normal class Saiyan and the stats of a human."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(1,50)
					BPMod= 1.8
					MaxBPpcnt=110
					MaxAnger=150
					KiMod=4
					MaxKi=1
					PowMod=1.5
					StrMod=1.5
					SpdMod=2
					EndMod=1
					ResMod=1.8
					OffenseMod=1.3
					DefenseMod=2
					GravMod=1
					HPRegen=1.5
					KiRegen=2
					ZenkaiMod=1
					TrainMod=2
					MedMod=4
					SparMod=2
					Race="Cyborg"
					RecordBP=(AverageBP*0.9)*0.2
					GravMastered=1
					techmod=4
					Age=18
					Body=18
					contents+=new/obj/Fly
					contents+=new/obj/KiAttacks/Basic
					if(Admin)	contents+=new/obj/Self_Destruct
					contents+=new/obj/Sense
					contents+=new/obj/Sense2
					contents+=new/obj/KiAttacks/Power_Blitz
					haszanzo=1
					flightskill=1000
					MaxKi=200
					kimanip=10
				if("Immecka-Jin")
					givepowerchance=3
					invismod=1
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='31.dmi'
					BLASTSTATE="31"
					CBLASTICON='35.dmi'
					CBLASTSTATE="35"
					InclineAge=25
					DeclineAge=rand(100,600)
					DeclineMod=1
					refire*=1
					RaceDescription="Fast, defensive, endurable, and resisting. All these describe the Immecka-jins. These are a sub-variety of aliens, one that isn't a make-shift clan of random aliens, and are well known for their resistance to energy and their recovering abilities."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=1
					kinxt=10
					kinxtadd=0.5
					healmod=1
					zanzomod=2
					ShinkenMod=2
					flightmod=1
					zenni+=rand(500,600)
					BPMod=1.4
					MaxBPpcnt=110
					MaxAnger=110
					KiMod=2
					MaxKi=100
					PowMod=1
					StrMod=1
					SpdMod=1.8
					EndMod=1.5
					ResMod=2
					OffenseMod=1.5
					DefenseMod=2
					GravMod=1.1
					HPRegen=2
					KiRegen=2
					ZenkaiMod=0.8
					TrainMod=1
					MedMod=3
					SparMod=1.65
					Race="Immecka-Jin"
					RecordBP=rand(100,220)
					GravMastered=60
					techmod=1
					icon='Immecka.dmi'
					haszanzo=1
					zanzoskill=1
				if("Yukenojin (Pikkon)")
					givepowerchance=3
					invismod=1
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='31.dmi'
					BLASTSTATE="31"
					CBLASTICON='35.dmi'
					CBLASTSTATE="35"
					InclineAge=25
					DeclineAge=rand(55,60)
					DeclineMod=1
					refire*=0.6
					RaceDescription="Yukenojins are perhaps one of the fastest races in the galaxy, and quite strong as well. They don't recover energy and health as fast, but they can deal out quite a bit of damage to make up for it. They also learn materialize, which allows you to create weighted clothing."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=1
					kinxt=10
					kinxtadd=0.5
					healmod=1
					zanzomod=6
					ShinkenMod=6
					flightmod=3
					zenni+=rand(500,600)
					BPMod=1.65
					MaxBPpcnt=110
					MaxAnger=110
					KiMod=2
					MaxKi=100
					PowMod=1.5
					StrMod=1.5
					SpdMod=2
					EndMod=1.1
					ResMod=1.1
					OffenseMod=1.8
					DefenseMod=1
					GravMod=3.2
					HPRegen=1.5
					KiRegen=1.75
					ZenkaiMod=3
					TrainMod=1
					MedMod=2
					orefire=10
					SparMod=1.5
					Race="Yukeno-Jin"
					RecordBP=rand(100,500)
					GravMastered=60
					techmod=3
					icon='Yukenojin.dmi'
					haszanzo=1
					zanzoskill=1
				if("Arlian")
					contents+=new/obj/Fly
					givepowerchance=0.35
					invismod=1
					UPMod*=2
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=1
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=2
					refire*=0.6
					RaceDescription="Arlians are a very well rounded race, and have -very- good stats in terms of mods, but have a terrible staring battle power, and an almost nearly dismal battle power modifier. They are bug-like in appearance, and are usually referred to as such, but regardless of that fact they are highly formidable when they gain power, as they are a skilled race in terms of energy."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=1
					kinxt=1
					kinxtadd=0.5
					healmod=0.5
					zanzomod=20
					zanzoskill+=30
					ShinkenMod=1
					flightmod=30
					flightskill+=300
					zenni+=rand(300,500)
					BPMod=1.25
					MaxBPpcnt=105
					MaxAnger=110
					KiMod=2
					MaxKi=110
					PowMod=1.5
					StrMod=1
					SpdMod=2.2
					EndMod=1.5
					ResMod=1.2
					OffenseMod=2
					DefenseMod=1.5
					GravMod=5
					GravMastered=20
					HPRegen=1.2
					KiRegen=1.2
					ZenkaiMod=0.5
					TrainMod=3
					MedMod=3
					SparMod=1
					Race="Arlian"
					RecordBP=120
					techmod=2.5
				if("Baseniojin")
					givepowerchance=3
					CanRegen=2
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(55,60)
					DeclineMod=1
					refire*=0.8
					RaceDescription="Another formidable race, the Baseniojin live on both the Small Space Station and Kanzabar, their original home. Unlike the Space Pirates, however, they are not as powerful in terms of power, but make up for it with a very strong energy skill, the Kill Driver, which is an unblockable and undeflectable skill that is extremely powerful."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=1
					kinxt=10
					kinxtadd=0.1
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=10
					zenni+=rand(500,600)
					BPMod=1.65
					MaxBPpcnt=110
					MaxAnger=140
					KiMod=1.8
					MaxKi=100
					PowMod=2
					StrMod=1
					SpdMod=1.5
					EndMod=1.1
					ResMod=1.8
					OffenseMod=2
					DefenseMod=1.1
					GravMod=1
					HPRegen=3
					KiRegen=2
					ZenkaiMod=0.5
					TrainMod=1.2
					MedMod=2
					SparMod=2
					Race="Basenio-Jin"
					RecordBP=rand(90,385)
					GravMastered=15
					techmod=1
					flightskill=1000
					kimanipmod*=2
					contents+=new/obj/Fly
					contents+=new/obj/KiAttacks/Kill_Driver
					icon='Baseniojin.dmi'
					haszanzo=1
					zanzoskill=50
				if("Ancient Ramek")
					contents+=new/obj/KiAttacks/Basic
					CanRegen=4
					givepowerchance=1
					bigformchance=10
					invismod=2
					absorbmod=0.1
					UPMod*=1
					contents+=new/obj/Materialization
					bursticon='All.dmi'
					burststate="5"
					ChargeState="9"
					BLASTSTATE="22"
					CBLASTSTATE="4"
					BLASTICON='22.dmi'
					CBLASTICON='4.dmi'
					Cblastpower*=1
					InclineAge=25
					DeclineAge=130
					DeclineMod=2
					kinxt=4
					kinxtadd=0.4
					refire*=1.8
					Makkankoicon='Makkankosappo.dmi'
					WaveIcon='Beam2.dmi'
					MaxKi=rand(90,160)
					RaceDescription="Often referred to as evil and cruel due to the rather stereotypical rulers that had arisen from this race, they are simply an ancient branch of Namekians who are not pure-hearted, but also cannot ascend."
					healmod=0.1
					zanzomod=5
					haszanzo=1
					ShinkenMod=0.2
					flightmod=5
					contents+=new/obj/Regenerate
					zenni+=rand(10,500)
					BPMod=2 //
					MaxBPpcnt=120
					MaxAnger=110
					KiMod=5
					PowMod=1.8
					StrMod=1.8
					SpdMod=1
					EndMod=1.4
					ResMod=1.25
					OffenseMod=1.5
					DefenseMod=1.3
					GravMod=0.5
					HPRegen=1.5
					KiRegen=0.7
					ZenkaiMod=0.5
					TrainMod=1
					MedMod=3
					SparMod=2
					Race="Ancient Namekian"
					RecordBP=rand(300,900)
					GravMastered=23
					techmod=4
					snj=0
					see_invisible=1
					ascat=13000000
				if("Legendary Saiyan")
					givepowerchance=0.2
					invismod=0.5
					UPMod*=0.5
					InclineAge=25
					DeclineAge=rand(49,51)
					DeclineMod=2
					ChargeState="8"
					Cblastpower*=3
					RaceDescription="Legendary Saiyans are a mutated variety of the latter, and are known for their tendencies to have uncontrollable anger, and they transform MUCH earlier than the normal Saiyans. The downfall to this is that all Legendary Saiyans, at some point in time, will either go insane from the transformation, or sometime before that. Regardless of that problem, they are -always- out of control and insane during the transformation, though it can be controlled during the Restrained transformation."
					zanzomod=1
					flightmod=2
					BPMod=10
					MaxKi=rand(8,12)
					KiMod=1
					PowMod=2
					StrMod=2
					SpdMod=0.6
					EndMod=2
					ResMod=1.5
					OffenseMod=1.2
					DefenseMod=1.1
					GravMod=1.5
					ZenkaiMod=9
					TrainMod=1
					MedMod=1
					SparMod=2
					Race="Saiyan"
					GravMastered=10
					techmod=1
					BLASTSTATE="20"
					CBLASTSTATE="16"
					BLASTICON='20.dmi'
					CBLASTICON='16.dmi'
					Class="Legendary"
					kinxt=5
					kinxtadd=0.5
					RecordBP=(AverageBP*0.9)*0.2
					refire*=2
					HPRegen*=0.8
					KiRegen*=0.8
					ShinkenMod=0.3
					MaxAnger=110
					OffenseMod*=1.2
					DefenseMod*=0.2
					hasssj=1
					ssjat=rand(100000,150000)
					ssjadd=60000000
					ssjmult=2
					GravMastered+=60
					ssjdrain=200
					ssjmod=1
					legendary=1
					ssj3able=0
					Omult=15
					BP_Unleechable=1
					Ochance=10000
					MysticMod=1.1
					MajinMod=1.35
				if("Majin")
					undelayed=1
					contents+=new/obj/Fly
					contents+=new/obj/Power_Control
					contents+=new/obj/KiAttacks/Basic
					givepowerchance=0.2
					bigformchance=0.1
					invismod=0.5
					UPMod*=1
					bursticon='All.dmi'
					burststate="5"
					BLASTSTATE="3"
					CBLASTSTATE="2"
					Space_Breath=1
					BLASTICON='3.dmi'
					CBLASTICON='2.dmi'
					ChargeState="4"
					InclineAge=50
					DeclineAge=130
					DeclineMod=0.5
					BP_Unleechable=1

					Makkankoicon='Makkankosappo.dmi'
					RaceDescription="Majins are a genetic anomaly spawned from a primordial substance fused with the genetics of a God and Demon. These beings are born with rather..erm..low intelligence, and not-so impressive stats. They also have the Death-Regenerative abilities of their Godly ancestor, and the energy skills of them to boot. Another rather important fact is that these beings can absorb living, or dead, people and take on part of their appearance, such as clothing, which is really just the mimicry they subconsciously use by shaping their body into the form of their victims."
					contents+=new/obj/Buu_Absorb
					zanzomod=1
					haszanzo=1
					zanzoskill=70
					ShinkenMod=3
					zenni+=rand(1,5)
					flightskill=50
					flightmod=1
					kinxt=-10
					kinxtadd=2
					MaxKi=200
					Pow=4
					Str=12
					Spd=10
					End=5
					Res=5
					Offense=15
					Defense=5
					BPMod=10
					MaxBPpcnt=100
					MaxAnger=100
					KiMod=4
					PowMod=3
					StrMod=2
					SpdMod=1.2
					EndMod=1.5
					ResMod=0.8
					OffenseMod=2
					DefenseMod=2
					GravMod=10
					HPRegen=4
					KiRegen=4
					ZenkaiMod=1
					TrainMod=1.1
					MedMod=1
					SparMod=1.8
					Race="Majin"
					spacebreather=1
					RecordBP=AverageBP
					refire*=0.75
					haszanzo=1
					zanzoskill=10
					kimanip=1.5
					GravMastered=250
					techmod=0.5
					zenni=rand(50,100)
				if("Negative Dragon")
					var/Choice=alert(src,"Choose Class","Click Next for More","One Star","Two Star","Next")
					switch(Choice)
						if("One Star")
							undelayed=1
							DeathRegen=5
							givepowerchance=2
							bigformchance=2
							invismod=0.5
							UPMod=5
							bursticon='All.dmi'
							burststate="5"
							BLASTSTATE="3"
							CBLASTSTATE="2"
							Space_Breath=1
							BLASTICON='3.dmi'
							CBLASTICON='2.dmi'
							ChargeState="4"
							InclineAge=25
							DeclineAge=974
							DeclineMod=0.5
							SAge=250
							Makkankoicon='Makkankosappo.dmi'
							zanzomod=10
							haszanzo=1
							zanzoskill=700
							ShinkenMod=3
							zenni+=rand(1,5)
							flightskill=50000
							flightmod=10
							kinxt=-10
							kinxtadd=0.5
							MaxKi=20000
							Pow=20
							Str=10
							Spd=10
							End=10
							Res=10
							Offense=15
							Defense=15
							BPMod=20
							MaxBPpcnt=100
							MaxAnger=100
							KiMod=5
							PowMod=3
							StrMod=1.5
							SpdMod=4
							EndMod=1.2
							ResMod=1.8
							OffenseMod=1.3
							DefenseMod=1.2
							GravMod=10
							HPRegen=15
							KiRegen=10
							ZenkaiMod=2
							TrainMod=1
							MedMod=1
							SparMod=3
							Race="Negative Dragon"
							usr.Class="1 Dragon"
							spacebreather=1
							RecordBP=AverageBP*(rand(11,15)/10)
							refire*=0.5
							haszanzo=1
							zanzoskill=10
							kimanip=1.5
							GravMastered=250
							techmod=2
							zenni=rand(500,600)
						if("Two Star")
							undelayed=1
							givepowerchance=2
							bigformchance=2
							invismod=0.5
							UPMod=5
							bursticon='All.dmi'
							burststate="5"
							BLASTSTATE="3"
							CBLASTSTATE="2"
							Space_Breath=1
							BLASTICON='3.dmi'
							CBLASTICON='2.dmi'
							ChargeState="4"
							InclineAge=25
							DeclineAge=974
							DeclineMod=0.5
							SAge=250
							Makkankoicon='Makkankosappo.dmi'
							zanzomod=10
							haszanzo=1
							zanzoskill=700
							ShinkenMod=3
							zenni+=rand(1,5)
							flightskill=50000
							flightmod=10
							kinxt=-10
							kinxtadd=0.5
							MaxKi=20000
							Pow=20
							Str=10
							Spd=10
							End=10
							Res=10
							Offense=15
							Defense=15
							BPMod=20
							MaxBPpcnt=100
							MaxAnger=100
							KiMod=5
							PowMod=3
							StrMod=1.5
							SpdMod=4
							EndMod=1.2
							ResMod=1.8
							OffenseMod=1.3
							DefenseMod=1.2
							GravMod=10
							HPRegen=15
							KiRegen=10
							ZenkaiMod=2
							TrainMod=1
							MedMod=1
							SparMod=3
							Race="Negative Dragon"
							usr.Class="2 Dragon"
							spacebreather=1
							RecordBP=AverageBP*(rand(11,15)/10)
							refire*=0.5
							haszanzo=1
							zanzoskill=10
							kimanip=1.5
							GravMastered=250
							techmod=2
							zenni=rand(500,600)
						if("Next")
							var/Choice2=alert(src,"Choose Class","Click Next for More","Three Star","Four Star")
							switch(Choice2)
								if("Three Star")
									undelayed=1
									givepowerchance=2
									bigformchance=2
									invismod=0.5
									UPMod=5
									bursticon='All.dmi'
									burststate="5"
									BLASTSTATE="3"
									CBLASTSTATE="2"
									Space_Breath=1
									BLASTICON='3.dmi'
									CBLASTICON='2.dmi'
									ChargeState="4"
									InclineAge=25
									DeclineAge=974
									DeclineMod=0.5
									SAge=250
									Makkankoicon='Makkankosappo.dmi'
									zanzomod=10
									haszanzo=1
									zanzoskill=700
									ShinkenMod=3
									zenni+=rand(1,5)
									flightskill=50000
									flightmod=10
									kinxt=-10
									kinxtadd=0.5
									MaxKi=20000
									Pow=20
									Str=10
									Spd=10
									End=10
									Res=10
									Offense=15
									Defense=15
									BPMod=20
									MaxBPpcnt=100
									MaxAnger=100
									KiMod=5
									PowMod=3
									StrMod=1.5
									SpdMod=4
									EndMod=1.2
									ResMod=1.8
									OffenseMod=1.3
									DefenseMod=1.2
									GravMod=10
									HPRegen=15
									KiRegen=10
									ZenkaiMod=2
									TrainMod=1
									MedMod=1
									SparMod=3
									Race="Negative Dragon"
									usr.Class="3 Dragon"
									spacebreather=1
									RecordBP=AverageBP*(rand(11,15)/10)
									refire*=0.5
									haszanzo=1
									zanzoskill=10
									kimanip=1.5
									GravMastered=250
									techmod=2
									zenni=rand(500,600)
								if("Four Star")
									undelayed=1
									givepowerchance=2
									bigformchance=2
									invismod=0.5
									UPMod=5
									bursticon='All.dmi'
									burststate="5"
									BLASTSTATE="3"
									CBLASTSTATE="2"
									Space_Breath=1
									BLASTICON='3.dmi'
									CBLASTICON='2.dmi'
									ChargeState="4"
									InclineAge=25
									DeclineAge=974
									DeclineMod=0.5
									SAge=250
									Makkankoicon='Makkankosappo.dmi'
									zanzomod=10
									haszanzo=1
									zanzoskill=700
									ShinkenMod=3
									zenni+=rand(1,5)
									flightskill=50000
									flightmod=10
									kinxt=-10
									kinxtadd=0.5
									MaxKi=20000
									Pow=20
									Str=10
									Spd=10
									End=10
									Res=10
									Offense=15
									Defense=15
									BPMod=20
									MaxBPpcnt=100
									MaxAnger=100
									KiMod=5
									PowMod=3
									StrMod=1.5
									SpdMod=4
									EndMod=1.2
									ResMod=1.8
									OffenseMod=1.3
									DefenseMod=1.2
									GravMod=10
									HPRegen=15
									KiRegen=10
									ZenkaiMod=2
									TrainMod=1
									MedMod=1
									SparMod=3
									Race="Negative Dragon"
									usr.Class="4 Dragon"
									spacebreather=1
									RecordBP=AverageBP*(rand(11,15)/10)
									refire*=0.5
									haszanzo=1
									zanzoskill=10
									kimanip=1.5
									GravMastered=250
									techmod=2
									zenni=rand(500,600)
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
					contents+=new/obj/Power_Control
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/KiAttacks/Negative_Karma_Ball
					contents+=new/obj/KiAttacks/Nouva_Star
					contents+=new/obj/KiAttacks/Eis_Beam
					contents+=new/obj/KiAttacks/Hurricane_Fury
					contents+=new/obj/KiAttacks/Pollute_Bomb
					contents+=new/obj/KiAttacks/Electric_Slime
					contents+=new/obj/Buu_Absorb
					RaceDescription="The Negative Dragons were spawned when too many wishes were used on the Magnitude_Spheres, causing them to come as a super powerful Dragon of their own star number."

				if("Bio-Android (Cell)")
					contents+=new/obj/Power_Control
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
					givepowerchance=1
					invismod=1
					UPMod*=1.5
					Space_Breath=1
					bursticon='All.dmi'
					burststate="2"
					InclineAge=25
					DeclineAge=57
					DeclineMod=5

					BLASTSTATE="22"
					ChargeState="7"
					CBLASTSTATE="8"
					BLASTICON='22.dmi'
					CBLASTICON='8.dmi'
					Makkankoicon='Makkankosappo.dmi'
					RaceDescription="Bio Androids are a rather odd race, as they are a combination of several, and have the ability to regenerate, so long as they have a single cell remaining that wasn't obliterated. Much like the rarer Majins, these beings can absorb living people or dead, but do not take on their appearance. It is rumoured that they can transcend into a more perfect form by absorbing very powerful Cyborgs and Androids, but rumors are rumors."
					contents+=new/obj/Bio_Absorb
					icon='Bio Android 1.dmi'
					haszanzo=1
					zanzoskill=80
					ShinkenMod=1
					ShinkenMastery=2
					zenni+=rand(500,700)
					flightskill=10
					flightmod=10
					kimanip=2
					kinxt=1
					kinxtadd=1
					MaxKi=1000
					Pow=15
					Str=10
					Spd=10
					End=10
					Res=10
					Offense=10
					Defense=10
					BPMod=2
					MaxBPpcnt=125
					MaxAnger=125
					KiMod=1.5
					PowMod=1.4
					StrMod=1.4
					SpdMod=1.5
					EndMod=1
					ResMod=1
					OffenseMod=1.2
					DefenseMod=1.2
					GravMod=3
					GravMastered=70
					HPRegen=2
					KiRegen=1.5
					ZenkaiMod=1.5
					TrainMod=1.1
					MedMod=1.5
					SparMod=1.8
					Race="Bio-Android"
					spacebreather=1
					RecordBP=(AverageBP*0.9)*0.2
					haszanzo=1
					zanzoskill=10
					techmod=1
					contents+=new/obj/Regenerate
				if("Meta")
					invismod=4
					DeathRegen=2
					bursticon='All.dmi'
					ChargeState="1"
					burststate="2"
					BLASTSTATE="1"
					CBLASTSTATE="20"
					BLASTICON='1.dmi'
					CBLASTICON='20.dmi'
					InclineAge=25
					RaceDescription="Description: The Robotic-like lifeforms that inhabit the Big Gete Star, they are nearly as advanced as Intelijins and use a Core Computer to create organic copies of themselves, being able to inhabit the copy at will, although the copies are not very strong. Not only are they intellectual, but they are great at using energy. Their power is quite high as well, and their skills also excel above normal races."
					kinxt=0
					kinxtadd=0.5
					ITskill=10
					ITMod=1
					healmod=2
					zanzomod=10
					zanzoskill=5
					haszanzo=1
					ShinkenMod=5
					flightmod=10
					flightskill=10
					zenni+=rand(700,1000)
					MaxBPpcnt=200
					MaxAnger=120
					MaxKi=rand(100,120)
					KiMod=1.5
					PowMod=2
					StrMod=1.2
					SpdMod=1.2
					EndMod=0.8
					ResMod=2
					OffenseMod=2
					DefenseMod=1.75
					GravMod=1
					HPRegen=2
					KiRegen=2
					ZenkaiMod=0.5
					TrainMod=1.5
					MedMod=1
					SparMod=2
					Race="Meta"
					RecordBP=rand(100,300)
					GravMastered=25
					techmod=3.5
					contents+=new/obj/Telepathy
					contents+=new/obj/items/Sword
					DeclineAge=90
					GravMod=5
					BPMod=1.8
				if("Genie")
					givepowerchance=2
					invismod=2
					ChargeState="9"
					precognitive=1
					InclineAge=25
					DeclineAge=rand(60,65)
					DeclineMod=1
					bursticon='All.dmi'
					burststate="2"
					BLASTSTATE="19"
					CBLASTSTATE="20"
					BLASTICON='19.dmi'
					CBLASTICON='20.dmi'
					Cblastpower*=10
					RaceDescription="Genii are a race of beings who take some characteristics of Gods, such as their energy abilities and observation powers, and the skills of Humans. Not much else is impressive about this race, aside from being Mr. Popo's children."
					zanzomod=5
					ShinkenMod=3
					flightmod=2
					flightskill=100
					kinxt=0
					kinxtadd=1
					zenni+=rand(1,50)
					BPMod=1.2
					MaxBPpcnt=110
					MaxAnger=120
					MaxKi=rand(8,12)
					KiMod=1.5
					PowMod=2
					StrMod=1
					SpdMod=2
					EndMod=1
					ResMod=2
					OffenseMod=2
					DefenseMod=1.75
					Pow+=3*PowMod
					Str+=1*StrMod
					Spd+=3*SpdMod
					End+=1*EndMod
					Res+=2*ResMod
					Defense+=5.5*DefenseMod
					MaxKi+=40*KiMod
					GravMod=1.5
					kimanipmod*=3
					HPRegen=1
					KiRegen=2
					ZenkaiMod=1
					TrainMod=1
					MedMod=3
					SparMod=1.5
					Race="Genie"
					RecordBP=rand(8,15) //250 to 500 full grown...
					GravMastered=23
					techmod=2
					contents+=new/obj/Telepathy
					contents+=new/obj/Sense
					contents+=new/obj/Sense2
					contents+=new/obj/Sense3
					contents+=new/obj/Observe
					see_invisible=1
				if("Kanassa-Jin")
					givepowerchance=2
					invismod=2
					ChargeState="9"
					precognitive=1
					InclineAge=25
					DeclineAge=rand(60,65)
					DeclineMod=1
					bursticon='A_Kanassaburst.dmi'
					burststate="2"
					BLASTSTATE="19"
					CBLASTSTATE="20"
					BLASTICON='19.dmi'
					CBLASTICON='20.dmi'
					Cblastpower*=10
					RaceDescription="This is a highly psychic race that starts with a lot of psychic skills, such as all 3 levels of sense, telepathy, and the power to observe People no matter how far away they are, they also have the passive skill to sense what their opponent will do next, causing them to have great defense and also the ability to dodge any blasts except those fired at super close range. They have very forceful ki like a Human, but they are not very resistant to ki, they also have above average max ki but their regeneration is only average. They may have the greatest defense of any other race due to the precognitive abilities. They train about half as fast as a Low-Class Saiyan and Ramek starting out. But their full potential for BP is near a Super Saiyan 2, like many other races full BP potentials are."
					zanzomod=5
					ShinkenMod=3
					flightmod=1
					flightskill=100
					kinxt=0
					kinxtadd=1
					zenni+=rand(100,250)
					BPMod=1.65
					MaxBPpcnt=110
					MaxAnger=120
					MaxKi=rand(10,12)
					KiMod=1.5
					PowMod=2
					StrMod=1
					SpdMod=2
					EndMod=0.8
					ResMod=2
					OffenseMod=1.5
					DefenseMod=2
					Pow+=3*PowMod
					Str+=1*StrMod
					Spd+=3*SpdMod
					End+=1*EndMod
					Res+=2*ResMod
					Defense+=5*DefenseMod
					MaxKi+=10*KiMod
					GravMod=1.5
					HPRegen=1
					KiRegen=2
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=2
					Race="Kanassa-Jin"
					RecordBP=rand(90,250) //250 to 500 full grown...
					GravMastered=23
					techmod=2
					contents+=new/obj/Telepathy
					contents+=new/obj/Sense
					contents+=new/obj/Sense2
					contents+=new/obj/Sense3
					contents+=new/obj/Observe
					see_invisible=1
				if("1/16th Saiyan (Ukog Jr)")
					givepowerchance=1
					invismod=1
					UPMod*=1.5
					bursticon='All.dmi'
					ChargeState="4"
					burststate="2"
					WaveIcon='Beam3.dmi'
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.8
					RaceDescription="These guys are just like Humans in base in every aspect, except they have traded 10% offense for 10% endurance. They have an ascension that is half as strong as a Human's, but they also have the Super Saiyan form very early, and better yet their form has no drain. Super Saiyan One is the highest form they can attain. They do not learn any Human-only techniques such as Third-Eye. Also they are only half as good with technology as a real Human, but thats still twice as good as a Saiyan is in technology."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(1,50)
					BPMod=1.2
					MaxBPpcnt=110
					MaxAnger=150
					KiMod=1.3
					MaxKi=0.1
					if(Parent_Pow>0&&Parent_Str>0&&Parent_Spd>0&&Parent_End>0&&Parent_Res>0&&Parent_Off>0&&Parent_Def>0)
						PowMod=Parent_Pow
						StrMod=Parent_Str
						SpdMod=Parent_Spd
						EndMod=Parent_End
						ResMod=Parent_Res
						OffenseMod=Parent_Off
						DefenseMod=Parent_Def
					else
						PowMod=2
						StrMod=1
						SpdMod=2
						EndMod=1.1
						ResMod=2
						OffenseMod=1.8
						DefenseMod=2
					GravMod=1
					HPRegen=3
					KiRegen=3
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.65
					Race="1/16th Saiyan"
					RecordBP=3
					GravMastered=1
					techmod=2
					hasssj=1
					ssjat=rand(800,1200)
					ssjadd=10000
					ssjmult=2
					ssjdrain=300
					ssjmod=10
					Offense=10*OffenseMod
					Defense=10*DefenseMod
				if("Ogre")
					contents+=new/obj/Body_Expand
					givepowerchance=1
					invismod=1
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='31.dmi'
					BLASTSTATE="31"
					CBLASTICON='35.dmi'
					CBLASTSTATE="35"
					InclineAge=25
					DeclineAge=150
					DeclineMod=1
					refire*=1
					RaceDescription="Ogres are a large, hardy, and rather stupid race. They do, though, learn the ability to teleport through rifts at some point of energy levels, but other than that...they can resist most energy attacks, deal a lot of damage, and are slow."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=1
					kinxt=10
					kinxtadd=5
					healmod=2.5
					zanzomod=2
					ShinkenMod=2
					flightmod=1
					zenni+=900
					BPMod=2.25
					MaxBPpcnt=110
					MaxAnger=200
					KiMod=1
					MaxKi=100
					PowMod=0.5
					StrMod=3.4
					SpdMod=0.4
					EndMod=2.5
					ResMod=1.2
					OffenseMod=3
					DefenseMod=1
					GravMod=1.1
					HPRegen=2
					KiRegen=1.2
					ZenkaiMod=3
					TrainMod=2
					MedMod=0.5
					SparMod=3
					Race="Ogre"
					RecordBP=rand(80,120)
					GravMastered=60
					techmod=1
					icon='ogre base.dmi'
					haszanzo=1
					zanzoskill=1
				if("Demigod (Ubilo)")
					givepowerchance=1
					invismod=0.9
					UPMod*=1.5
					WaveIcon='Beam2.dmi'
					bursticon='All.dmi'
					ChargeState="8"
					burststate="2"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(95,105)
					DeclineMod=1
					refire*=1
					ITMod=2
					kinxt=20
					kinxtadd=0.3
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(100,500)
					BPMod=2.75
					MaxBPpcnt=110
					MaxAnger=140
					KiMod=1.3
					MaxKi=50
					PowMod=1.2
					StrMod=3
					SpdMod=1.5
					EndMod=2
					ResMod=1.7
					OffenseMod=1.2
					DefenseMod=2
					GravMod=1
					HPRegen=3
					KiRegen=1.5
					ZenkaiMod=1
					TrainMod=4
					MedMod=2
					SparMod=2
					Race="Demigod"
					RecordBP=rand(20,100)
					GravMastered=50
					techmod=1
					Offense=10*OffenseMod
					Defense=10*DefenseMod
					RaceDescription="Demi Gods are the half-breed spawn of Gods and Humans, and are very, very, skilled in combative skills. Unlike their Godly parents, however, they cannot regenerate from death and are very much mortal. Most of them are quite slow in terms of speed, but make up for it in offensive and defensive skills."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0.3
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(500,500)
					MaxBPpcnt=110
					MaxAnger=140
					KiMod=1.3
					MaxKi=50
					GravMod=1
					HPRegen=3
					KiRegen=1.5
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.65
					Race="Demigod"
					RecordBP=rand(80,124)
					GravMastered=50
					techmod=1
					Offense=10*OffenseMod
					Defense=10*DefenseMod
				if("Spicer (Garlic)")
					givepowerchance=0.5
					invismod=1.5
					UPMod*=1.5
					bursticon='All.dmi'
					ChargeState="8"
					burststate="5"
					BLASTSTATE="22"
					CBLASTSTATE="26"
					BLASTICON='22.dmi'
					CBLASTICON='26.dmi'
					InclineAge=25
					DeclineAge=rand(120,150)
					DeclineMod=0.5
					RaceDescription="Spicers are aliens that come from the Hell 'star' I guess, their racial ability involves expanding their size to increase their power, and they are better at it than anyone. When the Hell star comes near to them their power increases greatly, but this happens very rarely though it lasts quite a while when it comes near. Spicers greatest attribute is endurance, with their second attribute most likely being offense, and while in their base form their force is very good too, but due to their slowness in their big form their overall force is lessened. They are especially poor in defense and ki regeneration. They can also conjure demons from the underworld."
					Makkankoicon='Makkankosappo3.dmi'
					kinxt=0
					kinxtadd=1
					ITskill=1
					ITMod=0.5
					healmod=0.5
					zanzomod=1
					zanzoskill=1
					haszanzo=1
					ShinkenMod=1
					flightmod=1
					flightskill=5
					zenni+=rand(100,200)
					BPMod=1.4
					MaxBPpcnt=110
					MaxAnger=130
					MaxKi=rand(100,110)
					KiMod=3
					PowMod=1
					StrMod=1.5
					SpdMod=1.5
					EndMod=2
					ResMod=1.5
					OffenseMod=1
					DefenseMod=0.7
					GravMod=5
					HPRegen=1
					KiRegen=1
					ZenkaiMod=0.6
					TrainMod=1.1
					MedMod=1.2
					SparMod=1.5
					Race="Spicer"
					RecordBP=rand(10,20)
					GravMastered=100
					techmod=0.5
					Offense=10*OffenseMod
					Defense=10*DefenseMod
				if("God")
					contents+=new/obj/Power_Control
					givepowerchance=1
					invismod=1.5
					UPMod*=1
					bursticon='All.dmi'
					ChargeState="1"
					burststate="2"
					BLASTSTATE="1"
					CBLASTSTATE="20"
					BLASTICON='1.dmi'
					CBLASTICON='20.dmi'
					InclineAge=25
					DeclineAge=rand(120,150)
					DeclineMod=0.5
					RaceDescription="Gods are what would be the ultimate beings of the universe, if they were not as lazy as they were. They have a very high battle power modifier, and a very good starting power, as well as great stats and the ability to regenerate from attacks that would normally kill people. They can reverse death and teleport, yes teleport, from planet to planet and even between the Afterlife and the Living Realm. They are very fickle in nature, and can be good and benevolent one minute, and evil and coniving the next. Some Gods align themselves with Demons due to their attraction to power, and some are the pinnacle of Good ideals, much like the true God."
					kinxt=0
					kinxtadd=0.9
					ITskill=10
					ITMod=0.5
					healmod=2
					zanzomod=10
					zanzoskill=5
					haszanzo=1
					ShinkenMod=5
					flightmod=10
					flightskill=10
					zenni+=rand(100,200)
					BPMod=3
					MaxBPpcnt=200
					MaxAnger=120
					MaxKi=rand(100,120)
					KiMod=3
					PowMod=2
					StrMod=1.5
					SpdMod=2
					EndMod=2
					ResMod=1.5
					OffenseMod=1
					DefenseMod=1.5
					GravMod=1
					HPRegen=2
					KiRegen=4
					ZenkaiMod=0.5
					TrainMod=1.1
					MedMod=3.3
					SparMod=1.5
					Race="God"
					DeathRegen=2.5
					RecordBP=rand(100,800)
					GravMastered=10
					techmod=0.5
					contents+=new/obj/Telepathy
					see_invisible=1
				if("Raikamen")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(80,85)
					DeclineMod=1
					refire*=0.5
					RaceDescription="Raikamen are for all intensive purposes Saiyan training dummies, They are Planted into the ground and bread for only three reasons, To fight...to kill...and to serve the Saiyans though they often will even kill there owners as well,as some do go rouge quite often, They are strong but no where near the power of a Saiyan though starting off they easily are stronger then Namekian and Humans and most  other races...Physically though they are slow though with there KI they pack quite a punch and even when taken down they dont stay down long also they are well known for there deadly self destruct self destruct technique....Do you want this race?"
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=3
					zanzomod=5
					ShinkenMod=2
					flightmod=10
					zenni+=rand(1,50)
					BPMod=1.2
					MaxBPpcnt=110
					MaxAnger=125
					KiMod=2.6
					kimanipmod*=3
					MaxKi=60
					PowMod=2
					StrMod=2
					SpdMod=1
					EndMod=1
					ResMod=2
					OffenseMod=1
					DefenseMod=1
					GravMod=1
					HPRegen=2.5
					KiRegen=2.5
					ZenkaiMod=2.5
					TrainMod=1.2
					MedMod=4
					SparMod=1.5
					Race="Raikamen"
					icon='Saibaman - Form 1.dmi'
					RecordBP=50
					GravMastered=5
					ascat=1000000
					techmod=1
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
				if("Torndat")
					contents+=new/obj/Fly
					givepowerchance=1
					invismod=10
					UPMod*=1
					bursticon='All.dmi'
					ChargeState="5"
					burststate="2"
					BLASTSTATE="7"
					BLASTICON='7.dmi'
					CBLASTICON='8.dmi'
					CBLASTSTATE="8"
					InclineAge=25
					DeclineAge=rand(90,100)
					DeclineMod=1
					RaceDescription="Torndats are weak, frail, and rather unimpressive. Even with these drawbacks, they are -the- fastest race in existance, with lower delays on attacks and energy skills, and have the natural ability to instantly move to anyone they have met and comitted to memory."
					Makkankoicon='Makkankosappo.dmi'
					kinxt=20
					kinxtadd=0
					ITskill=2
					ITMod=5
					healmod=1
					zanzomod=5
					zanzoskill=10
					haszanzo=1
					ShinkenMod=5
					flightmod=5
					zenni+=rand(1,50)
					BPMod=1.2
					MaxBPpcnt=200
					MaxAnger=105
					MaxKi=rand(80,135)
					KiMod=2
					PowMod=1.5
					StrMod=1
					SpdMod=3
					EndMod=0.9
					ResMod=1.1
					OffenseMod=1.5
					DefenseMod=1.5
					orefire=0.01
					GravMod=0.9
					HPRegen=2
					KiRegen=2
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.5
					Race="Torndat"
					RecordBP=rand(100,300)
					GravMastered=23
					techmod=0.5
					contents+=new/obj/Shunkan_Ido
					contents+=new/obj/Telepathy
					see_invisible=1
				if("Android")
					undelayed=1
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
					givepowerchance=0
					invismod=0.5
					Space_Breath=1
					UPMod*=0.5
					bursticon='All.dmi'
					burststate="5"
					ChargeState="2"
					BLASTSTATE="10"
					CBLASTSTATE="11"
					BLASTICON='10.dmi'
					CBLASTICON='11.dmi'
					InclineAge=25
					DeclineAge=130
					Space_Breath=1
					DeclineMod=5

					RaceDescription="Androids are a race similar to Cyborgs, except that they are 100% robotic. Another difference is that they are much weaker at birth then their organic counterparts, and have a MUCH higher endurance ability than them. They also absorb energy skills, but also can absorb life-forms, which most Cyborgs are incapable of doing. They have lower recovery abilities as well, but have a chance to be rebuilt in the Large Space Station if they are destroyed."
					Makkankoicon='Makkankosappo4.dmi'
					kinxt=-5
					kinxtadd=1.2
					ITMod=0.5
					healmod=0.01
					zanzomod=0.5
					zanzoskill=50
					haszanzo=1
					ShinkenMod=0.2
					flightmod=0.5
					flightskill=100
					zenni+=rand(1,500)
					BPMod=1.65
					MaxBPpcnt=100
					MaxAnger=105
					MaxKi=rand(800,1200)
					KiMod=5
					PowMod=0.9
					Str=rand(15,25)
					Spd=rand(12,22)
					End=20
					Pow=rand(9,90)
					Offense=rand(10,100)
					Defense=rand(10,100)
					StrMod=1.5
					SpdMod=1.5
					EndMod=3
					ResMod=1
					OffenseMod=1
					DefenseMod=1
					GravMod=3
					HPRegen=0.3
					KiRegen=0.3
					ZenkaiMod=0.1
					TrainMod=0.8
					MedMod=4
					SparMod=1.2
					Race="Android"
					spacebreather=1
					RecordBP=70
					GravMastered=200
					techmod=1
					contents+=new/obj/Absorb_Android
					contents+=new/obj/Sense
				if("Quarter-Saiyan (Pan)")
					givepowerchance=1
					invismod=1
					UPMod*=2
					bursticon='All.dmi'
					burststate="2"
					BLASTSTATE="19"
					CBLASTSTATE="24"
					BLASTICON='19.dmi'
					CBLASTICON='24.dmi'
					ChargeState="9"
					RaceDescription="Quarter Saiyan's are the offspring of Earth Half-Saiyans and Humans, A Vegeta Half-Saiyan and a Human on the other hand would make what is basically another Vegeta Half-Saiyan. Quarter Saiyans have 1.7x BP mod, which is 1.7x higher than a Human, they have no forms, they share many human stats only with some moderately lowered Offense and Defense, and moderately lower flight, Shinken, and zanzoken mastery, but they are just as fast, and have just as powerful and efficient energy and regenerate as fast as a Human as well. Their anger is the same as an Earth Half-Saiyan, but combined with their ability to powerup high and fast like a Human and with their high energy and health regeneration like a Human, they can reach higher maximum BP when angry and powered up, but their base when calm and at 100% power is lower than that of a Super Saiyan one. Once meeting certain secret requirements a Quarter Saiyan's BP mod will double and they will become a little weaker than a Super Saiyan 2, this BP Mod boost is just like a Human's ascension, except quite a bit weaker, an ascended Human in base will be stronger than an Ascended Quarter Saiyan in base, but the Quarter Saiyan's anger is MUCH higher than a Human's. Also, they cant attack or fire energy quite as fast as a Human, but it is still faster than a Saiyan, it is somewhere in the middle."
					Makkankoicon='Makkankosappo4.dmi'
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.9
					ITMod=1
					kinxt=10
					kinxtadd=0.5
					healmod=1
					zanzomod=3
					ShinkenMod=1.5
					flightmod=3
					BPMod=1.7
					MaxBPpcnt=300
					MaxAnger=500
					MaxKi=rand(15,20)
					KiMod=1.3
					if(Parent_Pow>0&&Parent_Str>0&&Parent_Spd>0&&Parent_End>0&&Parent_Res>0&&Parent_Off>0&&Parent_Def>0)
						PowMod=Parent_Pow
						StrMod=Parent_Str
						SpdMod=Parent_Spd
						EndMod=Parent_End
						ResMod=Parent_Res
						OffenseMod=Parent_Off
						DefenseMod=Parent_Def
					else
						PowMod=2
						StrMod=1
						SpdMod=2
						EndMod=1
						ResMod=1.2
						OffenseMod=1.5
						DefenseMod=1.5
					GravMod=1
					HPRegen=3
					KiRegen=3
					ZenkaiMod=1
					TrainMod=1.2
					MedMod=2
					SparMod=1.65
					Race="Quarter-Saiyan"
					RecordBP=rand(80,4000) //25 to 100'000 grown...
					GravMastered=2
					techmod=3
					zenni+=rand(20,100)
					Offense=30*OffenseMod
					Defense=30*DefenseMod
				if("Konatsu-Jin")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.8
					RaceDescription="Konatsu are a lot like Humans. They have much more BP than a Human though. They arent as good with technology, they dont heal as fast, they dont recover energy as fast, they dont power up as fast, their blasts are over-all weaker, their blasts level increases slower, and they dont learn as advanced ki techniques as Humans. However, they possess natural ability to heal others like a Namekian does, and they are a very mystical People who  more from meditation than even a Human, they are a lot more energy resistant than Humans and also a bit more endurant to melee damage. They are one of the few races who can observe People anywhere in the universe."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=30
					kinxtadd=0
					healmod=4
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(1,50)
					BPMod=1
					MaxBPpcnt=110
					MaxAnger=150
					KiMod=2
					kimanipmod*=2
					MaxKi=1
					PowMod=1
					StrMod=1
					SpdMod=2
					EndMod=1.2
					ResMod=3
					OffenseMod=2
					DefenseMod=2
					GravMod=1
					HPRegen=2
					KiRegen=2
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=2
					Race="Konatsu-Jin"
					RecordBP=50
					GravMastered=23
					techmod=2
					contents+=new/obj/Heal
					contents+=new/obj/Observe
				if("Human")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.8
					RaceDescription="Humans, they are definitely the weakest characters starting out, but with training they can become extremely good at whatever they want (A LOT of training, at first). They master skills very easily at later levels. Humans do not  power as fast as Saiyans, Namekians, Half-Saiyans, or ANY race for that matter at first, and definitely cannot match the starting powers of Demons, Changelings, Aliens, etc, but they more than make up for it in other ways if your up to the hard task of training them properly. Like Intelijins they can Upgrade androids as well as many other machines, but not usually as good."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(1,50)
					BPMod=1
					MaxBPpcnt=110
					MaxAnger=150
					KiMod=2
					kimanipmod*=2
					MaxKi=1
					PowMod=2
					StrMod=1
					SpdMod=2
					EndMod=1
					ResMod=2
					OffenseMod=1.5
					DefenseMod=1.5
					GravMod=1
					HPRegen=3
					KiRegen=3
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.65
					Race="Human"
					RecordBP=5
					GravMastered=1
					ascat=rand(980000,3500000)
					techmod=4
				if("Shapeshifter")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=2.3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.5
					RaceDescription="Shapeshifters are basically yamchas little cat friend, though he really wasnt a cat they can take the form of anyone or thing they see at will, Also being ever can tell what it is they really do look like because at a moments notice it could change, They arnt very skilled physically but are decent useing there KI...Perhaps there best attribute is that they can escape any situation by looking like and sounding like another perfectly."
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=10
					zenni+=rand(1,50)
					BPMod=1.1
					MaxBPpcnt=110
					MaxAnger=125
					KiMod=2.6
					kimanipmod*=3
					MaxKi=60
					PowMod=2
					StrMod=1.5
					SpdMod=1
					EndMod=2
					ResMod=0.5
					OffenseMod=2
					DefenseMod=2
					GravMod=1
					HPRegen=4
					KiRegen=5
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.65
					Race="Shapeshifter"
					RecordBP=4
					GravMastered=1
					ascat=1000000
					techmod=4
					contents+=new/obj/Imitation
					contents+=new/obj/Permanent_Imitation
					contents+=new/obj/Fly
				if("Spirit Doll (Chiaotzu)")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.5
					RaceDescription="Spirit Dolls are like Humans with their stats rearranged. First thing you'll probably notice is lower BP , roughly 1/3rd less than a Human, but the reason for that is because they are power-up masters, perhaps even better than the Gods themselves, their energy recovery is faster than a Human by quite a bit, and they have far more energy as well. You will notice a severe cut in their strength, but their attack twice as fast, making them deal the same melee damage over time as a Human, and even more over time in energy attacks. Their apparent weakness can bring out hidden advantages, even though they cant lift very much they will have an easier time finding suitable weights, which would amplify their training just as much as the heavier ones would for someone who can lift much more, but also when an opponent is superior in BP to you, you will  twice as much from it as well. So they are not as weak as they may seem. Also they can self destruct from the start"
					Makkankoicon='Makkankosappo4.dmi'
					ITMod=2
					kinxt=20
					kinxtadd=0
					healmod=1
					zanzomod=5
					ShinkenMod=2
					flightmod=10
					zenni+=rand(1,50)
					BPMod=1
					MaxBPpcnt=110
					MaxAnger=125
					KiMod=4
					kimanipmod*=3
					MaxKi=60
					PowMod=2
					StrMod=0.8
					SpdMod=2
					EndMod=0.8
					ResMod=2
					OffenseMod=2
					DefenseMod=2
					GravMod=1
					HPRegen=3
					KiRegen=3
					ZenkaiMod=1
					TrainMod=1
					MedMod=4
					SparMod=1.65
					Race="Spirit Doll"
					RecordBP=2
					GravMastered=1
					ascat=3600000
					techmod=4
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
				if("Intelijin")
					givepowerchance=0.2
					invismod=1
					bursticon='All.dmi'
					burststate="5"
					BLASTSTATE="5"
					BLASTICON='5.dmi'
					CBLASTICON='6.dmi'
					CBLASTSTATE="6"
					ChargeState="6"
					InclineAge=25
					DeclineAge=rand(65,70)
					DeclineMod=2
					RaceDescription="Intelijins are a peaceful race and have developed great technology that most other races are dependant on. Intelijins can be compared to humans in many ways, they are like humans who evolved on a far harsher Planet, and who are a bit better at dealing with technology. Intelijins can use Upgrade on Androids and they can also make any other race IN TO an Cyborg a lot like #17 & 18, if that person agrees to it. In their natural bodies Intelijins are really bad fighters, but thats why they can turn themselves into Androids."
					Makkankoicon='Makkankosappo3.dmi'
					ITMod=2
					kinxt=10
					kinxtadd=1
					healmod=0.5
					zanzomod=2
					ShinkenMod=2
					flightmod=1.5
					zenni+=rand(50,112)
					BPMod=1
					MaxBPpcnt=105
					MaxAnger=140
					MaxKi=rand(10,12)
					KiMod=1.5
					PowMod=2
					StrMod=0.9
					SpdMod=1.2
					EndMod=0.8
					ResMod=1
					OffenseMod=2
					DefenseMod=2
					GravMod=1
					HPRegen=1.5
					KiRegen=2
					ZenkaiMod=1.5
					TrainMod=1
					MedMod=1.2
					SparMod=1.65
					Race="Intelijin"
					RecordBP=5
					GravMastered=5
					techmod=5
					zenni+=500
				if("Namekian")
					see_invisible=1
					var/Choice=alert(src,"A Namekian can choose which basic ability they want to start with.","","Power Control","Fly","Basic Blast")
					switch(Choice)
						if("Power Control") contents+=new/obj/Power_Control
						if("Fly") contents+=new/obj/Fly
						if("Basic Blast") contents+=new/obj/KiAttacks/Basic
					givepowerchance=10
					invismod=1.2
					UPMod*=3
					bursticon='All.dmi'
					burststate="2"
					BLASTSTATE="6"
					ChargeState="1"
					CBLASTSTATE="20"
					BLASTICON='6.dmi'
					CBLASTICON='20.dmi'
					Cblastpower*=2
					InclineAge=25
					DeclineAge=130
					DeclineMod=0.5
					kinxt=8
					kinxtadd=0.8
					refire*=0.9
					Makkankoicon='Makkankosappo.dmi'
					WaveIcon='Beam3.dmi'
					MaxKi=rand(20,30)
					bigformchance=2
					RaceDescription="Namekians most noticeable trait might be the ability to regenerate health quickly. Namekians  power up to par with Saiyans and some other 'Warrior Races', but desire peace more than anything else. They are very fast and very skilled, a potential weakness may be that they cannot get very much power from anger like some races, and cannot resist strong attacks very well compared to some races. And unlike Saiyans they are noticeably more skilled in energy skills."
					healmod=1
					zanzomod=5
					haszanzo=1
					ShinkenMod=0.5
					flightmod=5
					flightskill=10
					zenni+=rand(0,5)
					BPMod=1.8
					MaxBPpcnt=150
					MaxAnger=100
					KiMod=3
					kimanipmod*=2
					PowMod=1.8
					StrMod=1
					SpdMod=1.4
					EndMod=0.7
					ResMod=1.4
					OffenseMod=1.2
					DefenseMod=1.4
					GravMod=0.8
					HPRegen=5
					KiRegen=1.4
					ZenkaiMod=0.5
					TrainMod=1
					MedMod=5
					SparMod=1.5
					CanRegen=2
					Race="Namekian"
					RecordBP=rand(20,100)
					GravMastered=10
					ascat=8300000
					snjat/=100
					snjat*=rand(95,105)
					techmod=2
				if("New Ramek")
					see_invisible=1
					var/Choice=alert(src,"A Namekian can choose which basic ability they want to start with.","","Power Control","Fly","Basic Blast")
					switch(Choice)
						if("Power Control") contents+=new/obj/Power_Control
						if("Fly") contents+=new/obj/Fly
						if("Basic Blast") contents+=new/obj/KiAttacks/Basic
					givepowerchance=10
					invismod=1.2
					UPMod*=3
					bursticon='All.dmi'
					burststate="2"
					BLASTSTATE="6"
					ChargeState="1"
					CBLASTSTATE="20"
					BLASTICON='6.dmi'
					CBLASTICON='20.dmi'
					Cblastpower*=2
					InclineAge=25
					DeclineAge=130
					DeclineMod=0.5
					kinxt=8
					kinxtadd=0.8
					refire*=0.9
					Makkankoicon='Makkankosappo.dmi'
					WaveIcon='Beam3.dmi'
					MaxKi=rand(20,30)
					bigformchance=2
					RaceDescription="Namekians most noticeable trait might be the ability to regenerate health quickly. Namekians  power up to par with Saiyans and some other 'Warrior Races', but desire peace more than anything else. They are very fast and very skilled, a potential weakness may be that they cannot get very much power from anger like some races, and cannot resist strong attacks very well compared to some races. And unlike Saiyans they are noticeably more skilled in energy skills."
					healmod=1
					zanzomod=5
					haszanzo=1
					ShinkenMod=0.5
					flightmod=5
					flightskill=10
					zenni+=rand(0,5)
					BPMod=1.8
					MaxBPpcnt=150
					MaxAnger=100
					KiMod=3
					kimanipmod*=2
					PowMod=1.8
					StrMod=1
					SpdMod=1.4
					EndMod=0.7
					ResMod=1.4
					OffenseMod=1.2
					DefenseMod=1.4
					GravMod=0.8
					HPRegen=5
					CanRegen=1
					KiRegen=1.4
					ZenkaiMod=0.5
					TrainMod=1
					MedMod=5
					SparMod=1.5
					Race="New Namekian"
					RecordBP=src.Father_BP
					GravMastered=20
					snjat/=10
					techmod=2
				if("Space Pirate (Bojack)")
				 contents+=new/obj/KiAttacks/Basic
				 contents+=new/obj/Fly
				 givepowerchance=1
				 Race="Space Pirate (Bojack)"
				 Space_Breath=1
				 InclineAge=25
				 DeclineAge=rand(70,78)
				 DeclineMod=2
				 BLASTSTATE="18"
				 CBLASTSTATE="17"
				 BLASTICON='18.dmi'
				 CBLASTICON='17.dmi'
				 ChargeState="6"
				 WaveIcon='Beam1.dmi'
				 Cblastpower*=14
				 techmod=3
				 zanzoskill+=4
				 bojack=1
				 haszanzo=1
				 ShinkenMod=2
				 flightmod=3
				 flightskill+=14
				 kinxt=10
				 kinxtadd=1
				 BP_Unleechable=1
				 zenni+=rand(2000,7000)
				 MaxKi=rand(30,70)
				 BPMod=10
				 MaxBPpcnt=105
				 MaxAnger=100
				 KiMod=2
				 PowMod=1.5
				 StrMod=3
				 SpdMod=0.8
				 EndMod=2
				 ResMod=1.5
				 OffenseMod=1.4
				 DefenseMod=1.4
				 GravMod=4
				 GravMastered+=98
				 HPRegen=2
				 KiRegen=1.6
				 ZenkaiMod=5
				 TrainMod=2.5
				 MedMod=2
				 SparMod=3
				 RecordBP=AverageBP*(rand(11,12)/10)
				 ShinkenMod*=0.5
				 UPMod*=0.5
				 ssjat*=7*(rand(800,1200)/1000)
				 ssjmult=2
				 ssjdrain=100
				 ssjadd=12000000
				 ssjmod*=2
				 ssj2at*=rand(90,110)/100
				 RaceDescription="Anyone whos watched the show knows who's race this is.This is the very powerful yet feared race of space pirates, They are a nomadic race that only wants a few things, To steal from others for there own  and to rule with an Iron fist...But they are very talented as well witht he same tech abilities as the Tsu race they also are very powerful with ere fighting ability and KI, And become more thethen an even match for a super Saiyan when they do transform."
				if("Space Pirate")
					var/SUPA=rand(1,8)
					if(SUPA==1||canomega)
						var/Choice=alert(src,"Choose Class","","Omega","Epsilon","Low-Class")
						switch(Choice)
							if("Omega")
								givepowerchance=1
								Race="Space Pirate"
								Class="Omega"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=3
								zanzomod=6
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=3
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(50,150)
								BPMod=4
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.6
								StrMod=2.5
								SpdMod=1
								EndMod=1
								ResMod=1.2
								OffenseMod=1.8
								DefenseMod=1.2
								GravMod=9
								GravMastered+=18
								HPRegen=1
								KiRegen=0.5
								ZenkaiMod=9
								TrainMod=2
								MedMod=1
								SparMod=2
								RecordBP=(AverageBP*0.9)*0.33
								ShinkenMod*=0.5
								UPMod*=0.5
								ssjat=rand(5500000,8000000)
								ssjmult=1.30
								ssjdrain=150
								ssjadd=12000000
								ssjmod*=0.5
							if("Epsilon")
								givepowerchance=1
								Race="Space Pirate"
								Class="Epsilon"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=2.5
								zanzomod=4.5
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=4.5
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(30,50)
								BPMod=2.5
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.4
								StrMod=2.25
								SpdMod=1.25
								EndMod=1.25
								ResMod=1.4
								OffenseMod=1.4
								DefenseMod=1.4
								GravMod=6
								GravMastered+=18
								HPRegen=1.4
								KiRegen=0.7
								ZenkaiMod=6
								TrainMod=1.75
								MedMod=1
								SparMod=1.75
								RecordBP=rand(800,1400)
								ShinkenMod*=0.5

								UPMod*=1
								ssjat=rand(2500000,5000000)
								ssjmult=1.40
								ssjdrain=170
								ssjadd=13000000
								ssjmod*=0.7
							if("Low-Class")
								givepowerchance=1
								Race="Space Pirate"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=3
								zanzomod=1
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=2
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(30,50)
								BPMod=2
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.2
								StrMod=2
								SpdMod=1.5
								EndMod=1.5
								ResMod=1.6
								OffenseMod=1.2
								DefenseMod=1.8
								GravMod=3
								GravMastered+=18
								HPRegen=1.6
								KiRegen=0.8
								ZenkaiMod=3
								TrainMod=1.5
								MedMod=1.5
								SparMod=2
								RecordBP=rand(300,600)
								ShinkenMod*=0.5

								UPMod*=1.5
								ssjat=rand(800000,2000000)
								ssjmult=1.50
								ssjdrain=200
								ssjadd=14000000
								ssjmod*=0.9
					else
						var/Choice=alert(src,"Choose Class","","Epsilon","Low-Class")
						switch(Choice)
							if("Omega")
								givepowerchance=1
								Race="Space Pirate"
								Class="Omega"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=3
								zanzomod=6
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=3
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(30,50)
								BPMod=4
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.6
								StrMod=2.5
								SpdMod=1
								EndMod=1
								ResMod=1.2
								OffenseMod=1.8
								DefenseMod=1.2
								GravMod=9
								GravMastered+=18
								HPRegen=1
								KiRegen=0.5
								ZenkaiMod=9
								TrainMod=2
								MedMod=1
								SparMod=2
								RecordBP=(AverageBP*0.9)*0.2
								ShinkenMod*=0.5
								UPMod*=0.5
								ssjat=rand(5500000,8000000)
								ssjmult=1.30
								ssjdrain=150
								ssjadd=12000000
								ssjmod*=0.5
							if("Epsilon")
								givepowerchance=1
								Race="Space Pirate"
								Class="Epsilon"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=2.5
								zanzomod=4.5
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=4.5
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(30,50)
								BPMod=2.5
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.4
								StrMod=2.25
								SpdMod=1.25
								EndMod=1.25
								ResMod=1.4
								OffenseMod=1.4
								DefenseMod=1.4
								GravMod=6
								GravMastered+=18
								HPRegen=1.4
								KiRegen=0.7
								ZenkaiMod=6
								TrainMod=1.75
								MedMod=1
								SparMod=1.75
								RecordBP=rand(800,1400)
								ShinkenMod*=0.5

								UPMod*=1
								ssjat=rand(2500000,5000000)
								ssjmult=1.40
								ssjdrain=170
								ssjadd=13000000
								ssjmod*=0.7
							if("Low-Class")
								givepowerchance=1
								Race="Space Pirate"
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=3
								zanzomod=1
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=2
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(200,700)
								MaxKi=rand(30,50)
								BPMod=2
								MaxBPpcnt=105
								MaxAnger=130
								KiMod=2
								PowMod=1.2
								StrMod=2
								SpdMod=1.5
								EndMod=1.5
								ResMod=1.6
								OffenseMod=1.2
								DefenseMod=1.8
								GravMod=3
								GravMastered+=18
								HPRegen=1.6
								KiRegen=0.8
								ZenkaiMod=3
								TrainMod=1.5
								MedMod=1.5
								SparMod=2
								RecordBP=rand(300,600)
								ShinkenMod*=0.5

								UPMod*=1.5
								ssjat=rand(800000,2000000)
								ssjmult=1.50
								ssjdrain=200
								ssjadd=14000000
								ssjmod*=0.9
					if(prob(10)) contents+=new/obj/KiAttacks/Basic
					if(prob(10)) contents+=new/obj/Fly
					RaceDescription="Space Pirates are an assortment of nomadic people, most of whom share genetic similarities. They also can transform into something that is mid-way between the Super Saiyan and Super Saiyan 2 battle power. Unlike Saiyans, however, they do not arrange themselves into classes, but into rankings that do not define social status, only leadership abilities. Omegas, for example, are as strong, if not stronger, than an Elite Saiyan in terms of skills and raw-power."
					Space_Breath=1
				if("Saiyan")
					RaceDescription="Saiyans are from the Planet Vegeta, they are a warrior People who have evolved over generations to match the harsh conditions of their Planet and its violent conditions. Due to that they have greatly increased strength and endurance. Due to being a warrior race they pride themselves in how powerful they are, and that helped them to be able to push their battle power higher in large jumps when they go through hard training or tough situations, that is probably their most famous feature and what they are known for most. In fact one of the main reasons they have large power increases at once is because of their high 'Zenkai' rate, which means that the more damaged and close to death they become, the greater their power increases because of it. Also there is Super Saiyan, which is a monstrously strong form by just about anyone's standards, and it helps them to increase their base power even further too, putting them far beyond 'normal' beings. Saiyans come in three classes: Low-Class, named because they are born the weakest, and dont  battle power quite as fast (at first) as the other Saiyan classes. Normal Class, these are middle of the road style Saiyans, they have the highest endurance as well on average, they  battle power in between Low-Class and Elite levels and have higher Zenkai than Low Class Saiyans. Elite, these are born the strongest of all Saiyans, and  power much much much faster in base than the other Saiyan classes. They are the purest of the Saiyan bloodlines and have the highest Zenkai rate by far, (greater than any other race in fact) meaning they get the most from high stress situations, their weakness compared to the other Saiyans is that (for the battle power) they cannot take nearly as much damage, but they can dish out a lot more."
					var/SUPA=rand(1,8)
					if(SUPA==1||canelite)
						var/Choice=alert(src,"Choose Class","","Elite","Normal","Low-Class")
						switch(Choice)
							if("Elite")
								contents+=new/obj/KiAttacks/Basic
								contents+=new/obj/Fly
								givepowerchance=1
								Race="Saiyan"
								Class="Elite"
								elite=1
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=1
								zanzomod=1
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=2
								flightskill+=10
								kinxt=10
								kinxtadd=1
								ultrassjat*=rand(80,110)/100
								zenni+=rand(100,500)
								MaxKi=rand(30,50)
								BPMod=4
								MaxBPpcnt=105
								MaxAnger=150
								KiMod=2
								PowMod=2
								StrMod=2
								SpdMod=1
								EndMod=1
								ResMod=1
								OffenseMod=2
								DefenseMod=1
								GravMod=2
								GravMastered+=10
								HPRegen=1
								KiRegen=0.8
								ZenkaiMod=20
								TrainMod=2
								MedMod=1
								SparMod=2
								RecordBP=(AverageBP*0.9)/8
								Omult=rand(10,14)
								Ochance=rand(1000,3000)
								Apeshitskill=150
								ssjat=rand(5000000,7000000)
								ssjmult=1.2
								ssjdrain=150
								ssjadd=10000000
								ssj2add=15000000
								ssjmod*=0.5
								ssj2at*=rand(90,110)/100
								ShinkenMod*=0.5
								UPMod*=0.5

							if("Low-Class")
								givepowerchance=1.5
								WaveIcon='Beam3.dmi'
								InclineAge=25
								DeclineAge=rand(60,70)
								DeclineMod=1
								BLASTSTATE="12"
								CBLASTSTATE="18"
								BLASTICON='12.dmi'
								CBLASTICON='18.dmi'
								ChargeState="8"
								Cblastpower*=3
								zanzomod=1.5
								ShinkenMod=3
								flightmod=2
								flightskill=1.5
								kinxt=10
								kinxtadd=1
								zenni+=rand(1,50)
								BPMod=2
								MaxKi=rand(4,6)
								MaxBPpcnt=110
								MaxAnger=200
								KiMod=2
								PowMod=1
								StrMod=1
								SpdMod=2
								EndMod=2
								ResMod=2
								OffenseMod=1
								DefenseMod=2
								GravMod=8
								HPRegen=2
								KiRegen=1.5
								ZenkaiMod=10
								TrainMod=1.5
								MedMod=1
								SparMod=2
								Race="Saiyan"
								Class="Low-Class"
								RecordBP=rand(10,50) //500 to 2500 full grown...
								if(prob(20)) ssj3able=1
								ssjdrain=150
								End+=150*EndMod
								GravMastered=5
								ssjat=rand(700000,1000000)
								ssjmult=1.25
								ssjadd=10000000
								ssj2at*=rand(90,110)/100
								ssj3hitreq*=rand(40,60)/100
								ssj3at*=0.8
								techmod=1
								Omult=rand(8,12)
								Ochance=rand(1000,3000)
								UPMod*=2
							if("Normal")
								if(prob(5)) contents+=new/obj/KiAttacks/Basic
								if(prob(5)) contents+=new/obj/Fly
								givepowerchance=1
								InclineAge=25
								DeclineAge=rand(60,75)
								DeclineMod=2
								ChargeState="8"
								BLASTSTATE="12"
								CBLASTSTATE="18"
								BLASTICON='12.dmi'
								CBLASTICON='18.dmi'
								Cblastpower*=3
								zanzomod=1
								ShinkenMod=1
								flightmod=2
								flightskill=1.5
								kinxt=10
								kinxtadd=1
								zenni+=rand(1,50)
								BPMod=2.5
								MaxBPpcnt=110
								MaxAnger=150
								MaxKi=rand(8,12)
								KiMod=2
								PowMod=1.5
								StrMod=1.5
								SpdMod=1.5
								EndMod=1.5
								ResMod=1.5
								OffenseMod=1.5
								DefenseMod=1.5
								Pow+=1*PowMod
								Str+=1*StrMod
								Spd+=1*SpdMod
								End+=1*EndMod
								Res+=1*ResMod
								MaxKi+=10*KiMod
								GravMod=6
								HPRegen=0.8
								KiRegen=1
								ZenkaiMod=15
								TrainMod=1
								MedMod=1
								SparMod=2
								Race="Saiyan"
								Class="Normal"
								RecordBP=rand(100,500) //500 to 2500 full grown...
								GravMastered=5
								ssjmult=1.25
								ssjadd=12000000
								ssjat=rand(2000000,5000000)
								ssj2at*=rand(90,110)/100
								ssj3hitreq*=rand(80,120)/100
								techmod=1
								Omult=rand(8,12)
								Ochance=rand(1000,3000)
					else
						var/Choice=alert(src,"Choose Class","","Normal","Low-Class")
						switch(Choice)
							if("Elite")
								contents+=new/obj/KiAttacks/Basic
								contents+=new/obj/Fly
								givepowerchance=1
								Race="Saiyan"
								Class="Elite"
								elite=1
								InclineAge=25
								DeclineAge=rand(65,70)
								DeclineMod=2
								BLASTSTATE="18"
								CBLASTSTATE="17"
								BLASTICON='18.dmi'
								CBLASTICON='17.dmi'
								ChargeState="6"
								WaveIcon='Beam1.dmi'
								Cblastpower*=12
								techmod=1
								zanzomod=1
								zanzoskill+=3
								haszanzo=1
								ShinkenMod=1
								flightmod=2
								flightskill+=10
								kinxt=10
								kinxtadd=1
								zenni+=rand(100,500)
								MaxKi=rand(30,50)
								BPMod=4
								MaxBPpcnt=105
								MaxAnger=150
								KiMod=2
								PowMod=2
								StrMod=2
								SpdMod=1
								EndMod=1
								ResMod=1
								OffenseMod=2
								DefenseMod=1
								GravMod=2
								GravMastered+=10
								HPRegen=1
								KiRegen=0.8
								ZenkaiMod=20
								TrainMod=2
								MedMod=1
								SparMod=2
								RecordBP=(AverageBP*0.9)*0.2
								Omult=rand(10,14)
								Ochance=rand(1000,3000)
								Apeshitskill=150
								ssjat=rand(5000000,7000000)
								ssjmult=1.25
								ssjdrain=150
								ssjadd=10000000
								ssj2add=15000000
								ssjmod*=0.5
								ssj2at*=rand(90,110)/100
								ssj3hitreq*=rand(240,360)/100
								ShinkenMod*=0.5
								UPMod*=0.5

							if("Low-Class")
								givepowerchance=1.5
								WaveIcon='Beam3.dmi'
								InclineAge=25
								DeclineAge=rand(60,70)
								DeclineMod=1
								BLASTSTATE="12"
								CBLASTSTATE="18"
								BLASTICON='12.dmi'
								CBLASTICON='18.dmi'
								ChargeState="8"
								Cblastpower*=3
								zanzomod=1.5
								ShinkenMod=3
								flightmod=2
								flightskill=1.5
								kinxt=10
								kinxtadd=1
								zenni+=rand(1,50)
								BPMod=2
								MaxKi=rand(4,6)
								MaxBPpcnt=110
								MaxAnger=200
								KiMod=2
								PowMod=1
								StrMod=1
								SpdMod=2
								EndMod=2
								ResMod=2
								OffenseMod=1
								DefenseMod=2
								GravMod=8
								HPRegen=2
								KiRegen=1.5
								ZenkaiMod=10
								TrainMod=1.5
								MedMod=1
								SparMod=2
								Race="Saiyan"
								Class="Low-Class"
								RecordBP=rand(10,50) //500 to 2500 full grown...
								if(prob(20)) ssj3able=1
								ssjdrain=150
								End+=150*EndMod
								GravMastered=5
								ssjat=rand(700000,1000000)
								ssjmult=1.25
								ssjadd=5000000
								ssj2add=20000000
								ssj2at*=rand(90,110)/100
								ssj3hitreq*=rand(40,60)/100
								ssj3at*=0.8
								techmod=1
								Omult=rand(8,12)
								Ochance=rand(1000,3000)
								UPMod*=2
							if("Normal")
								if(prob(5)) contents+=new/obj/KiAttacks/Basic
								if(prob(5)) contents+=new/obj/Fly
								givepowerchance=1
								InclineAge=25
								DeclineAge=rand(60,75)
								DeclineMod=2
								ChargeState="8"
								BLASTSTATE="12"
								CBLASTSTATE="18"
								BLASTICON='12.dmi'
								CBLASTICON='18.dmi'
								Cblastpower*=3
								zanzomod=1
								ShinkenMod=1
								flightmod=2
								flightskill=1.5
								kinxt=10
								kinxtadd=1
								zenni+=rand(1,50)
								BPMod=2.5
								MaxBPpcnt=110
								MaxAnger=150
								MaxKi=rand(8,12)
								KiMod=2
								PowMod=1.5
								StrMod=1.5
								SpdMod=1.5
								EndMod=1.5
								ResMod=1.5
								OffenseMod=1.5
								DefenseMod=1.5
								Pow+=1*PowMod
								Str+=1*StrMod
								Spd+=1*SpdMod
								End+=1*EndMod
								Res+=1*ResMod
								MaxKi+=10*KiMod
								GravMod=6
								HPRegen=0.8
								KiRegen=1
								ZenkaiMod=15
								TrainMod=1
								MedMod=1
								SparMod=2
								Race="Saiyan"
								Class="Normal"
								RecordBP=rand(100,500) //500 to 2500 full grown...
								GravMastered=5
								ssjmult=1
								ssjadd=7500000
								ssjat=rand(2000000,5000000)
								ssj2add=12000000
								ssj2at*=rand(90,110)/100
								ssj3hitreq*=rand(80,120)/100
								techmod=1
								Omult=rand(8,12)
								Ochance=rand(1000,3000)

				if("Half-Saiyan")
					var/Choice=alert(src,"Choose Option","","Human Dominant (Gohan)","Saiyan Dominant (Trunks)")
					switch(Choice)
						if("Human Dominant (Gohan)")
							givepowerchance=2
							UPMod*=3
							bursticon='All.dmi'
							burststate="2"
							BLASTICON='1.dmi'
							BLASTSTATE="1"
							CBLASTICON='18.dmi'
							CBLASTSTATE="18"
							ChargeState="4"
							Cblastpower*=2
							InclineAge=25
							DeclineAge=rand(50,55)
							DeclineMod=1
							Class="Earth Halfie"
							RaceDescription="When you think Earth Halfie think Gohan, when you think Vegeta Halfie think Trunks. Like Gohan, earth halfies have amazing power increases from anger, but the rate their power increases in base is pretty slow, though it still is faster than a Human. They take some human traits especially, such as speed , skill mastery, and other things, they also get Super Saiyan slightly earlier. A disadvantage would be lowered endurance, as well as lowered gravity mastery. For the most part they are equal but its a matter of preference. Basically they are Saiyans that cant take as much damage but can dish it out just as well, they are more skilled than Saiyans but not as much as Humans, and their greatest advantage is probably anger."
							zanzomod=1.5
							ShinkenMod=1
							flightmod=4
							Makkankoicon='Makkankosappo4.dmi'
							kinxt=12
							kinxtadd=0.8
							zenni+=rand(1,5)
							kimanipmod*=1.2
							BPMod=2
							MaxBPpcnt=110
							MaxAnger=500
							MaxKi=rand(5,10)
							KiMod=1.5
							if(Parent_Pow>0&&Parent_Str>0&&Parent_Spd>0&&Parent_End>0&&Parent_Res>0&&Parent_Off>0&&Parent_Def>0)
								PowMod=Parent_Pow
								StrMod=Parent_Str
								SpdMod=Parent_Spd
								EndMod=Parent_End
								ResMod=Parent_Res
								OffenseMod=Parent_Off
								DefenseMod=Parent_Def
							else
								PowMod=1.2
								StrMod=1
								SpdMod=1.2
								EndMod=1
								ResMod=1.2
								OffenseMod=1.2
								DefenseMod=1.3
							GravMod=1
							HPRegen=1.5
							KiRegen=1.5
							ZenkaiMod=1.5
							TrainMod=2
							MedMod=1
							SparMod=3
							Race="Half-Saiyan"
							if(Father_BP>0)
								RecordBP=Father_BP
							else
								RecordBP=rand(100,200) //250 to 2500
							GravMastered=2
							ssjat*=rand(650,850)/1000
							ssjmod*=3
							ssjdrain=200
							ssjmult=2
							ssjadd=10000000
							ssj2add=30000000
							ssj2mult=1.875
							ssj2add*=0.7
							ssj2at*=rand(900,1100)/1500
							ssj3hitreq*=rand(100,150)/100
							techmod=2
							Omult=rand(4,8)
							Ochance=rand(50,90)
							refire*=0.8
							orefire*=0.8
						else
							givepowerchance=1.5
							UPMod*=1.5
							InclineAge=25
							DeclineAge=rand(30,35)
							DeclineMod=1
							Class="Vegeta Halfie"
							ChargeState="9"
							BLASTSTATE="25"
							CBLASTSTATE="15"
							BLASTICON='25.dmi'
							CBLASTICON='15.dmi'
							Cblastpower*=2
							RaceDescription="Vegeta Halfies are a lot like regular Saiyans, the major difference would be in how they start out, they start out with more grav mastery than Saiyans, and master it faster, but they start out with less of a powerup ability, but that can be built up. They also have slightly more endurance, with slightly less natural health regeneration. Another disadvantage early on is that they have a very weak Apeshit form as well as slightly lowered Style Points. But they  power in base the same speed as a Saiyan, unlike Earth Halfies who  in base almost at the rate of a Human."
							zanzomod=1
							ShinkenMod=1
							flightmod=2
							kinxt=10
							kinxtadd=1
							zenni+=rand(1,15)
							BPMod=2.5
							MaxBPpcnt=105
							MaxAnger=350
							MaxKi=rand(8,12)
							KiMod=1.5
							if(Parent_Pow>0&&Parent_Str>0&&Parent_Spd>0&&Parent_End>0&&Parent_Res>0&&Parent_Off>0&&Parent_Def>0)
								PowMod=Parent_Pow
								StrMod=Parent_Str
								SpdMod=Parent_Spd
								EndMod=Parent_End
								ResMod=Parent_Res
								OffenseMod=Parent_Off
								DefenseMod=Parent_Def
							else
								PowMod=2
								StrMod=1.9
								SpdMod=1.2
								EndMod=1.7
								ResMod=1.2
								OffenseMod=1.3
								DefenseMod=1.3
							GravMod=2
							GravMastered=10
							HPRegen=1
							KiRegen=1
							ZenkaiMod=6
							TrainMod=2
							MedMod=1.1
							SparMod=3
							Race="Half-Saiyan"
							ssjmult=1.5
							ssj2mult=2.5
							ssjadd=12000000
							ssjadd=48000000
							if(Father_BP>0)
								RecordBP=Father_BP
							else
								RecordBP=(AverageBP*0.9)*0.2
							ssjat*=rand(780,980)/1000
							ssj3hitreq*=rand(80,120)/100
							ssjdrain=200
							techmod=2
							Omult=rand(4,6)
							Ochance=rand(200,600)
					Offense=100*OffenseMod
					Defense=100*DefenseMod
				if("Changeling")
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
					givepowerchance=0.5
					bursticon='All.dmi'
					burststate="5"
					Space_Breath=1
					ChargeState="1"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=0.5
					Pow=6
					MaxKi=rand(20,45)
					Race="Changeling"
					spacebreather=1
					kinxt=-5
					Age=25
					Body=25
					kinxtadd=0.9
					zenni+=rand(500,650)
					Makkankoicon='Makkankosappo3.dmi'
					WaveIcon='Beam2.dmi'
					var/Choice=alert(src,"Choose Option","","Frieza","King Kold","Koola")
					switch(Choice)
						if("Frieza")
							BLASTSTATE="9"
							CBLASTSTATE="14"
							BLASTICON='9.dmi'
							CBLASTICON='14.dmi'
							Cblastpower=2
							Class="Frieza Type"
							RaceDescription="Changelings come from the freezing changeling Planet, a ferocious high gravity world. They start off very strong and  very fast compared to nearly all races of the galaxy. Currently Lord Frost and his son and daughter rule the Planets and the Changeling saying is, 'THERE CAN BE ONLY ONE!', so most changelings are at war with each other for control. Changelings are able to reach levels of power other normal beings cannot even hope to reach, and can throw energy attacks nearly effortlessly from the start. They also have forms that come naturally to them so they are very easy to get. Frieza types are the most offensive and fastest moving type, but possibly the worst defense (blocking, dodging, etc)."
							zanzomod=5
							ShinkenMod=1
							flightmod=5
							flightskill=10
							zanzoskill=10
							Str=3
							Spd=6
							End=3
							Offense=3
							Defense=3
							zenni+=rand(50,150)
							BPMod=4
							MaxBPpcnt=110
							MaxAnger=110
							KiMod=1
							PowMod=1.2
							StrMod=1
							SpdMod=1.5
							EndMod=3
							ResMod=3
							OffenseMod=1.5
							DefenseMod=0.6
							GravMod=10
							HPRegen=1
							KiRegen=1
							ZenkaiMod=1
							TrainMod=1.2
							MedMod=1.1
							SparMod=1.5
							Race="Changeling"
							spacebreather=1
							RecordBP=rand(85000,90000)
							GravMastered=15
							techmod=1
						if("King Kold")
							BLASTSTATE="26"
							BLASTICON='26.dmi'
							CBLASTICON='18.dmi'
							CBLASTSTATE="18"
							Cblastpower=2
							Class="King Kold Type"
							RaceDescription="Changelings come from the freezing changeling Planet, a ferocious high gravity world. They start off very strong and  very fast compared to nearly all races of the galaxy. Currently Lord Frost and his son and daughter rule the Planets and the Changeling saying is, 'THERE CAN BE ONLY ONE!', so most changelings are at war with each other for control. Changelings are able to reach levels of power other normal beings cannot even hope to reach, and can throw energy attacks nearly effortlessly from the start. They also have forms that come naturally to them so they are very easy to get. King Kold types are mostly offensive and very strong and endurant, they have a strength boost starting off as well. They start with the greatest amount of BP of all changeling types but are the slowest movers."
							zanzomod=5
							ShinkenMod=1
							flightmod=5
							zenni+=rand(150,250)
							flightskill=10
							zanzoskill=10
							Str=6
							Spd=3
							End=3
							Offense=3
							Defense=3
							flightmod=2
							BPMod=4
							MaxBPpcnt=110
							MaxAnger=110
							KiMod=1
							PowMod=1
							StrMod=1.2
							SpdMod=1
							EndMod=4.8
							ResMod=3.6
							OffenseMod=1.4
							DefenseMod=0.8
							GravMod=10
							HPRegen=1
							KiRegen=1
							ZenkaiMod=1
							TrainMod=1.1
							MedMod=1.2
							SparMod=1.5
							Race="Changeling"
							spacebreather=1
							RecordBP=rand(120000,125000)
							GravMastered=15
							f2at=60000
							f2mult=820000
							f3at=900000
							f3mult=5260000
							techmod=1
						if("Koola")
							//-----------------------------------------
							f4at=5000000
							f2mult=300000
							f3mult=1000000
							f4mult=6294570
							BLASTSTATE="21"
							CBLASTSTATE="13"
							BLASTICON='21.dmi'
							CBLASTICON='13.dmi'
							Class="Koola Type"
							RaceDescription="Changelings come from the freezing changeling Planet, a ferocious high gravity world. They start off very strong and  very fast compared to nearly all races of the galaxy. Currently Lord Frost and his son and daughter rule the Planets and the Changeling saying is, 'THERE CAN BE ONLY ONE!', so most changelings are at war with each other for control. Changelings are able to reach levels of power other normal beings cannot even hope to reach, and can throw energy attacks nearly effortlessly from the start. They also have forms that come naturally to them so they are very easy to get. Koola types are the most balanced of the changeling types, but are still more offensive than defensive by far, they have no stat boosts starting off. They start with the least amount of BP of all changeling types and their forms are much harder to get. Koola's have the weakest forms of all Changelings, until they get their final form. This type is probably the most balanced in stat  of the changeling types."
							zanzomod=5
							ShinkenMod=1
							flightmod=5
							flightskill=10
							zanzoskill=10
							Str=3
							Spd=6
							End=3
							Offense=3
							Defense=3
							zenni+=rand(50,150)
							BPMod=5
							MaxBPpcnt=110
							MaxAnger=110
							KiMod=1
							PowMod=1.2
							StrMod=1.1
							SpdMod=1.4
							EndMod=3
							ResMod=3
							OffenseMod=1.5
							DefenseMod=1
							GravMod=10
							HPRegen=1
							KiRegen=1
							ZenkaiMod=1
							TrainMod=1.2
							MedMod=1.5
							SparMod=1.5
							Race="Changeling"
							spacebreather=1
							RecordBP=rand(50000,57000)
							GravMastered=15
							techmod=1
				if("Alien (Random)")
					see_invisible=1
					givepowerchance=1
					invismod=2
					UPMod*=rand(1,3)
					bursticon='All.dmi'
					burststate="2"
					var/chargoo=rand(1,9)
					ChargeState="[chargoo]"
					MaxKi=rand(20,30)
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					var/rando=rand(1,3)
					if(rando==1) Makkankoicon='Makkankosappo.dmi'
					if(rando==2) Makkankoicon='Makkankosappo4.dmi'
					if(rando==3) Makkankoicon='Makkankosappo3.dmi'
					DeclineAge=rand(25,200)
					DeclineMod=rand(1,5)
					RaceDescription="Aliens are scattered all over the Planets of Vegeta, New Vegeta, Arconia, and a few other little Planets, they are all under the Changelings control just as the Saiyans are. Aliens are extremely random, ranging from very weak to very strong from the start, very fast to very slow. Not much is known about them since they are not a specific known race. But each individual alien couldnt be more different from each other. They can at any point randomly learn certain skills from the game that will become their own racial skill, such as body expand (Zarbon), Time Freeze (Guldo), regeneration or unlock potential (Namekian skills), self destruct, Burst or Observe (Kanassajin skills), Imitation (Demonic skill), and many others, there are more than 10 different skills they can randomly learn at any time."
					healmod=rand(1,2)
					CanRegen=rand(1,3)
					zanzomod=rand(1,2.5)
					ShinkenMod=rand(1,1.5)
					kinxt=rand(1,10)
					kinxtadd=rand(0.5,1.5)
					zenni+=rand(1,100)
					flightmod=rand(2,10)
					BPMod=rand(100,260)/100
					MaxBPpcnt=rand(110,200)
					MaxAnger=rand(110,300)
					KiMod=rand(1,2)
					PowMod=rand(1,1.8)
					StrMod=rand(1,1.8)
					SpdMod=rand(1,2)
					EndMod=rand(1,1)
					ResMod=rand(1,1.2)
					OffenseMod=rand(1,1.5)
					DefenseMod=rand(1,1.6)
					GravMod=rand(1,3)
					HPRegen=rand(1,2)
					KiRegen=rand(1,2)
					ZenkaiMod=rand(1,4)
					TrainMod=1
					MedMod=1.5
					SparMod=2
					Race="Alien"
					spacebreather=1
					RecordBP=(AverageBP*0.9)*0.2
					GravMastered=rand(23,50)
					techmod=rand(1,1.5)
					zenni+=900
					contents+=new/obj/Telepathy
				if("Half-Breed")
					givepowerchance=3
					invismod=1.5
					UPMod*=3
					WaveIcon='Beam3.dmi'
					bursticon='All.dmi'
					burststate="2"
					var/chargo=rand(1,9)
					ChargeState="[chargo]"
					Cblastpower*=3
					BLASTICON='1.dmi'
					BLASTSTATE="1"
					CBLASTICON='18.dmi'
					CBLASTSTATE="18"
					InclineAge=25
					DeclineAge=rand(50,55)
					DeclineMod=1
					refire*=0.8
					ITMod=2
					kinxt=15
					kinxtadd=0
					healmod=4
					zanzomod=5
					ShinkenMod=2
					flightmod=5
					zenni+=rand(1000,1500)
					BPMod=Parent_BP
					MaxBPpcnt=110
					MaxAnger=150
					KiMod=Parent_Ki
					kimanipmod*=2
					MaxKi=100
					if(Parent_Pow>0&&Parent_Str>0&&Parent_Spd>0&&Parent_End>0&&Parent_Res>0&&Parent_Off>0&&Parent_Def>0)
						PowMod=Parent_Pow
						StrMod=Parent_Str
						SpdMod=Parent_Spd
						EndMod=Parent_End
						ResMod=Parent_Res
						OffenseMod=Parent_Off
						DefenseMod=Parent_Def
					else
						PowMod=2.3
						StrMod=2.4
						SpdMod=4.3
						EndMod=2
						ResMod=1.8
						OffenseMod=1.5
						DefenseMod=1.5
					GravMod=5
					HPRegen=2
					KiRegen=2
					ZenkaiMod=1
					TrainMod=2.1
					MedMod=2.5
					SparMod=2.5
					Race="Half-Breed"
					Class="[Parent_Class]"
					if(Father_BP>0)
						RecordBP=Father_BP
					else
						RecordBP=(AverageBP*0.9)*0.2
					GravMastered=50
					techmod=2
					RaceDescription="Half-Breed are a product of breeding between any two races. They inherit the stat s of their mother, and their starting BP reflects off of 1/4 of their father's. They also can start very strong, or in fact very weak.(If they are a Human, your screwed)."
					contents+=new/obj/Telepathy
					contents+=new/obj/KiAttacks/Basic
					contents+=new/obj/Fly
					contents+=new/obj/Power_Control
					var/skill=rand(1,5)
					if(skill==1)
						contents+=new/obj/Imitation
					if(skill==2)
						contents+=new/obj/Body_Expand
					if(skill==3)
						contents+=new/obj/Heal
					if(skill==4)
						contents+=new/obj/Soul_Absorb
					if(skill==5)
						contents+=new/obj/Materialization
				if("Demon")
					givepowerchance=0.3
					bigformchance=1
					invismod=5
					bursticon='All.dmi'
					burststate="5"
					ChargeState="9"
					BLASTSTATE="22"
					CBLASTSTATE="4"
					BLASTICON='22.dmi'
					CBLASTICON='4.dmi'
					Cblastpower*=3
					InclineAge=25
					DeclineAge=rand(90,100)
					DeclineMod=5
					RaceDescription="Demons come from hell, and due to the harsh conditions there with all the lava and stuff, they have evolved to the extreme condition which makes their bodies very very strong, in fact, if you compare them to Saiyans they are physically stronger and faster, they arent quite as endurant to physical attacks as most Saiyans. They find it easy to land hits on opponents, and arent that bad at dodging and blocking. Demons typically arent that gifted mentally but they make up for it with all their raw power and progress easily in CERTAIN skills. Demons are for the most part mindless killing machines who only want to absorb more and more souls by any means necessary, but their intelligence is linked to their power so the stronger they get the smarter and even less evil they can become. They also have the ability to imitate People, but only in name and appearance. They have the special ability to turn People into Majins after they meet certain requirements. It is worth mentioning that a Demon masters gravity at one of the fastest rates of all races, the only ones that come close are probably Changelings. They are slow in ki recovery which also means they dont gather ki very fast either, for example they powerup slowly because of their slow energy gathering. Also, even though their endurance is not that great, they have very good resistance to energy attacks. Also they can learn to become invisible."
					contents+=new/obj/Soul_Absorb
					contents+=new/obj/Imitation
					Makkankoicon='Makkankosappo3.dmi'
					kinxt=10
					kinxtadd=1
					zanzomod=3
					ShinkenMod=1.2
					zenni+=rand(20,500)
					flightskill=5
					dead=0
					BPMod=3
					MaxBPpcnt=105
					MaxAnger=100
					MaxKi=rand(80,100)
					KiMod=2
					PowMod=1.2
					StrMod=1.6
					SpdMod=1.2
					EndMod=1.2
					ResMod=1.3
					OffenseMod=2
					DefenseMod=0.8
					GravMod=10
					HPRegen=2.5
					KiRegen=0.8
					ZenkaiMod=4
					TrainMod=1.1
					MedMod=2
					SparMod=1.8
					Race="Demon"
					RecordBP=(AverageBP*0.9)*0.2
					GravMastered=50
					techmod=0.5
			if(Race!="Alien")
				usr<<"[BPMod]x Battle Power"
				usr<<"+[MaxAnger-100]% Anger"
				usr<<"[KiMod]x Energy"
				usr<<"[StrMod]x Strength"
				usr<<"[EndMod]x Endurance"
				usr<<"[PowMod]x Force"
				usr<<"[ResMod]x Resistance"
				usr<<"[SpdMod]x Speed"
				usr<<"[OffenseMod]x Offense"
				usr<<"[DefenseMod]x Defense"
				usr<<"[GravMod]x Gravity Mastering"
				usr<<"[HPRegen]x Healing"
				usr<<"[KiRegen]x Energy Recovery"
				usr<<"[ZenkaiMod]x Zenkai"
				usr<<"[TrainMod]x Training"
				usr<<"[MedMod]x Meditation"
				usr<<"[SparMod]x Sparring"
				usr<<"---"
				usr<<"[kimanipmod] Ki Manipulation"
				usr<<"[techmod]x Technology Skill"
				usr<<"[ShinkenMod]x Shinken Mastery"
				usr<<"[zanzomod]x Zanzoken Mastery"
				usr<<"[flightmod]x Flight Mastery"
				usr<<"[round(20/orefire,0.01)]x Attack Speed"
				usr<<"[kinxtadd]x Ki Attack Leveling Difficulty"
				usr<<"*Note that these are not -YOUR- character's s, they are the average s of the race you have chosen, yours can and probably will vary quite a bit from this due to each character being different, but this is what your race's s are -before- those alterations take Place.*"
			var/Choice=alert(src,"[RaceDescription] ...Do you want this race?","","Yes","No")
			switch(Choice)
				if("No")
					var/mob/M=new/mob
					M.displaykey=key
					M.name=key
					M.key=key
		Gender()
			if(Race=="Yukeno-Jin"|Race=="Basenio-Jin"|Race=="Ancient Namekian"|Race=="Kanassa-Jin"|Race=="Spicer"|Race=="Namekian"|Race=="Torndat"|Race=="Bio-Android" |Race=="Raikenman")
			else
				var/Choice=alert(src,"Choose gender","","Male","Female")
				switch(Choice)
					if("Female") pgender="Female"
					if("Male") pgender="Male"
		Hair()
			if(Race=="Saiyan"&&!Created)
				var/hairred=0
				var/hairblue=0
				var/hairgreen=0
				switch(input("Choose hair", "", text) in list ("Bald","Ukog","Vegeta","Future Gohan","Teen Gohan","Long","Kid Gohan","Female Long","Female Long 2","Goten","GT Trunks","GT Vegeta","Mohawk","Spike","Yamcha","Vegeta Junior","Lan",))
					if("Bald")
						hair=null
						ssjhair=null
						ussjhair=null
						ssjfphair=null
						ssj2hair=null
						ssj3hair=null
					if("Female Long")
						hair='Hair_FemaleLong.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FemaleLongSSj.dmi'
						ussjhair='Hair_LongUSSj.dmi'
						ssjfphair='Hair_FemaleLongSSj.dmi'
						ssj2hair='Hair_FemaleLongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Female Long 2")
						hair='Hair_FemaleLong2.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FemaleLongSSj.dmi'
						ussjhair='Hair_LongUSSj.dmi'
						ssjfphair='Hair_FemaleLongSSj.dmi'
						ssj2hair='Hair_FemaleLongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Goten")
						hair='Hair_Goten.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj.dmi'
						ussjhair='Hair_GokuUSSj.dmi'
						ssjfphair='Hair_GokuSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("GT Trunks")
						hair='Hair_GTTrunks.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_LongSSj.dmi'
						ussjhair='Hair_LongSSj.dmi'
						ssjfphair='Hair_LongSSjFP.dmi'
						ssj2hair='Hair_LongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("GT Vegeta")
						hair='Hair_GTVegeta.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GTVegetaSSj.dmi'
						ussjhair='Hair_GTVegetaSSj.dmi'
						ssjfphair='Hair_GTVegetaSSj.dmi'
						ssj2hair='Hair_GTVegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Mohawk")
						hair='Hair_Mohawk.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_MohawkSSj.dmi'
						ussjhair='Hair_MohawkSSj.dmi'
						ssjfphair='Hair_MohawkSSj.dmi'
						ssj2hair='Hair_MohawkSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Spike")
						hair='Hair_Spike.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_SpikeSSj.dmi'
						ussjhair='Hair_SpikeSSj.dmi'
						ssjfphair='Hair_SpikeSSj.dmi'
						ssj2hair='Hair_SpikeSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Yamcha")
						hair='Hair_Yamcha.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FutureGohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_FutureGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Kid Gohan")
						hair='Hair_KidGohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_KidGohanSSj.dmi'
						ussjhair='Hair_KidGohanUSSj.dmi'
						ssjfphair='Hair_KidGohanSSjFP.dmi'
						ssj2hair='Hair_KidGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Lan")
						hair='Hair Lan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_KidGohanSSj.dmi'
						ussjhair='Hair_KidGohanUSSj.dmi'
						ssjfphair='Hair_KidGohanSSjFP.dmi'
						ssj2hair='Hair_KidGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Raditz")
						hair='Hair_Radits.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj3.dmi'
						ussjhair='Hair_GokuSSj3.dmi'
						ssjfphair='Hair_GokuSSj3.dmi'
						ssj2hair='Hair_GokuSSj3.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Ukog")
						hair='Hair_Goku.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj.dmi'
						ussjhair='Hair_GokuUSSj.dmi'
						ssjfphair='Hair_GokuSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Vegeta")
						hair='Hair_Vegeta.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_VegetaSSj.dmi'
						ussjhair='Hair_VegetaUSSj.dmi'
						ssjfphair='Hair_VegetaSSjFP.dmi'
						ssj2hair='Hair_VegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Vegeta Junior")
						hair='Hair Vegeta Junior.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_VegetaSSj.dmi'
						ussjhair='Hair_VegetaUSSj.dmi'
						ssjfphair='Hair_VegetaSSjFP.dmi'
						ssj2hair='Hair_VegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Future Gohan")
						hair='Hair_FutureGohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FutureGohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_FutureGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Teen Gohan")
						hair='Hair_Gohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_GohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Long")
						hair='Hair_Long.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_LongSSj.dmi'
						ussjhair='Hair_LongSSj.dmi'
						ssjfphair='Hair_LongSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
			else if(Race=="Meta"|Race=="Phrexian"|Race=="Ogre"|Race=="Genie"|Race=="Space Pirate"|Race=="Space Pirate (Bojack)"|Race=="Konatsu-Jin"|Race=="Spirit Doll"|Race=="Kryptonian"|Race=="Cyborg"|Race=="Yukeno-Jin"|Race=="Cyborg"|Race=="Phrexian"|Race=="Kanassa-Jin"|Race=="1/16th Saiyan"|Race=="Demigod"|Race=="Quarter-Saiyan"|Race=="Mutant Saiyan"|Race=="Spicer"|Race=="God" | Race=="Demon" | Race=="Intelijin" | Race=="Android" | Race=="Human" | Race=="Saiyan" | Race=="Half-Saiyan" | Race=="Alien"|Race=="Torndat"|Race=="Arlian"|Race=="Half-Breed")
				switch(input("Choose hair", "", text) in list ("Bald","Ukog","Raditz","Vegeta","Future Gohan","Teen Gohan","Long","Kid Gohan","Female Long","Female Long 2","Goten","GT Trunks","GT Vegeta","Mohawk","Spike","Yamcha","Vegeta Junior","Lan",))
					if("Bald")
						hair=null
						ssjhair=null
						ussjhair=null
						ssjfphair=null
						ssj2hair=null
						ssj3hair=null
					if("Female Long")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_FemaleLong.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ussjhair='Hair_FemaleLongSSj.dmi'
						ussjhair='Hair_LongUSSj.dmi'
						ssjfphair='Hair_FemaleLongSSj.dmi'
						ssj2hair='Hair_FemaleLongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Female Long 2")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_FemaleLong2.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FemaleLongSSj.dmi'
						ussjhair='Hair_LongUSSj.dmi'
						ssjfphair='Hair_FemaleLongSSj.dmi'
						ssj2hair='Hair_FemaleLongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Goten")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Goten.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj.dmi'
						ussjhair='Hair_GokuUSSj.dmi'
						ssjfphair='Hair_GokuSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("GT Trunks")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_GTTrunks.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_LongSSj.dmi'
						ussjhair='Hair_LongSSj.dmi'
						ssjfphair='Hair_LongSSjFP.dmi'
						ssj2hair='Hair_LongSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("GT Vegeta")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_GTVegeta.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GTVegetaSSj.dmi'
						ussjhair='Hair_GTVegetaSSj.dmi'
						ssjfphair='Hair_GTVegetaSSj.dmi'
						ssj2hair='Hair_GTVegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Mohawk")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Mohawk.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_MohawkSSj.dmi'
						ussjhair='Hair_MohawkSSj.dmi'
						ssjfphair='Hair_MohawkSSj.dmi'
						ssj2hair='Hair_MohawkSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Raditz")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Radits.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj3.dmi'
						ussjhair='Hair_GokuSSj3.dmi'
						ssjfphair='Hair_GokuSSj3.dmi'
						ssj2hair='Hair_GokuSSj3.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Spike")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Spike.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_SpikeSSj.dmi'
						ussjhair='Hair_SpikeSSj.dmi'
						ssjfphair='Hair_SpikeSSj.dmi'
						ssj2hair='Hair_SpikeSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Yamcha")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Yamcha.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FutureGohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_FutureGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Kid Gohan")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_KidGohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_KidGohanSSj.dmi'
						ussjhair='Hair_KidGohanUSSj.dmi'
						ssjfphair='Hair_KidGohanSSjFP.dmi'
						ssj2hair='Hair_KidGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Lan")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair Lan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_KidGohanSSj.dmi'
						ussjhair='Hair_KidGohanUSSj.dmi'
						ssjfphair='Hair_KidGohanSSjFP.dmi'
						ssj2hair='Hair_KidGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Ukog")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Goku.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GokuSSj.dmi'
						ussjhair='Hair_GokuUSSj.dmi'
						ssjfphair='Hair_GokuSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Vegeta")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Vegeta.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_VegetaSSj.dmi'
						ussjhair='Hair_VegetaUSSj.dmi'
						ssjfphair='Hair_VegetaSSjFP.dmi'
						ssj2hair='Hair_VegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Vegeta Junior")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair Vegeta Junior.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_VegetaSSj.dmi'
						ussjhair='Hair_VegetaUSSj.dmi'
						ssjfphair='Hair_VegetaSSjFP.dmi'
						ssj2hair='Hair_VegetaSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Future Gohan")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_FutureGohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_FutureGohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_FutureGohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Teen Gohan")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Gohan.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_GohanSSj.dmi'
						ussjhair='Hair_GohanUSSj.dmi'
						ssjfphair='Hair_GohanSSjFP.dmi'
						ssj2hair='Hair_GohanSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
					if("Long")
						var/hairred=input("How much red do you want to put into your Hair?") as num
						var/hairgreen=input("How much green do you want to put into your Hair?") as num
						var/hairblue=input("How much blue do you want to put into your Hair?") as num
						hair='Hair_Long.dmi'
						hair += rgb(hairred,hairgreen,hairblue)
						HairR=hairred
						HairG=hairgreen
						HairB=hairblue
						overlays+=hair
						ssjhair='Hair_LongSSj.dmi'
						ussjhair='Hair_LongSSj.dmi'
						ssjfphair='Hair_LongSSjFP.dmi'
						ssj2hair='Hair_GokuSSj.dmi'
						ssj3hair='Hair_GokuSSj3.dmi'
			if(Race=="Space Pirate"||Race=="Space Pirate (Bojack)")
				var/red=HairR
				var/green=HairG
				var/blue=HairB
				var/Playericon='hair_radits.dmi'
				Playericon+=rgb(red,green,blue)
				truehair=Playericon
		Eyes()
			var/red=input("How much red do you want to put into your Eyes?") as num
			var/green=input("How much green do you want to put into your Eyes?") as num
			var/blue=input("How much blue do you want to put into your Eyes?") as num
			var/eye = 'Eyes_Black.dmi'
			eye += rgb(red,green,blue)
			overlays+=eye
		Skin()
			if(Race=="Konatsu-Jin") icon='Konatsu.dmi'
			if(Race=="Immecka-Jin") icon='Immecka.dmi'
			if(Race=="Alien") icon='Metamori.dmi'
			if(Race=="Kryptonian") icon='White Male.dmi'
			if(Race=="Kanassa-Jin") icon='Kanassan.dmi'
			if(Race=="Torndat") icon='Yardrat.dmi'
			if(Race=="Phrexian") icon='Phrexian.dmi'
			if(Race=="Arlian") icon='Arlian.dmi'
			if(Race=="Negative Dragon")
				if(usr.Class=="1 Dragon")
					icon='1 Dragon.dmi'
				if(usr.Class=="2 Dragon")
					icon='2 Dragon.dmi'
				if(usr.Class=="3 Dragon")
					icon='3 Dragon.dmi'
				if(usr.Class=="4 Dragon")
					icon='4 Dragon.dmi'
				if(usr.Class=="5 Dragon")
					icon='5 Dragon.dmi'
				if(usr.Class=="6 Dragon")
					icon='6 Dragon.dmi'
				if(usr.Class=="7 Dragon")
					icon='7 Dragon.dmi'
			if(Race=="Meta")
				if(pgender=="Male")
					icon='MetaM.dmi'
				else
					icon='MetaF.dmi'
			if(Race=="Android")
				if(pgender=="Male") switch(input("Choose your skin color", "", text) in list ("Pale", "Tan", "Dark","Robot"))
					if("Pale") icon='White Male.dmi'
					if("Tan") icon='Tan Male.dmi'
					if("Dark") icon='Black Male.dmi'
					if("Robot") icon='GochekAndroid.dmi'
				else switch(input("Choose your skin color", "", text) in list ("Pale", "Tan", "Dark","Robot"))
					if("Pale") icon='Whitefemale.dmi'
					if("Tan") icon='BaseTanFemale.dmi'
					if("Dark") icon='Black Female.dmi'
					if("Robot") icon='GochekAndroid.dmi'
			if(Race=="Space Pirate"&&pgender=="Female"||Race=="Space Pirate (Bojack)"&&pgender=="Female") icon='white female.dmi'
			if(Race=="Spirit Doll") icon='Spirit Doll.dmi'
			if(Race=="Cyborg"|Race=="1/16th Saiyan"|Race=="Demigod"|Race=="Intelijin"|Race=="Quarter-Saiyan"|Race=="Mutant Saiyan"|Race=="Human" | Race=="Saiyan" | Race=="Half-Saiyan" || Race=="Half-Breed"&&ParentI==0)
				if(pgender=="Male") switch(input("Choose your skin color", "", text) in list ("Pale", "Tan", "Dark",))
					if("Pale") icon='BaseWhiteMale.dmi'
					if("Tan") icon='BaseTanMale.dmi'
					if("Dark") icon='BaseBlackMale.dmi'
				else switch(input("Choose your skin color", "", text) in list ("Pale", "Tan", "Dark",))
					if("Pale") icon='BaseWhiteFemale.dmi'
					if("Tan") icon='BaseTanFemale.dmi'
					if("Dark") icon='BaseBlackFemale.dmi'
				if(Race=="Demigod") icon+=rgb(40,60,60)
			if(Race=="Changeling")
				if(Class=="Frieza Type") icon='Changeling.dmi'
				if(Class=="Koola Type") icon='Changeling Koola.dmi'
				if(Class=="King Kold Type") icon='Changeling Kold.dmi'
			if(Race=="Spicer") icon='Makyojin.dmi'
			if(Race=="Genie")
				var/red=input("How much red do you want to put into your Body?") as num
				var/green=input("How much green do you want to put into your Body?") as num
				var/blue=input("How much blue do you want to put into your Body?") as num
				var/Playericon
				if(pgender=="Male") Playericon='Custom_Icon.dmi'
				else Playericon='Custom_Icon_Female.dmi'
				Playericon += rgb(red,green,blue)
				icon=Playericon
			if(Race=="God")
				var/Playericon
				if(pgender=="Male") Playericon='Kaio.dmi'
				else Playericon='BaseTanFemale.dmi'
				icon=Playericon
			if(Race=="Ogre")
				var/red=input("How much red do you want to put into your Body?") as num
				var/green=input("How much green do you want to put into your Body?") as num
				var/blue=input("How much blue do you want to put into your Body?") as num
				var/Playericon
				if(pgender=="Male") Playericon='ogre base.dmi'
				else Playericon='orge female.dmi'
				Playericon += rgb(red,green,blue)
				icon=Playericon
			if(Race=="Shapeshifter")
				switch(input("Choose appearance", "", text) in list ("Alien","Cat","Dog","Bat","Bunny"))
					if("Alien")
						icon='Base_Skully.dmi'
					if("Cat")
						icon='cat.dmi'
					if("Dog")
						icon='dog.dmi'
					if("Bat")
						icon='bat.dmi'
					if("Bunny")
						icon='bunny.dmi'

			if(Race=="Space Pirate"||Race=="Space Pirate (Bojack)")
				var/red=HairR
				var/green=HairG
				var/blue=HairB
				var/Playericon='hair_radits.dmi'
				Playericon+=rgb(red,green,blue)
				truehair=Playericon
				icon='spacepirate.dmi'
			if(Race=="Demon")
				var/Playericon
				switch(input("Choose appearance", "", text) in list ("Normal (Male and Female)","Devil","Black Demon","Janemba"))
					if("Normal (Male and Female)")
						if(pgender=="Male") Playericon='BaseTanMale.dmi'
						else Playericon='BaseTanFemale.dmi'
						icon=Playericon
					if("Devil")
						Playericon='Demon1.dmi'
						icon=Playericon
					if("Black Demon")
						Playericon='Demon2.dmi'
						icon=Playericon
					if("Janemba")
						Playericon='Demon3.dmi'
						icon=Playericon
			if(Race=="Majin")
				var/red=input("How much red do you want to put into your Body?") as num
				var/green=input("How much green do you want to put into your Body?") as num
				var/blue=input("How much blue do you want to put into your Body?") as num
				var/Playericon='Majin1.dmi'
				Playericon += rgb(red,green,blue)
				icon=Playericon
			if(Race=="Namekian"|Race=="New Ramek")
				var/nicon='Namek.dmi'
				switch(input("Choose your skin color","",text) in list("Light Green", "Green", "Dark Green",))
					if("Light Green")
						nicon+=rgb(30,30,30)
						icon=nicon
					if("Green") icon=nicon
					if("Dark Green")
						nicon-=rgb(30,30,30)
						icon=nicon
			if(Race=="Ancient Namekian")
				var/image/I=image(icon='Namek.dmi')
				I.icon-=rgb(60,60,60)
				icon=I
			if(Race=="Mutant Saiyan") icon+=rgb(21,23,34)
			if(Race=="Half-Breed"&&ParentI||Race=="Half-Saiyan"&&ParentI)
				icon=Parent_Icon
			oicon=icon
		Aura_Color()
			AuraR=input("Aura red") as num
			AuraG=input("Aura green") as num
			AuraB=input("Aura blue") as num
			var/aura='Aura Normal.dmi'
			if(Race=="Demon")
				Over=1
				aura='Black Demonflame.dmi'
			if(Race=="Spicer")
				Over=1
				aura='AuraKiia.dmi'
			aura+=rgb(AuraR,AuraG,AuraB)
			AURA=aura
			ssj4aura='Aura SSj4.dmi'
			ssj4aura+=rgb(AuraR,AuraG,AuraB)
		Blast_Color()
			alert("Now customize your blast color")
			blastR=input("Blast red") as num
			blastG=input("Blast green") as num
			blastB=input("Blast blue") as num
		Locate()
			client.view="[screenx]x[screeny]"
			if(Noobs.Find(src.key))
				MaxKi/=10
				RecordBP/=10
				Base_BP/=10
				MaxBP/=10
				BP/=10
				BPMod/=10
				if(RecordBP>1)
					RecordBP=1
				if(MaxKi>1)
					MaxKi=1
				OOCchannel=2
				src<<"<b><h1>((Good try trying to avoid noobing, enjoy permanent stay at Noob World :D!))"
				Mutes.Add(src.key)
				loc=locate(140,140,14)
			else if(usr.Planet=="Earth")
				loc=locate(74,239,1)
			else if(usr.Planet=="Ramek")
				loc=locate(125,200,2)
			else if(usr.Planet=="Vegeta")
				loc=locate(128,283,3)
			else if(usr.Planet=="Arconia")
				loc=locate(212,192,5)
			else if(usr.Planet=="Kanzabar")
				loc=locate(209,125,11)
			else if(usr.Planet=="Changeling Planet")
				loc=locate(261,297,4)
			else if(usr.Planet=="Arlia")
				loc=locate(100,255,21)
			else if(usr.Planet=="Heaven")
				loc=locate(175,115,10)
			else if(usr.Planet=="Hell")
				loc=locate(65,258,9)
			else if(usr.Planet=="Large Space Station")
				loc=locate(740,840,25)
			else if(usr.Planet=="Small Space Station")
				loc=locate(53,158,27)
			else if(usr.Planet=="Big Gete Star")
				loc=locate(190,240,19)
			else if(usr.Planet=="Negative Earth")
				loc=locate(75,240,20)
			else if(usr.Planet=="Interdimension")
				loc=locate(205,250,24)
			else if(usr.Planet=="Afterlife")
				loc=locate(175,125,6)
			else if(usr.dead)
				loc=locate(175,125,6)
			else if(Race=="Half-Breed"&&Parent!=""||Race=="New Namekian"&&Parent!="")
				for(var/mob/M)
					if(src.Parent==M)
						loc=locate(M.x-1,M.y,M.z)
						M.Pregnant=0
						if(M.Egg)
							del(M)

mob/var
	eyeicon
	eye


mob/var/BodyType
mob/proc/BodyType()
	var/Choice=alert(src,"What type of body do you want?","","Medium","Small","Large")
	switch(Choice)
		if("Medium")
			Choice=alert(src,"Choosing Medium will leave your stats as they are, most males are this, although it is not uncommon for females as well, do you want this?","","Yes","No")
			switch(Choice)
				if("No") BodyType()
				if("Yes") BodyType="Medium"
		if("Small")
			Choice=alert(src,"Small will make you able to land hits easier, dodge easier, attack faster, run faster, heal faster, and recover energy faster, but you will take a -severe- cut in strength and endurance, this setting is modeled as a female archetype, do you want this?","","Yes","No")
			switch(Choice)
				if("No") BodyType()
				if("Yes")
					StrMod*=0.6
					EndMod*=0.8
					SpdMod*=4
					OffenseMod*=2
					DefenseMod*=2
					refire*=0.8
					orefire*=0.8
					HPRegen*=0.8
					KiRegen*=1.8
					BodyType="Small"
		if("Large")
			Choice=alert(src,"Large is like being a giant, far beyond any normal person in size. You will receive an insanely huge boost in Endurance, and a still insane but less boost to Strength, but you will attack slower, heal slower, recover energy slower, be easier to hit, and easier to dodge, do you want this?","","Yes","No")
			switch(Choice)
				if("No") BodyType()
				if("Yes")
					StrMod*=2
					EndMod*=4
					OffenseMod*=0.8
					DefenseMod*=0.8
					HPRegen*=1.8
					KiRegen*=0.8
					refire*=1.2
					orefire*=1.2
					BodyType="Large"