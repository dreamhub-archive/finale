mob/proc/CheckRank()
	if(Turtle==key) Turtle=null
	if(Crane==key) Crane=null
	if(Changeling_Lord==key) Changeling_Lord=null
	if(Demon_Lord==key) Demon_Lord=null
	if(Earth_Guardian==key) Earth_Guardian=null
	if(Assistant_Guardian==key) Assistant_Guardian=null
	if(Namekian_Elder==key) Namekian_Elder=null
	if(North_God==key) North_God=null
	if(South_God==key) South_God=null
	if(East_God==key) East_God=null
	if(West_God==key) West_God=null
	if(Grand_God==key) Grand_God=null
	if(Supreme_God==key) Supreme_God=null
	if(King_of_Vegeta==key) King_of_Vegeta=null
	if(President==key) President=null
	if(Changeling_Lord==key) Changeling_Lord=null
	if(King_Of_Hell==key) King_Of_Hell=null
	if(King_Of_Acronia==key) King_Of_Acronia=null
	if(Saibamen_Rouge_Leader==key) Saibamen_Rouge_Leader=null
	if(King_Yemma==key) King_Yemma=null
obj/RankChat/verb/RankChat(msg as text)
	set category="Rank"
	for(var/mob/A) for(var/obj/RankChat/B in A.contents) A<<"<font size=[A.TextSize]><font color=#FF5500>(RankChat)[usr.name]: [html_encode(msg)]"
mob/proc/Rank_Verb_Assign()
	for(var/obj/RankChat/A in contents) del(A)
	if(Crane==key)
		contents+=new/obj/RankChat
		verbs+=/mob/Rank/verb/TeachChaos_Ray
		verbs+=/mob/Rank/verb/TeachTaiyoken
		verbs+=/mob/Rank/verb/TeachSplitForm
		verbs+=/mob/Admin1/verb/Narrate
	if(Turtle==key)
		verbs+=/mob/Rank/verb/Make_Shell
		verbs+=/mob/Rank/verb/TeachSamesamesa
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Get_Radar
		verbs+=/mob/Rank/verb/TeachSplitForm
		contents+=new/obj/RankChat
	if(Saibamen_Rouge_Leader==key)
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/TeachSplitForm
		contents+=new/obj/RankChat
	if(Geti==key)
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/TeachSplitForm
		verbs+=/mob/Rank/verb/MakeWeights
		verbs+=/mob/Rank/verb/TeachKiBurst
	if(King_Of_Hell==key)
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Keep_Body
	if(King_Yemma==key)
		verbs+=/mob/Rank/verb/Go_To_Heavan_Or_Hell
	if(King_Of_Acronia==key)
		verbs+=/mob/Rank/verb/TeachKillDriver
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Narrate
	if(Demon_Lord==key)
		contents+=new/obj/Majinize
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Narrate
		for(var/obj/Unlock_Potential/A in contents) del(A)
		verbs+=/mob/Rank/verb/Reincarnate
		verbs+=/mob/Rank/verb/Keep_Body
	if(Grand_God==key)
		for(var/obj/Unlock_Potential/A in contents) del(A)
		contents+=new/obj/Unlock_Potential
		verbs+=/mob/Rank/verb/Restore_Youth
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Keep_Body
		for(var/obj/Mystify/M in contents) del(M)
		contents+=new/obj/Mystify
		verbs+=/mob/Rank/verb/Reincarnate
	if(Supreme_God==key)
		for(var/obj/Unlock_Potential/A in contents) del(A)
		contents+=new/obj/Unlock_Potential
		for(var/obj/Mystify/A in contents) del(A)
		contents+=new/obj/Mystify
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Reincarnate
		verbs+=/mob/Rank/verb/Keep_Body
	if(capt==key)
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Teach_Galactic_Gun
	if(King_of_Vegeta==key)
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Teach_Galactic_Gun
		verbs+=typesof(/mob/RTax/verb)
	if(mutany==key)
		verbs+=/mob/Rank/verb/TeachKiBurst
		verbs+=/mob/Admin1/verb/Narrate
	if(President==key)
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=typesof(/mob/ETax/verb)
	if(West_God==key)
		verbs+=/mob/Rank/verb/TeachSelfDestruct
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/TeachBusterBarrage
		verbs+=/mob/Rank/verb/Keep_Body
	if(East_God==key)
		verbs+=/mob/Rank/verb/TeachKiBurst
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Keep_Body
	if(South_God==key)
		verbs+=/mob/Rank/verb/TeachBodyExpand
		verbs+=/mob/Rank/verb/Go_To_Planet
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Keep_Body
	if(North_God==key)
		verbs+=/mob/Rank/verb/TeachShinken
		verbs+=/mob/Rank/verb/TeachSpiritBomb
		verbs+=/mob/Admin1/verb/Observe
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/Keep_Body
	if(Assistant_Guardian==key)
		verbs+=/mob/Rank/verb/Grow_Senzu_Bean
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/MakeWeights
		verbs+=/mob/Rank/verb/Keep_Body
	if(Earth_Guardian==key)
		verbs+=/mob/Rank/verb/Permission
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/MakeWeights
		verbs+=/mob/Rank/verb/Keep_Body
		verbs+=/mob/Rank/verb/Teach_Fusion_Dance
		verbs+=/mob/Rank/verb/Create_Earth_DBs
	if(Namekian_Elder==key)
		verbs+=/mob/Rank/verb/Create_Namek_DBs
		verbs+=/mob/Rank/verb/Appoint_Elder
		verbs+=/mob/Admin1/verb/Dead
		verbs+=/mob/Admin1/verb/Narrate
		verbs+=/mob/Rank/verb/MakeWeights
		verbs+=/mob/Rank/verb/Keep_Body
		for(var/obj/Unlock_Potential/A in contents) del(A)
		contents+=new/obj/Unlock_Potential
	if(Admin) contents+=new/obj/RankChat
proc/Save_Rank()
	var/savefile/S=new("RANK")
	S["DL"]<<Demon_Lord
	S["EG"]<<Earth_Guardian
	S["KOM"]<<King_Of_Hell
	S["KOA"]<<King_Of_Acronia
	S["SRL"]<<Saibamen_Rouge_Leader
	S["AG"]<<Assistant_Guardian
	S["NELD"]<<Namekian_Elder
	S["NE"]<<North_Elder
	S["SE"]<<South_Elder
	S["EE"]<<East_Elder
	S["WE"]<<West_Elder
	S["NK"]<<North_God
	S["SK"]<<South_God
	S["EK"]<<East_God
	S["WK"]<<West_God
	S["GK"]<<Grand_God
	S["SPK"]<<Supreme_God
	S["KOV"]<<King_of_Vegeta
	S["PRS"]<<President
	S["TURT"]<<Turtle
	S["Crane"]<<Crane
	S["Yemma"]<<King_Yemma
	S["KOP"]<<capt
	S["ML"]<<mutany
	S["Geti"]<<Geti
	S["Arlian"]<<Arlian
proc/Load_Rank()
	if(fexists("RANK"))
		var/savefile/S=new("RANK")
		S["DL"]>>Demon_Lord
		S["EG"]>>Earth_Guardian
		S["KOM"]>>King_Of_Hell
		S["KOA"]>>King_Of_Acronia
		S["SRL"]>>Saibamen_Rouge_Leader
		S["AG"]>>Assistant_Guardian
		S["NELD"]>>Namekian_Elder
		S["NE"]>>North_Elder
		S["SE"]>>South_Elder
		S["EE"]>>East_Elder
		S["WE"]>>West_Elder
		S["NK"]>>North_God
		S["SK"]>>South_God
		S["EK"]>>East_God
		S["WK"]>>West_God
		S["GK"]>>Grand_God
		S["SPK"]>>Supreme_God
		S["KOV"]>>King_of_Vegeta
		S["PRS"]>>President
		S["TURT"]>>Turtle
		S["Crane"]>>Crane
		S["Yemma"]>>King_Yemma
		S["KOP"]>>capt
		S["ML"]>>mutany
		S["Geti"]>>Geti
		S["Arlian"]>>Arlian
var
	Turtle //Can make shells up to 10000 pounds, can use and teach Samesamesa
	Crane
	Geti


	Changeling_Lord
	Demon_Lord //Can Majinize

	Earth_Guardian //Can make HBTC Keys, can make Magnitude_Spheres if they are Namekian.
	GuardianPower
	Assistant_Guardian //Can grow Senzu Beans, Can activate Sacred Water Portal.

	King_Of_Hell
	King_Of_Acronia
	Saibamen_Rouge_Leader
	King_Yemma

	Namekian_Elder //Can make Magnitude_Spheres. Keeper of 3 Magnitude_Spheres. Can assign Elders.
	ElderPower
	North_Elder //Keeper of 1 Dragonball.
	South_Elder //Keeper of 1 Dragonball.
	East_Elder //Keeper of 1 Dragonball.
	West_Elder //Keeper of 1 Dragonball.

	North_God //Can teach Shinken and Spirit Bomb.
	South_God //Can teach Body Expansion. (x2 Str, x1.2 End, /1.2 Spd, -2% Stam per second.)
	East_God //Can teach Ki Burst. (x2 Ki Power, -2% Stam per second.)
	West_God //Can teach Self Destruction.
	Grand_God //Can teleport to Grand Gods.
	Supreme_God //Can grant Mystic indefinitely and teleport to Grand Gods.
	Arlian
	capt
	mutany
	King_of_Vegeta //Can tax up to 100 zenni an hour, assign bounties, Can observe People
	//using Crystal Ball. Can invite People to Royal Army and
	//Raise army ranks (by numbers) and decide whether or not to tax People in the army, can also
	//decommission those in the army and give them the rank of former soldier rank ??. Saiyans only.

	President //Can tax up to 30 zenni an hour, must be elected.
	//Can give Go To HQ verb, can commission and decommission police and
	//decide whether or not to tax exempt police, police retain their rank through retirement.
	//Can assign bounties.

	EarthTax=1 //The amount collected each tax period.
	EarthBank=5000 //Taxes collected.
	Eexempt

	VegetaTax=1
	VegetaBank=10000
	Vexempt
mob/var
	Prince
	Princess
	Chief
	PoliceStatus //Active, Retired. Can receive bounty by jailing the perp, not killing.
	PoliceRank=1
	Commander
	ArmyStatus //Active, Retired.
	ArmyRank=1
	taxtimer=0
	bounty=0
	RTaxExempt=0
	ETaxExempt=1
mob/Admin2/verb/GiveRank(mob/M in world)
	set category="Admin"
	switch(input("Give Rank", "", text) in list ("Earth Guardian","Geti Star King","Arlian King","Earth Assistant Guardian"\
	,"Namekian Elder","North Elder","South Elder","East Elder","West Elder","King Yemma",\
	"Grand God","Supreme God","King of Vegeta","President","North God","South God",\
	"East God","West God","Demon Lord","Changeling Lord","Turtle","Crane","King Of Mayko","King Of Acronia","Saibamen Rouge Leader","Captain/King of Pirates","Mutany Leader","None",))
		if("Changeling Lord")
			Changeling_Lord=M.key
		if("Demon Lord") Demon_Lord=M.key
		if("Earth Guardian") Earth_Guardian=M.key
		if("King Of Mayko") King_Of_Hell=M.key
		if("King Of Acronia") King_Of_Acronia=M.key
		if("Saibamen Rouge Leader") Saibamen_Rouge_Leader=M.key
		if("Earth Assistant Guardian") Assistant_Guardian=M.key
		if("Namekian Elder") Namekian_Elder=M.key
		if("North Elder") North_Elder=M.key
		if("South Elder") South_Elder=M.key
		if("East Elder") East_Elder=M.key
		if("West Elder") West_Elder=M.key
		if("Grand God") Grand_God=M.key
		if("Supreme God") Supreme_God=M.key
		if("King of Vegeta") King_of_Vegeta=M.key
		if("President") President=M.key
		if("North God") North_God=M.key
		if("South God") South_God=M.key
		if("East God") East_God=M.key
		if("West God") West_God=M.key
		if("Turtle") Turtle=M.key
		if("Crane") Crane=M.key
		if("King Yemma") King_Yemma=M.key
		if("Captain/King of Pirates") capt=M.key
		if("Geti Star King") Geti=M.key
		if("Mutany Leader") mutany=M.key
		if("Arlian King") Arlian=M.key
	M.Rank_Verb_Assign()
var/Ranks={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>

</body><html>"}
mob/verb/Ranks()
	set category="Other"
	Ranks={"<html>
<head><title>Ranks</head></title><body>
<body bgcolor="#000000"><font size=2><font color="#00FFFF"><b><i>
Earth Guardian: [Earth_Guardian]<br>
Korin: [Assistant_Guardian]<br>
Namekian Elder: [Namekian_Elder]<br>
North God: [North_God]<br>
South God: [South_God]<br>
Mayko King: [King_Of_Hell]<br>
King Yemma: [King_Yemma]<br>
East God: [East_God]<br>
West God: [West_God]<br>
King Of Acronia: [King_Of_Acronia]<br>
Saibamen Rouge Leader: [Saibamen_Rouge_Leader]<br>
Grand God: [Grand_God]<br>
Godshin: [Supreme_God]<br>
Demon Lord: [Demon_Lord]<br>
Changeling Lord: [Changeling_Lord]<br>
King/Queen of Vegeta: [King_of_Vegeta]<br>
President: [President]<br>
Turtle Hermit: [Turtle]<br>
Crane Hermit: [Crane]<br>
Geti Star King/Queen: [Geti]<br>
Captain/King of Pirates: [capt]<br>
Mutany Leader: [mutany]<br><br><br>
</body><html>"}
	Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
*Vegeta Priviledged*<br>
</body><html>"}
	for(var/mob/A) if(A.Prince)
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Prince [A] ([A.key])<br>
</body><html>"}
	for(var/mob/A) if(A.Princess)
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Princess [A] ([A.key])<br>
</body><html>"}
	for(var/mob/A) if(A.Commander&&A.ArmyStatus=="Active")
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Active Commander [A] ([A.key]), Rank [A.ArmyRank]<br>
</body><html>"}
	for(var/mob/A) if(A.ArmyStatus=="Active"&&!A.Commander)
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Active Soldier [A] ([A.key]), Rank [A.ArmyRank]<br>
</body><html>"}
	for(var/mob/A) if(A.ArmyStatus=="Retired"&&A.Commander)
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Retired Commander [A] ([A.key]), Rank [A.ArmyRank]<br>
</body><html>"}
	for(var/mob/A) if(A.ArmyStatus=="Retired"&&!A.Commander)
		Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#FFCC00"><b><i>
Retired Soldier [A] ([A.key]), Rank [A.ArmyRank]<br>
</body><html>"}
	Ranks+={"<html>
<head><title>Ranks</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#22FF22"><b><i>
<br><br>*Taxes*<br>
Tax on Earth is [EarthTax]z<br>
Tax on Vegeta is [VegetaTax]z<br><br>
<font color="#FFFF00">
Total Players since last reboot: [PlayerCount]<br>
</body><html>"}
	usr<<browse(Ranks,"window=Ranks;size=500x500")
//Crane Hermit
mob/Rank/verb/TeachChaos_Ray(mob/M in view(1))
	set category="Rank"
	var/hasit
	for(var/obj/KiAttacks/Chaos_Ray/A in M.contents) hasit=1
	if(!hasit)
		if(M.kimanip>=2.2)
			M.contents+=new/obj/KiAttacks/Chaos_Ray
			view(usr)<<"[usr] has taught [M] the Chaos Ray ray."
		else usr<<"They do not have enough ki manipulation to learn this."
	else usr<<"They already know it."
mob/Rank/verb/Teach_Fusion_Dance(mob/M in view(1))
	set category="Rank"
	var/hasit
	for(var/obj/Fusion_dance/A in M.contents) hasit=1
	if(!hasit)
		if(M.kimanip>=2.2)
			M.contents+=new/obj/Fusion_dance/verb/Fusion_Dance()
			view(usr)<<"[usr] has taught [M] the Fusion Dance."
		else usr<<"They do not have enough ki manipulation to learn this."
	else usr<<"They already know it."
mob/Rank/verb/TeachTaiyoken(mob/M in view(1))
	set category="Rank"
	var/hasit
	for(var/obj/Taiyoken/A in M.contents) hasit=1
	if(!hasit)
		if(M.kimanip>=1.2)
			M.contents+=new/obj/Taiyoken
			view(usr)<<"[usr] has taught [M] the Taiyoken skill."
		else usr<<"They do not have enough ki manipulation to learn this."
	else usr<<"They already know it."
//Turtle Hermit
mob/Rank/verb/TeachSplitForm(mob/M in view(1))
	set category="Rank"
	if(!M.hasSplitform)
		M.hasSplitform=1
		M.contents+=new/obj/SplitForm
		view(usr)<<"[usr] has taught [M] the Split form ability."
	usr<<"They already have this ability."
mob/Rank/verb/Get_Radar()
	set category="Rank"
	usr<<"You make a Dragonball Radar."
	var/obj/A=new/obj/items/Radar
	A.loc=locate(x,y,z)
mob/Rank/verb/Make_Shell()
	set category="Rank"
	var/obj/items/A=new/obj/items/Weighted_Gi
	A.icon='Turtle Shell.dmi'
	A.name="Turtle Shell"
	contents+=A
mob/var/knowsSamesamesa
mob/Rank/verb/TeachSamesamesa(mob/M in view(1))
	set category="Rank"
	if(!M.knowsSamesamesa)
		if(M.kimanip>=2)
			view(usr)<<"[usr] teaches [M] Samesamesa"
			M.knowsSamesamesa=1
			M.contents+=new/obj/KiAttacks/Samesamesa
			var/type=rand(1,6)
			if(type==1) M.Samesamesaicon='Kamehameha1.dmi'
			if(type==2) M.Samesamesaicon='Kamehameha2.dmi'
			if(type==3) M.Samesamesaicon='Kamehameha3.dmi'
			if(type==4) M.Samesamesaicon='Kamehameha4.dmi'
			if(type==5) M.Samesamesaicon='Kamehameha5.dmi'
			if(type==6) M.Samesamesaicon='Kamehameha6.dmi'
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"They already know it."
//Earth Guardian.
mob/Rank/verb/MakeWeights() //And assistant guardian
	set category="Rank"
	var/obj/items/A=new/obj/items/Weighted_Gi
	A.name="Weighted Shirt"
	A.icon+=rgb(0,0,100)
	contents+=A
obj/Tech_Clothes/verb/Make_Tech_Clothes() //And assistant guardian
	set category="Skills"
	var/obj/items/A=new/obj/items/Energy_Drain_Gloves
	A.icon+=rgb(0,0,100)
	usr.contents+=A
obj/Make_Core/verb/Create_Core_Computer()
	set category="Skills"
	var/obj/A=new/obj/Core_Computer
	A.loc=locate(usr.x-1,usr.y,usr.z)
obj/Make_Central_Computer/verb/Create_Central_Computer()
	set category="Skills"
	var/obj/A=new/obj/Central_Computer
	A.loc=locate(usr.x-1,usr.y,usr.z)
mob/var/permission=0
mob/Rank/verb/Permission(mob/M in view(6))
	set category="Rank"
	switch(input("Give permission for [M] to enter the fight room?", "", text) in list ("Yes","No",))
		if("Yes")
			usr<<"You give [M] permission to use the fight room"
			M.permission=1
		if("No")
			usr<<"You deny [M] permission to use the fight room"
			M.permission=0
mob/Rank/verb/Create_Earth_DBs()
	set category="Rank"
	set name="Magnitude_Spheres"
	for(var/obj/items/dbs/edbs/A)
		usr<<"There are already Magnitude_Spheres."
		return
	if(!eMagnitude_Spheres&&Race=="Namekian")
		eMagnitude_Spheres=1
		usr<<"You create Magnitude_Spheres in your inventory."
		contents+=new/obj/items/dbs/edbs/edb1
		contents+=new/obj/items/dbs/edbs/edb2
		contents+=new/obj/items/dbs/edbs/edb3
		contents+=new/obj/items/dbs/edbs/edb4
		contents+=new/obj/items/dbs/edbs/edb5
		contents+=new/obj/items/dbs/edbs/edb6
		contents+=new/obj/items/dbs/edbs/edb7
		usr<<"The Magnitude_Spheres are scattered across their Planet."
		for(var/obj/items/dbs/edbs/D in contents)
			var/xx=rand(1,300)
			var/yy=rand(1,300)
			D.loc=locate(xx,yy,1)
		for(var/obj/items/dbs/ndbs/D in contents)
			var/xx=rand(1,300)
			var/yy=rand(1,300)
			D.loc=locate(xx,yy,2)
	else usr<<"There are already some Magnitude_Spheres around."
//Namekian Elder.
mob/Rank/verb/Create_Namek_DBs()
	set category="Rank"
	set name="Magnitude_Spheres"
	for(var/obj/items/dbs/ndbs/A)
		usr<<"There are already Magnitude_Spheres."
		return
	if(!nMagnitude_Spheres&&Race=="Namekian")
		nMagnitude_Spheres=1
		usr<<"You create Magnitude_Spheres in your inventory."
		contents+=new/obj/items/dbs/ndbs/ndb1
		contents+=new/obj/items/dbs/ndbs/ndb2
		contents+=new/obj/items/dbs/ndbs/ndb3
		contents+=new/obj/items/dbs/ndbs/ndb4
		contents+=new/obj/items/dbs/ndbs/ndb5
		contents+=new/obj/items/dbs/ndbs/ndb6
		contents+=new/obj/items/dbs/ndbs/ndb7
		usr<<"The Magnitude_Spheres are scattered across their Planet."
		for(var/obj/items/dbs/edbs/D in contents)
			var/xx=rand(1,300)
			var/yy=rand(1,300)
			D.loc=locate(xx,yy,1)
		for(var/obj/items/dbs/ndbs/D in contents)
			var/xx=rand(1,300)
			var/yy=rand(1,300)
			D.loc=locate(xx,yy,2)
	else usr<<"There are already some Magnitude_Spheres around."
mob/Rank/verb/Appoint_Elder(mob/M in oview(1))
	set category="Rank"
	if(M.Race=="Namekian")
		switch(input("Give Rank", "", text) in list ("North Elder","South Elder",\
		"East Elder","West Elder","None",))
			if("North Elder") North_Elder=M.key
			if("South Elder") South_Elder=M.key
			if("East Elder") East_Elder=M.key
			if("West Elder") West_Elder=M.key
	else usr<<"It is Namekian law to only appoint Namekians."
	M.Rank_Verb_Assign()
//Assistant Earth Guardian.
mob/var/tmp/GrowingBean
mob/Rank/verb
	Grow_Senzu_Bean()
		set category="Rank"
		if(!GrowingBean)
			GrowingBean=1
			usr<<"You start growing a Senzu bean, this will take a minute..."
			sleep(600)
			var/obj/A=new/obj/items/Senzu
			A.loc=locate(x,(y-1),z)
			usr<<"All done."
			GrowingBean=0
		else usr<<"You must wait til you grow this one first."
mob/verb
	Grow_Apple()
		set category="Skills"
		if(!GrowingBean)
			GrowingBean=1
			usr<<"You start growing a small Apple tree, this will take a minute..."
			sleep(600)
			var/obj/A=new/obj/items/Apple
			A.loc=locate(x,(y-1),z)
			usr<<"All done."
			GrowingBean=0
		else usr<<"You must wait til you grow this one first."
mob/OwnerAdmin/verb
	Grow_Strange_Fruit()
		set category="Skills"
		if(!GrowingBean)
			GrowingBean=1
			usr<<"You start growing a Strange Fruit, this will take a minute..."
			sleep(600)
			var/obj/A=new/obj/items/Strange_Fruit
			A.loc=locate(x,(y-1),z)
			usr<<"All done."
			GrowingBean=0
		else usr<<"You must wait til you grow this one first."
obj/Portal_Jar
	icon='props.dmi'
	icon_state="Closed"
	density=1
	var/open=0
	verb/Open_Jar()
		set category="Other"
		set src in oview(1)
		if(usr.key==Assistant_Guardian)
			if(!open)
				open=1
				icon_state="Open"
				view(9)<<"[usr] opens the jar."
				sleep(600)
				icon_state="Closed"
				open=0
		else usr<<"You cant seem to open it, its locked by magic or something."
	verb/Enter_Jar()
		set category="Other"
		set src in oview(1)
		if(open)
			view(9)<<"[usr] gets in the jar and is whisked away into another world."
			usr.loc=locate(150,150,24)
		else usr<<"You cant get in the jar its closed."
mob/var/sacredwater
obj/Sacred_Water
	icon='Turfs 13.dmi'
	icon_state="Water"
	density=1
	verb/Drink()
		set category="Other"
		set src in oview(1)
		if(!usr.sacredwater)
			if(usr.End>10)
				usr.sacredwater=1
				usr<<"You drink the Sacred Water..."
				sleep(30)
				usr<<"Somethings happening..."
				sleep(30)
				usr<<"Hm, guess it was nothing!"
				sleep(30)
				usr<<"Suddenly you fall over and feel as if you have been hit by a brick."
				usr.KO()
				usr.loc=locate(205,128,15)
				sleep(300)
				usr.Un_KO()
				usr<<"You wake up in Korin's Tower where you started and feel hurt."
				usr<<"The fact that you feel so bad proves it wasnt a dream I guess."
				sleep(30)
				usr<<"<font color=yellow>!!*Battle Power has increased*!!"
				usr<<"<font color=yellow>!!*Endurance has increased*!!"
				usr.RecordBP+=GG*usr.BPMod*World_BP_Mod
				usr.End+=(500*usr.EndMod)

			else
				usr<<"You drink the Sacred Water..."
				sleep(30)
				usr<<"Somethings happening..."
				sleep(30)
				usr<<"Hm, guess it was nothing!"
				sleep(30)
				usr.Body_Parts()
				usr<<"The Sacred Water suddenly kills you!"
		else
			usr<<"You drink the sacred water... Nothing happens."
			usr.loc=locate(205,128,1)
//Grand God
mob/Rank/verb/Restore_Youth()
	set category="Skills"
	var/mob/M=input("Which mob?","Mob") as null|mob in view(1)
	if(!M) return
	var/age=input("Restore them to what age? Between 0 and 25") as num
	if(age<0) age=0
	if(age>25) age=25
	switch(input(M,"(Offerer=[usr]) Do you want your age to be restored to [age] years?", "", text) in list ("No", "Yes",))
		if("Yes")
			M.Age=age
			M.Body=age
		if("No") usr<<"[M] declined your offer."
//All Gods
mob/Rank/verb/
	Go_To_Planet()
		set category="Rank"
		switch(input("Give Rank", "", text) in list ("North","South","East","West","Grand","None",))
			if("North") loc=locate(170,280,9)
			if("South") loc=locate(170,50,9)
			if("East") loc=locate(260,160,9)
			if("West") loc=locate(100,180,9)
			if("Grand")
				if(Grand_God==key|Supreme_God==key) loc=locate(90,250,8)
				else usr<<"Only Supreme or Grand God can teleport there."
//King Yemma
mob/Rank/verb/
	Go_To_Heavan_Or_Hell()
		set category="Rank"
		switch(input("Give Rank", "", text) in list ("Hell","Heavan","None",))
			if("Hell") loc=locate(64,290,9)
			if("Heavan") loc=locate(175,140,10)
mob/var/knowgalacticgun
mob/Rank/verb/Teach_Galactic_Gun(mob/M in view(1))
	set category="Rank"
	if(!M.knowsSamesamesa||!M.knowgalacticgun)
		if(M.kimanip>=2)
			view(usr)<<"[usr] teaches [M] Galactic Gun!"
			M.knowgalacticgun=1
			M.contents+=new/obj/KiAttacks/Galactic_Gun
			M.Glacticgunicon='galacticgun.dmi'
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"They already know it."
//North God
mob/var/hasShinken
mob/var/hasspiritbomb
mob/Rank/verb
	TeachShinken(mob/M in view(1))
		set category="Rank"
		if(!M.hasShinken)
			if(M.kimanip>=3&&M.MaxKi>250)
				M.hasShinken=1
				M.contents+=new/obj/Shinken
				view(9)<<"[usr] teaches [M] Shinken."
			else usr<<"Their ki manipulation and max ki is not high enough."
		else usr<<"[M] already knows Shinken..."
	TeachSpiritBomb(mob/M in view(1))
		set category="Rank"
		if(!M.hasspiritbomb)
			if(M.kimanip>=5)
				M.hasspiritbomb=1
				M.contents+=new/obj/KiAttacks/Spirit_Bomb
				view(9)<<"[usr] teaches [M] the Spirit Bomb."
			else usr<<"Their ki manipulation is not high enough."
		else usr<<"[M] already knows the Spirit Bomb..."
//King Of Arconcia
mob/var/haskilldriver
mob/Rank/verb
	TeachKillDriver(mob/M in view(1))
		set category="Rank"
		if(!M.haskilldriver)
			if(M.kimanip>=5)
				M.haskilldriver=1
				M.contents+=new/obj/KiAttacks/Kill_Driver
				view(9)<<"[usr] teaches [M] the Death Ball."
			else usr<<"Their ki manipulation is not high enough."
		else usr<<"[M] already knows the Death Ball.."
//South God
mob/var/hasexpand
mob/Rank/verb/TeachBodyExpand(mob/M in view(1))
	set category="Rank"
	if(!M.hasexpand)
		if(M.kimanip>=3)
			M.hasexpand=1
			M.contents+=new/obj/Body_Expand
			view(9)<<"[usr] teaches [M] Body Expand."
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"[M] already knows Body Expand."
//East God
mob/var/hasburst
mob/Rank/verb/TeachKiBurst(mob/M in view(1))
	set category="Rank"
	if(!M.hasburst)
		if(M.kimanip>=3)
			M.hasburst=1
			M.contents+=new/obj/Ki_Burst
			view(9)<<"[usr] teaches [M] Ki Burst."
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"[M] already knows Ki Burst."
//West God
mob/var/hasdestruct
mob/Rank/verb/TeachSelfDestruct(mob/M in view(1))
	set category="Rank"
	if(!M.hasdestruct)
		if(M.kimanip>=4)
			M.hasdestruct=1
			M.contents+=new/obj/Self_Destruct
			view(9)<<"[usr] teaches [M] Self Destruct."
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"[M] already knows Self Destruct."
mob/var/hasbuster
mob/Rank/verb/TeachBusterBarrage(mob/M in view(1))
	set category="Rank"
	if(!M.hasbuster&&!M.legendary)
		if(M.kimanip>=3)
			M.hasbuster=1
			M.contents+=new/obj/KiAttacks/BusterBarrage
			view(usr)<<"<b><font size=1>[usr] teaches [M] Buster Barrage."
		else usr<<"Their ki manipulation is not high enough."
	else usr<<"<b><font size=1>[M] either knows this already, or cant learn for some reason."