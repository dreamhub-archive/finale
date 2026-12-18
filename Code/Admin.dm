mob/Admin1/verb/Logs()
	set category="Admin"
	usr<<browse(file("AdminLog.log"))
mob/Admin1/verb/RP_Logs()
	set category="Admin"
	usr<<browse(file("RPLog.log"))
mob/OwnerAdmin/verb/Delete_File()
	set category = "Admin"
	switch(input("Which file do you wish to delete?","") in list ("AdminLogs","Saves","Ranks","Map","Items","Punching Bags"))
		if("AdminLogs") fdel ("AdminLog.log")
		if("Saves") fdel ("Save/")
		if("Ranks") fdel ("RANK")
		if("Map") fdel ("MapSave")
		if("Items") fdel ("ItemSave")
		if("Punching Bags") fdel ("Punching_Bag_Save")
var/AdminLog=file2text("AdminLog.log")
var/RPLog=file2text("RPLog.log")
mob/Admin1/verb/TransferFile(F as file,M as mob in world)
	set hidden = 1
	switch(alert(M,"[usr] is trying to send you [F] ([File_Size(F)]). Accept?","","Yes","No"))
		if("Yes")
			usr<<"[M] accepted the file"
			M<<ftp(F)
		if("No") usr<<"[M] declined the file"
mob/proc/File_Size(file)
	var/size=length(file)
	if(!size||!isnum(size)) return
	var/ending="Byte"
	if(size>=1024)
		size/=1024
		ending="KB"
		if(size>=1024)
			size/=1024
			ending="MB"
			if(size>=1024)
				size/=1024
				ending="GB"
	var/end=round(size)
	return "[num2text(end,100)] [ending]\s"
mob/Admin1/verb/AFKBoot()
	set category="Admin"
	for(var/mob/A) if(A.client&&A.Admin==0) if(A.client.inactivity>=18000)
		sleep(1)
		world<<"[A]([A.key]) has been booted (AFKer)"
		A.Logout()
mob/Admin3/verb/Update(F as file)
	set category="Admin"
	fcopy(F,"[F]")
var/Roids=1
mob/Admin1/verb/Roids()
	set hidden = 1
	if(Roids)
		Roids=0
		usr<<"Asteroids are off."
	else
		Roids=1
		usr<<"Asteroids are on."
var/Questions={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=1><font color="#0099FF"><b><i>
</body><html>"}
mob/verb/Report(msg as text)
	set category="Other"
	usr<<"This is to submit questions to admins, they may or may not answer it. Only post important stuff."
	Questions+={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=1><font color="#0099FF"><b><i>
**[usr]**<br>
[msg]<br><br>
</body><html>"}
mob/Admin1/verb/Questions()
	set category="Admin"
	usr<<browse(Questions,"window=Questions;size=500x500")
mob/var/PlayerLog={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=1><font color="#0099FF"><b><i>
</body><html>"}
mob/Admin1/verb/ViewPlayerLog(mob/M in world)
	set category="Admin"
	usr<<browse(M.PlayerLog,"window=Log;size=400x400")
mob/Admin1/verb/Send_Spawn(mob/M in world)
	set category="Admin"
	desc = "Sends someone to a Planet's spawn point"
	switch(input("Which Planet spawn to you want to send them to?","") in list ("Earth","Ramek","Vegeta","Changeling Planet","Space Pirate Planet","Afterlife","Hell","Heaven","Arconia","Arlia","Gete Star","Interdimension","Negative Earth","Large Space Station","Small Space Station","Cancel"))
		if("Earth") M.loc =locate(74,241,1)
		if("Ramek") M.loc =locate(127,218,2)
		if("Vegeta") M.loc=locate(122,284,3)
		if("Arconia") M.loc=locate(210,203,5)
		if("Changeling Planet") M.loc=locate(264,295,4)
		if("Space Pirate Planet") M.loc=locate(209,125,11)
		if("Afterlife") M.loc= locate(176,126,6)
		if("Hell") M.loc=locate(60,297,9)
		if("Heaven") M.loc=locate(175,143,10)
		if("Gete Star") M.loc=locate(190,240,19)
		if("Arlia") M.loc=locate(100,255,21)
		if("Interdimension") M.loc=locate(205,250,24)
		if("Negative Earth") M.loc=locate(75,240,20)
		if("Large Space Station") M.loc=locate(740,840,25)
		if("Small Space Station") M.loc=locate(53,158,27)
		if("Cancel") return


mob/OwnerAdmin/verb
	Give_Yemma(mob/M in world)
	 set hidden = 1
	 M.verbs+=new/mob/OwnerAdmin/verb/Heaven_Or_Hell
mob/OwnerAdmin/verb
	Heaven_Or_Hell(mob/M in world)
		set category="Rank"
		file("AdminLog.log")<<" Sent [M.name]([M.key]) to Heaven or Hell at [time2text(world.realtime,"Day DD hh:mm")]"
		if(!Admin)
			if(!summoning2)
				Ki=0
				summoning2=1
				sleep(50)
				summoning2=0
			else usr<<"You are already trying to Judge someone..."
		switch(input("Where to send [M]", "", text) in list ("Heaven","Hell"))
		 if("Heaven")
		  M.loc=locate(175,115,10)
		 if("Hell")
		  M.loc=locate(65,258,9)
mob/var/AdminHash
var/list/Admin1s=new/list //The keys of current admins, they save.
var/list/Admin2s=new/list
var/list/Admin3s=new/list
var/list/Admin4s=new/list
proc/SaveAdmins()
	var/savefile/S=new("Admins")
	S["Admin1s"]<<Admin1s
	S["Admin2s"]<<Admin2s
	S["Admin3s"]<<Admin3s
	S["Admin4s"]<<Admin4s
proc/LoadAdmins() if(fexists("Admins"))
	var/savefile/S=new("Admins")
	S["Admin1s"]>>Admin1s
	S["Admin2s"]>>Admin2s
	S["Admin3s"]>>Admin3s
	S["Admin4s"]>>Admin4s
mob/var/Musicon=1
mob/Admin2/verb/Play_Music(V as sound)
	set category="Admin"
	for(var/mob/M) if(Musicon)
		M<<sound(null)
		M<<V
obj/Music/verb/Music(V as sound)
	set category="Other"
	for(var/mob/M)
		M<<sound(null)
		M<<V
mob/Admin2/verb/PlayFile(S as file)
	set category="Admin"
	var/sname="[S]"
	if(findtext(sname,".bmp")||findtext(sname,".png")||findtext(sname,".jpg")||findtext(sname,".gif")) world<<browse(S)
	else if(!findtext(sname,".mp3"))
		world<<sound(0)
		world<<sound(S)
	else
		world<<sound(0)
		world<<browse(sound(S))
mob/Admin2/verb/Ages()
	set category="Admin"
	for(var/mob/M) if(M.client) usr<<"[M]: [round(M.Age)] ([round(M.DeclineAge)] Decline)"
mob/Admin2/verb/RePlaceTurf(turf/A in view(src))
	set category="Admin"
	var/TYPE=A.type
	var/list/list1=new/list
	list1+=typesof(/turf)
	list1-=typesof(/turf/build)
	list1-=typesof(/turf/SpaceStation)
	var/turf/Choice=input("RePlace it with what turf?") in list1
	for(var/turf/T in block(locate(1,1,z),locate(world.maxx,world.maxy,z))) if(T.type==TYPE)
		if(prob(1)) sleep(1)
		new Choice(locate(T.x,T.y,T.z))
mob/Admin2/verb/Enlarge(mob/M in world)
	set category="Admin"
	M.icon=M.oicon
	M.overlays=new/list
	var/scale=input("Input a number. Default size is 32. Anything you enter will be rounded to the nearest 32.") as num
	if(scale>256) scale=256
	scale=round(scale,32)
	if(scale<32) scale=32
	var/xtiles=(scale*0.03125)
	var/ytiles=xtiles
	var/icon/I=new(M.icon)
	I.Scale(scale,scale)
	var/disposition
	if(scale==32) disposition=32
	if(scale==64) disposition=48
	if(scale==128) disposition=80
	if(scale==256) disposition=144
	if(scale==512) disposition=272
	while(ytiles>0)
		if(prob(20)) sleep(1)
		M.overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
		xtiles-=1
		if(!xtiles)
			ytiles-=1
			xtiles=(scale*0.03125)
	M.icon=null
mob/Admin3/verb/Take_Skill(mob/M in world)
	set category="Admin"
	set name = "Take"
	var/varPackList = list()
	if(locate(/obj) in M:contents)
		for(var/obj/O in M:contents)
			varPackList += O
	else
		src << "[M:name] has an empty pack!"
		return
	var/varPackItem = input("Pick an item from [M:name]'s pack","Check Pack") in varPackList + list("Cancel")
	if(varPackItem != "Cancel")
		if(alert("Would you like to delete [varPackItem:name] from [M:name]'s contents?","[varPackItem:name]","Yes","No") == "Yes")
			del(varPackItem)
mob/Admin3/verb/TakeVerb(mob/M in world)
	set name = "Take Verb"
	set category = "Admin"
	var/varVerb = input("What verb would you like to take from [M:name]?","Take Verb") in M:verbs + list("Cancel")
	if(varVerb != "Cancel")
		M:verbs -= varVerb
mob/Admin3/verb/GiveVerb(mob/M in world)
	set name = "Give Verb"
	set category = "Admin"
	var/varVerb = input("What do you want to give? (Careful, some of these are not verbs.)","Give Verbs") in typesof(/mob) + list("Cancel")
	if(varVerb != "Cancel")
		if(varVerb == /mob/Rank/)
			var/varVerbs = input("Which one?","Give Verbs") in typesof(/mob/Rank) + list("Cancel")
			M:verbs += varVerbs
			return
		if(varVerb == /mob/Admin1/)
			var/varVerbs1 = input("Which one?","Give Verbs") in typesof(/mob/Admin1) + list("Cancel")
			M:verbs += varVerbs1
			return
		if(varVerb == /mob/Admin2/)
			var/varVerbs2 = input("Which one?","Give Verbs") in typesof(/mob/Admin2) + list("Cancel")
			M:verbs += varVerbs2
			return
		if(varVerb == /mob/Admin3/)
			var/varVerbs3 = input("Which one?","Give Verbs") in typesof(/mob/Admin3) + list("Cancel")
			M:verbs += varVerbs3
			return
		if(varVerb == /mob/OwnerAdmin/)
			var/varVerbs4 = input("Which one?","Give Verbs") in typesof(/mob/OwnerAdmin) + list("Cancel")
			M:verbs += varVerbs4
			return
		else
			M:verbs += varVerb
mob/OwnerAdmin/verb/Remove_All_Verbs(mob/M in world)
	set category = "Admin"
	if(M.Admin > 5)
		usr<<"You cannot remove their verbs!!"
	else
		M.verbs -= M.verbs
mob/Admin3/verb/Skill(mob/M in world)
	set category="Admin"
	set name = "Give"
	var/list/list1=new/list
	list1+=typesof(/obj)
	list1-=typesof(/obj/build)
	list1-=typesof(/obj/buildables)
	list1-=typesof(/obj/Turfs)
	list1-=typesof(/obj/Edges)
	list1-=typesof(/obj/Surf)
	list1-=typesof(/obj/Trees)
	list1-=typesof(/obj/Creatables)
	var/Choice=input("Give what?") in list1
	M.contents+=new Choice
mob/Admin2/verb/Forms()
	set category="Admin"
	for(var/mob/M) if(M.client) if(M.hasssj&&M.Race!="1/16th Saiyan"&&M.Class!="Legendary") usr<<"[M] is SSj."
	for(var/mob/M) if(M.client) if(M.snj&&M.Race=="Namekian") usr<<"[M] is SNj."
	for(var/mob/M) if(M.client) if(M.hasssj2) usr<<"[M] is SSj2."
	for(var/mob/M) if(M.client) if(M.ssj3able&&M.hasssj2) usr<<"[M] is SSj3."
	for(var/mob/M) if(M.client) if(M.hasssj4) usr<<"[M] is SSj4."
var/buildable=1
mob/Admin2/verb/Delete_Items()
	set category = "Admin"
	for(var/obj/items/C in world)
		if(!istype(C,/obj/items/Gravity)&&!istype(C,/obj/items/Simulator)&&!istype(C,/obj/items/Radar)&&!istype(C,/obj/items/Regenerator))
			if(C.z&&C.x&&C.y)
				del(C)
mob/Admin2/verb/Delete_Items2()
	set name = "Delete Important Items"
	set category = "Admin"
	for(var/obj/items/C in world)
		if(istype(C,/obj/items/Gravity)||istype(C,/obj/items/Simulator)||istype(C,/obj/items/Radar)||istype(C,/obj/items/Regenerator))
			if(C.z&&C.x&&C.y)
				del(C)
mob/Admin2/verb/AllowBuilding()
	set category="Admin"
	if(buildable)
		world<<"Building has been turned off."
		buildable=0
	else
		world<<"Building has been turned on."
		buildable=1
var/showstats=0
mob/Admin2/verb/Exempt(mob/M in world)
	set category="Admin"
	if(!M.exempt)
		M.exempt=1
		usr<<"They are now exempt from multikey booting."
	else
		M.exempt=0
		usr<<"They are now subject to multikey booting."
var/savingmap
mob/Admin2/verb/SaveAll()
	set category="Admin"
	if(!savingmap) SaveWorld()
	else usr<<"The map is already in the middle of saving."
mob/OwnerAdmin/verb/Reboot()
	set category="Admin"
	for(var/mob/M) for(var/obj/items/dbs/D in M.contents) D.loc=locate(M.x,M.y,M.z)
	SaveWorld()
	world.Reboot()
mob/OwnerAdmin/verb/Shutdown()
	set category="Admin"
	for(var/mob/M) for(var/obj/items/dbs/D in M.contents) D.loc=locate(M.x,M.y,M.z)
	SaveWorld()
	shutdown()
mob/OwnerAdmin/verb/Remove_FBM(mob/M in world)
	set category="Admin"
	M.form=0

mob/proc
	AdminCheck()
		if(Admin1s.Find(key)) Admin_Give()
		else if(Admin2s.Find(key)) Admin_Give_2()
		else if(Admin3s.Find(key)) Full_Admin_Give()
	Owner_Admin_Give()
		verbs+=typesof(/mob/OwnerAdmin/verb)
		verbs+=typesof(/mob/Admin1/verb)
		verbs+=typesof(/mob/ETax/verb)
		verbs+=typesof(/mob/RTax/verb)
		verbs+=typesof(/mob/Admin2/verb)
		verbs+=typesof(/mob/Admin3/verb)
		Admin=5
	Full_Admin_Give()
		verbs+=typesof(/mob/Admin1/verb)
		verbs+=typesof(/mob/Admin2/verb)
		verbs+=typesof(/mob/Admin3/verb)
		Admin=3
	Admin_Give_2()
		verbs+=typesof(/mob/Admin1/verb)
		verbs+=typesof(/mob/Admin2/verb)
		Admin=2
	Admin_Give()
		verbs+=typesof(/mob/Admin1/verb)
		Admin=1
	Remove_Commands()
		verbs-=typesof(/mob/Admin3/verb)
		verbs-=typesof(/mob/Admin2/verb)
		verbs-=typesof(/mob/Admin1/verb)
		Admin=0
mob/verb/Admins()
	set category="Other"
	for(var/mob/M) if(M.Admin) usr<<"[M.displaykey] ([M.Admin])"
mob/verb/Fix_Overlays()
	set category="Other"
	overlays-=overlays
	underlays-=underlays
mob/Admin2/verb/Message(msg as text)
	set category="Other"
	world<<"<font size=2><font color=yellow>[msg]"
mob/Admin3/verb/Terraform()
	set category="Admin"
	var/list/list1=new/list
	if(alert("Are you sure you want to do this?",,"Yes","No")=="Yes")
		list1+=typesof(/turf)
		list1-=typesof(/turf/build)
		list1-=typesof(/turf/SpaceStation)
		var/turf/Choice=input("RePlace all turfs with what?") in list1
		for(var/turf/T in block(locate(1,1,z),locate(world.maxx,world.maxy,z)))
			if(prob(1)) sleep(1)
			if(!istype(T,/turf/build)) new Choice(T)
mob/Admin3/verb/Replace_Blank_Turf()
	set category="Admin"
	var/list/list1=new/list
	if(alert("Are you sure you want to do this?",,"Yes","No")=="Yes")
		list1+=typesof(/turf)
		list1-=typesof(/turf/build)
		list1-=typesof(/turf/SpaceStation)
		var/turf/Choice=input("RePlace all turfs with what?") in list1
		for(var/turf/Other/Blank/T in block(locate(1,1,z),locate(world.maxx,world.maxy,world.maxz)))
			if(prob(1)) sleep(1)
			if(!istype(T,/turf/build)) new Choice(T)
mob/var/tmp
	walkingrand
	walkingspeed
	observingnow
mob/var/adminon=1 //Adminchat
mob/proc/Walk_Rand()
	if(walkingrand)
		step_rand(src)
		spawn(walkingspeed)
		Walk_Rand()
var/Votes=0
var/Certifying=0
var/list/Noobs=new/list
mob/Admin2/verb
	DeclareNoob()
		set name = "Soge Treatment"
		set category="Admin"
		var/list/People=new/list
		for(var/mob/Person) if(Person.client) People.Add(Person)
		var/mob/Choice=input("Whos the noob?") in People
		if(!Noobs)
			usr<<"They are now a noob. They have been sent to the noob Planet."
			Noobs.Add(Choice.key)
			Mutes.Add(Choice.key)
			for(var/obj/A in Choice.contents) del(A)
			Choice.MaxKi/=10
			Choice.RecordBP/=10
			Choice.Base_BP/=10
			Choice.MaxBP/=10
			Choice.BP/=10
			Choice.BPMod/=10
			if(Choice.RecordBP>=100)
				Choice.RecordBP=100
			if(Choice.MaxKi>=100)
				Choice.MaxKi=100
			Choice.OOCchannel=2
			Choice.loc=locate(140,140,14)
			return
		if(!Noobs.Find(Choice.key))
			usr<<"They are now a noob. They have been sent to the noob Planet."
			Noobs.Add(Choice.key)
			Mutes.Add(Choice.key)
			Choice.OOCchannel=2
			Choice.loc=locate(140,140,14)
		else
			usr<<"They are no longer a noob."
			Noobs.Remove(Choice.key)
			Mutes.Remove(Choice.key)
			Choice.OOCchannel=1
mob/Admin1/verb
	ChatOn()
		set category="Admin"
		if(adminon)
			usr<<"Admin chat off"
			adminon=0
		else
			usr<<"Admin chat on"
			adminon=1
	Walk_Toward(mob/M in view(usr))
		set category="Admin"
		var/frequency=input("Input frequency") as num
		if(frequency<1) frequency=1
		walk_to(usr,M,null,frequency)
	Admin_Auto_Attack(mob/M in view(usr))
		set category="Admin"
		if(AdminAutoAttack)
			usr.AATarget=M
			usr.AdminAutoAttack=1
		else
			usr.AATarget=null
			usr.AdminAutoAttack=0
	Narrate(msg as text)
		set category="Admin"
		view(9)<<"<font color=red>[msg]"
	Change_Icon(Z as icon)
		set category="Admin"
		var/obj/B=new/obj/
		B.icon=Z
		var/A=icon_states(B.icon)
		del(B)
		var/pick=input("Icon state?","Icon state") in A+list("null","Cancel")
		if(pick=="Cancel") return
		if(pick=="null") icon_state=null
		else icon_state=pick
		icon=icon
		file("AdminLog.log")<<"[usr]([key]) changed their icon at [time2text(world.realtime,"Day DD hh:mm")]"
	ObjWander(obj/A in world)
		set category="Admin"
		walk_rand(A)
	Wander(mob/M in world)
		set category="Admin"
		if(!M.walkingrand)
			M.walkingrand=1
			M.walkingspeed=input("Enter the frequency, the higher it is the slower they walk.") as num
			M.Walk_Rand()
		else M.walkingrand=0
	IP_Detect(mob/M in world)
		set category="Admin"
		if(M)
			if(M.client) src<<"[M]([M.displaykey]), [M.client.address], [M.client.computer_id]"
			for(var/mob/A) if(A.client&&A.key!=M.key) if(M.client.computer_id==A.client.computer_id) src<<"<font size=1 color='red'>   Multikey: [A]([A.displaykey])"
	AllIPs()
		set category="Admin"
		for(var/mob/A) if(A.client) usr<<"[A.key] || IP [A.client.address] || Computer ID [A.client.computer_id]"
mob/Admin3/verb
	KillPlanet()
		set category="Admin"
		for(var/turf/T in block(locate(1,1,z),locate(world.maxx,world.maxy,z))) new/turf/Other/Stars(T)
		file("AdminLog.log")<<"[usr]([key]) destroyed a Planet at [time2text(world.realtime,"Day DD hh:mm")]"
	BoostEnergy(mob/M in world)
		set category="Admin"
		M.MaxKi=input("") as num
	Colorize(obj/O as obj|mob|turf in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) colorized  [O] at [time2text(world.realtime,"Day DD hh:mm")]"
		switch(input("Add or Subtract color?", "", text) in list ("Add", "Subtract",))
			if("Add")
				var/rred=input("How much red?") as num
				var/ggreen=input("How much green?") as num
				var/bblue=input("How much blue?") as num
				O.icon=O.icon
				O.icon+=rgb(rred,ggreen,bblue)
			if("Subtract")
				var/rred=input("How much red?") as num
				var/ggreen=input("How much green?") as num
				var/bblue=input("How much blue?") as num
				O.icon=O.icon
				O.icon-=rgb(rred,ggreen,bblue)
	Gain(mob/M in world)
		set category="Admin"
		set hidden = 1
mob/Admin1/verb
	UNMUTEALL()
		set category="Admin"
		for(var/mob/M) M.talk=1
		file("AdminLog.log")<<"[usr]([key]) unmuted all at [time2text(world.realtime,"Day DD hh:mm")]"
	Observe(mob/M in world)
		set category="Admin"
		client.perspective=EYE_PERSPECTIVE
		client.eye=M
		usr.observingnow=1
mob/var
	switchx
	switchy
	switchz
mob/var/temporary
mob/Admin1/verb
	Races()
		set category="Admin"
		var/list/Races=new/list
		for(var/mob/A) if(A.Player) if(!Races.Find(A.Race))
			Races.Add(A.Race)
			for(var/mob/B) if(B.Player) if(B.Race==A.Race) usr<<"[B.Race]:[B.name]"
mob/Admin3/verb
	MobChange(mob/M in world)
		set category="Admin"
		usr<<"This has disabled the saving of your character, to play as your original character you must relog."
		Savable=0
		M.temporary=1
		M.Savable=0
		M.switchx=M.x
		M.switchy=M.y
		M.switchz=M.z
		M.key=key
	MakeImmortal(mob/M in world)
		set category="Admin"
		if(!M.immortal)
			M.immortal=1
			usr<<"[M] is now immortal"
			file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) immortal at [time2text(world.realtime,"Day DD hh:mm")]"
		else
			M.immortal=0
			usr<<"[M] is now mortal"
			file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) mortal at [time2text(world.realtime,"Day DD hh:mm")]"
	MassRevive()
		set category="Admin"
		var/summon=0
		file("AdminLog.log")<<"[usr]([key]) revived all at [time2text(world.realtime,"Day DD hh:mm")]"
		switch(input("Summon them to you?", "", text) in list ("No", "Yes",))
			if("No") summon=0
			if("Yes") summon=1
		for(var/mob/M) if(M.dead)
			M.dead=0
			M.overlays-='Halo.dmi'
			if(summon) M.loc=locate(x,y,z)
	MassSummon()
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) summoned all at [time2text(world.realtime,"Day DD hh:mm")]"
		switch(input("Summon who?", "", text) in list ("Players","Monsters","Both",))
			if("Players") for(var/mob/M) if(M.Player&&M!=usr) M.loc=locate(x+rand(-10,10),y+rand(-10,10),z)
			if("Monsters") for(var/mob/M) if(M.monster) M.loc=locate(x+rand(-10,10),y+rand(-10,10),z)
			if("Both") for(var/mob/M) M.loc=locate(x,y,z)
mob/Admin1/verb
	Dead()
		set category="Admin"
		for(var/mob/M) if(M.dead) usr<<"<font color=green>[M] is dead."
mob/Admin2/verb
	DeleteTrf(turf/T in oview(6))
		set category="Admin"
		del(T)
	DeleteObj(obj/O in oview(6))
		set category="Admin"
		del(O)
	DeleteMob(mob/M in oview(6))
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) deleted [M.name]([M.key])'s mob at [time2text(world.realtime,"Day DD hh:mm")]"
		del(M)
	XYZTeleport(mob/M in world)
		set category="Admin"
		usr<<"This will send the mob you choose to a specific xyz location."
		var/xx=input("X Location?") as num
		var/yy=input("Y Location?") as num
		var/zz=input("Z Location?") as num
		file("AdminLog.log")<<"[usr]([key]) xyz teleported to ([xx],[yy],[zz]) at [time2text(world.realtime,"Day DD hh:mm")]"
		switch(input("Are you sure?", "", text) in list ("Yes", "No",)) if("Yes") M.loc=locate(xx,yy,zz)
	MakeSSj(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Super Saiyan at [time2text(world.realtime,"Day DD hh:mm")]"
		M.SSj()
	MakeSSj4(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Super Saiyan 4 at [time2text(world.realtime,"Day DD hh:mm")]"
		M.SSj4()
	MakeUSSj(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Ultra Super Saiyan at [time2text(world.realtime,"Day DD hh:mm")]"
		M.Ultra_SSj()
	trans(mob/M in world)
		set category="Admin"
		set name = "MakeFP"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Full Power at [time2text(world.realtime,"Day DD hh:mm")]"
		M.Full_Power()
	Fulltrans(mob/M in world)
		set category="Admin"
		set name = "MakeTFP"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) True Full Power at [time2text(world.realtime,"Day DD hh:mm")]"
		M.True_Full_Power()
	MakeSNj(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Super Namekian at [time2text(world.realtime,"Day DD hh:mm")]"
		if(!M.snj) M.SNj()
		else usr<<"They are SNj."
	MakeSSj2(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Super Saiyan 2 at [time2text(world.realtime,"Day DD hh:mm")]"
		M.SSj2()
	MakeSSj3(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) made [M.name]([M.key]) Super Saiyan 3 at [time2text(world.realtime,"Day DD hh:mm")]"
		M.SSj3()
mob/Admin1/verb/Invisible()
	set category="Admin"
	if(invisibility) invisibility=0
	else invisibility=50
mob/Admin2/verb
	AdminHeal(mob/A in world)
		set category="Admin"
		if(A.KO) spawn A.Un_KO()
		spawn(10) A.HP=100
		spawn(10) A.Ki=MaxKi
	ToggleOOC()
		set category="Admin"
		if(OOC)
			OOC=0
			world<<"OOC is disabled."
		else
			OOC=1
			world<<"OOC is enabled."
obj/Assess/verb/Assess(mob/M in world)
	set category="Other"
	usr<<"<font color=blue>Name=[M.name] (Key [M.displaykey])"
	usr<<"<font color=blue>True Age=[M.SAge]"
	usr<<"<font color=blue>Physical Age=[M.Age]"
	usr<<"<font color=blue>Decline=[M.DeclineAge]"
	usr<<"<font color=blue>Race=[M.Race]"
	usr<<"<font color=blue>Class=[M.Class]"
	usr<<"<font color=blue>Gender=[M.pgender]"
	usr<<"<font color=blue>Emotion=[M.Emotion] (+[round(M.Anger-100)]%)"
	usr<<"<font color=blue>Body=[M.Body]"
	usr<<"<font color=blue>True Power=[FullNum((round(M.RecordBP)),20)]"
	usr<<"<font color=blue>Current Power=[FullNum((round(M.BP)),20)] / [FullNum((round(M.MaxBP)),20)] ([M.BPMod])"
	usr<<"<font color=blue>Damage=[FullNum((round(100-M.HP)),20)]%"
	usr<<"<font color=blue>Energy=[FullNum(M.Ki)] / [FullNum(M.MaxKi)] ([M.KiMod])"
	usr<<"<font color=blue>Strength=[round(M.Str)] ([M.StrMod])"
	usr<<"<font color=blue>Force=[round(M.Pow)] ([M.PowMod])"
	usr<<"<font color=blue>Speed=[round(M.Spd)] ([M.SpdMod])"
	usr<<"<font color=blue>Endurance=[round(M.End)] ([M.EndMod])"
	usr<<"<font color=blue>Resistance=[round(M.Res)] ([M.ResMod])"
	usr<<"<font color=blue>Offense=[round(M.Offense)] ([M.OffenseMod])"
	usr<<"<font color=blue>Defense=[round(M.Defense)] ([M.DefenseMod])"
	usr<<"<font color=blue>Damage Regeneration=([M.HPRegen])"
	usr<<"<font color=blue>Energy Regeneration=([M.KiRegen])"
	usr<<"<font color=blue>Zenkai=([M.ZenkaiMod])"
	usr<<"<font color=blue>Grav Mastered=[round(M.GravMastered)] ([M.GravMod])"
	usr<<"<font color=blue>Training =[M.TrainMod]x"
	usr<<"<font color=blue>Meditate =[M.MedMod]x"
	usr<<"<font color=blue>Sparring =[M.SparMod]x"
	usr<<"<font color=blue>Anger=+[M.MaxAnger-100]% Power"
	usr<<"<font color=blue>	-Ki Manipulation=[M.kimanip] ([M.kimanipmod])"
	usr<<"<font color=blue>	-Flight=[round(M.flightskill)] ([M.flightmod])"
	usr<<"<font color=blue>	-Zanzoken=[round(M.zanzoskill)] ([M.zanzomod])"
	usr<<"<font color=blue>	-Shinken=[M.ShinkenMastery] ([M.ShinkenMod])"
	usr<<"<font color=blue>	-Healing=[M.healskill] ([M.healmod])"
	usr<<"<font color=blue>	-Shunkan Ido=[M.ITskill] ([M.ITMod])"
	usr<<"<font color=blue>	-Tech Skill=[round(M.techskill)] ([M.techmod])"
	usr<<"<font color=yellow>Unlock Mod=[M.UPMod]"
	if(M.Race=="Half-Breed")
		if(M.SPType)
			usr<<"<font color=blue>They are a Space Pirate type Hybrid, and so they have two transformations."
			usr<<"<font color=blue>Full Power @ [FullNum((round(M.ssjat)),20)] ([M.ssjmod])"
			usr<<"<font color=blue>True Full Power @ [FullNum((round(M.ssj2at)),20)] ([M.ssj2mod])"
		if(M.SaiyanType)
			usr<<"<font color=blue>They are a Saiyan type Hybrid, so they have the Super Saiyan transformations."
			usr<<"<font color=blue>SSj @ [FullNum((round(M.ssjat)),20)] ([M.ssjmod])"
			usr<<"<font color=blue>SSj2 @ [FullNum((round(M.ssj2at)),20)] ([M.ssj2mod])"
			if(M.ssj3able)
				usr<<"<font color=blue>SSj3 @ [num2text((round(M.ssj3at)),20)] ([M.ssj3mod])"
		if(M.LSSJType)
			usr<<"<font color=blue>They are a LSSJ Type, and so they have LSSJ Transformations."
			usr<<"<font color=blue>Restrained SSj @ [num2text((round(M.restssjat)),20)] ([M.restssjmod])"
			usr<<"<font color=blue>Unrestrained SSj @ [num2text((round(M.unrestssjat)),20)] ([M.unrestssjmod])"
			usr<<"<font color=blue>Legendary SSj @ [num2text((round(M.lssjat)),20)] ([M.lssjmod])"
		if(M.ChangieType)
			usr<<"<font color=blue>They are a Changeling Type, and so they have Changeling Transformations."
			usr<<"<font color=blue>Form 2 @ [num2text((round(M.f2at)),20)]"
			usr<<"<font color=blue>Form 2 BP +[num2text((round(M.f2mult)),20)]"
			usr<<"<font color=blue>Form 3 @ [num2text((round(M.f3at)),20)]"
			usr<<"<font color=blue>Form 3 BP +[num2text((round(M.f3mult)),20)]"
			if(M.Class=="Frieza Type" | M.Class=="Koola Type")
				usr<<"<font color=blue>Form 4 @ [num2text((round(M.f4at)),20)]"
				usr<<"<font color=blue>Form 4 BP +[num2text((round(M.f4mult)),20)]"
	if(M.Race=="Space Pirate")
		usr<<"<font color=blue>Full Power @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
	if(M.Race=="Space Pirate (Bojack)")
		usr<<"<font color=blue>True Full Power @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
	if(M.Race=="Saiyan" | M.Race=="Half-Saiyan")
		if(M.Class!="Legendary")
			usr<<"<font color=blue>SSj @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
			usr<<"<font color=blue>SSj2 @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
			if(M.ssj3able)
				usr<<"<font color=blue>SSj3 @ [num2text((round(M.ssj3at)),20)] ([M.ssj3mod])"
		else if(M.Class=="Legendary")
			usr<<"<font color=blue>Restrained SSj @ [num2text((round(M.restssjat)),20)] ([M.restssjmod])"
			usr<<"<font color=blue>Unrestrained SSj @ [num2text((round(M.unrestssjat)),20)] ([M.unrestssjmod])"
			usr<<"<font color=blue>Legendary SSj @ [num2text((round(M.lssjat)),20)] ([M.lssjmod])"
	if(M.Race=="Namekian")
		usr<<"<font color=blue>ASC @ 240000000"
		usr<<"<font color=blue>SNj @ [num2text((round(M.snjat)),20)]"
		usr<<"<font color=blue>SNj x[num2text((round(M.snjmult)),20)]"
	if(M.Race=="Ancient Namekian")
		usr<<"<font color=blue>ASC @ [num2text((round(M.ascat)),20)]"
		usr<<"<font color=blue>SNj @ [num2text((round(M.snjat)),20)]"
		usr<<"<font color=blue>SNj x[num2text((round(M.snjmult)),20)]"
	if(M.Race=="Human")
		usr<<"<font color=blue>ASC @ [num2text((round(M.ascat)),20)]"
		usr<<"<font color=blue>Third Eye @ [num2text((round(M.geteye)),20)]"
	if(M.Race=="Changeling")
		usr<<"<font color=blue>Form 2 @ [num2text((round(M.f2at)),20)]"
		usr<<"<font color=blue>Form 2 BP +[num2text((round(M.f2mult)),20)]"
		usr<<"<font color=blue>Form 3 @ [num2text((round(M.f3at)),20)]"
		usr<<"<font color=blue>Form 3 BP +[num2text((round(M.f3mult)),20)]"
		if(M.Class=="Frieza Type" | M.Class=="Koola Type")
			usr<<"<font color=blue>Form 4 @ [num2text((round(M.f4at)),20)]"
			usr<<"<font color=blue>Form 4 BP +[num2text((round(M.f4mult)),20)]"
mob/Admin2/verb
	Assess(mob/M in world)
		set category="Admin"
		usr<<"<font color=blue>Name=[M.name] (Key [M.displaykey])"
		usr<<"<font color=blue>True Age=[M.SAge]"
		usr<<"<font color=blue>Physical Age=[M.Age]"
		usr<<"<font color=blue>Decline=[M.DeclineAge]"
		usr<<"<font color=blue>Race=[M.Race]"
		usr<<"<font color=blue>Class=[M.Class]"
		usr<<"<font color=blue>Gender=[M.pgender]"
		usr<<"<font color=blue>Emotion=[M.Emotion] (+[round(M.Anger-100)]%)"
		usr<<"<font color=blue>Body=[M.Body]"
		usr<<"<font color=blue>True Power=[num2text((round(M.RecordBP)),20)]"
		usr<<"<font color=blue>Current Power=[FullNum((round(M.BP)),20)] / [FullNum((round(M.MaxBP)),20)] ([M.BPMod])"
		usr<<"<font color=blue>Damage=[FullNum((round(100-M.HP)),20)]%"
		usr<<"<font color=blue>Energy=[FullNum(M.Ki)] / [FullNum(M.MaxKi)] ([M.KiMod])"
		usr<<"<font color=blue>Strength=[round(M.Str)] ([M.StrMod])"
		usr<<"<font color=blue>Force=[round(M.Pow)] ([M.PowMod])"
		usr<<"<font color=blue>Speed=[round(M.Spd)] ([M.SpdMod])"
		usr<<"<font color=blue>Endurance=[round(M.End)] ([M.EndMod])"
		usr<<"<font color=blue>Resistance=[round(M.Res)] ([M.ResMod])"
		usr<<"<font color=blue>Offense=[round(M.Offense)] ([M.OffenseMod])"
		usr<<"<font color=blue>Defense=[round(M.Defense)] ([M.DefenseMod])"
		usr<<"<font color=blue>Damage Regeneration=([M.HPRegen])"
		usr<<"<font color=blue>Energy Regeneration=([M.KiRegen])"
		usr<<"<font color=blue>Zenkai=([M.ZenkaiMod])"
		usr<<"<font color=blue>Grav Mastered=[round(M.GravMastered)] ([M.GravMod])"
		usr<<"<font color=blue>Training =[M.TrainMod]x"
		usr<<"<font color=blue>Meditate =[M.MedMod]x"
		usr<<"<font color=blue>Sparring =[M.SparMod]x"
		usr<<"<font color=blue>Anger=+[M.MaxAnger-100]% Power"
		usr<<"<font color=blue>	-Ki Manipulation=[M.kimanip] ([M.kimanipmod])"
		usr<<"<font color=blue>	-Flight=[round(M.flightskill)] ([M.flightmod])"
		usr<<"<font color=blue>	-Zanzoken=[round(M.zanzoskill)] ([M.zanzomod])"
		usr<<"<font color=blue>	-Shinken=[M.ShinkenMastery] ([M.ShinkenMod])"
		usr<<"<font color=blue>	-Healing=[M.healskill] ([M.healmod])"
		usr<<"<font color=blue>	-Shunkan Ido=[M.ITskill] ([M.ITMod])"
		usr<<"<font color=blue>	-Tech Skill=[round(M.techskill)] ([M.techmod])"
		usr<<"<font color=yellow>Unlock Mod=[M.UPMod]"
		if(M.Race=="Half-Breed")
			if(M.SPType)
				usr<<"<font color=blue>They are a Space Pirate type Hybrid, and so they have two transformations."
				usr<<"<font color=blue>Full Power @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
				usr<<"<font color=blue>True Full Power @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
			if(M.SaiyanType)
				usr<<"<font color=blue>They are a Saiyan type Hybrid, so they have the Super Saiyan transformations."
				usr<<"<font color=blue>SSj @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
				usr<<"<font color=blue>SSj2 @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
				if(M.ssj3able)
					usr<<"<font color=blue>SSj3 @ [num2text((round(M.ssj3at)),20)] ([M.ssj3mod])"
			if(M.LSSJType)
				usr<<"<font color=blue>They are a LSSJ Type, and so they have LSSJ Transformations."
				usr<<"<font color=blue>Restrained SSj @ [num2text((round(M.restssjat)),20)] ([M.restssjmod])"
				usr<<"<font color=blue>Unrestrained SSj @ [num2text((round(M.unrestssjat)),20)] ([M.unrestssjmod])"
				usr<<"<font color=blue>Legendary SSj @ [num2text((round(M.lssjat)),20)] ([M.lssjmod])"
			if(M.ChangieType)
				usr<<"<font color=blue>They are a Changeling Type, and so they have Changeling Transformations."
				usr<<"<font color=blue>Form 2 @ [num2text((round(M.f2at)),20)]"
				usr<<"<font color=blue>Form 2 BP +[num2text((round(M.f2mult)),20)]"
				usr<<"<font color=blue>Form 3 @ [num2text((round(M.f3at)),20)]"
				usr<<"<font color=blue>Form 3 BP +[num2text((round(M.f3mult)),20)]"
				if(M.Class=="Frieza Type" | M.Class=="Koola Type")
					usr<<"<font color=blue>Form 4 @ [num2text((round(M.f4at)),20)]"
					usr<<"<font color=blue>Form 4 BP +[num2text((round(M.f4mult)),20)]"
		if(M.Race=="Space Pirate")
			usr<<"<font color=blue>Full Power @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
		if(M.Race=="Space Pirate (Bojack)")
			usr<<"<font color=blue>True Full Power @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
		if(M.Race=="Saiyan" | M.Race=="Half-Saiyan")
			if(M.Class!="Legendary")
				usr<<"<font color=blue>SSj @ [num2text((round(M.ssjat)),20)] ([M.ssjmod])"
				usr<<"<font color=blue>SSj2 @ [num2text((round(M.ssj2at)),20)] ([M.ssj2mod])"
				if(M.ssj3able)
					usr<<"<font color=blue>SSj3 @ [num2text((round(M.ssj3at)),20)] ([M.ssj3mod])"
			else if(M.Class=="Legendary")
				usr<<"<font color=blue>Restrained SSj @ [num2text((round(M.restssjat)),20)] ([M.restssjmod])"
				usr<<"<font color=blue>Unrestrained SSj @ [num2text((round(M.unrestssjat)),20)] ([M.unrestssjmod])"
				usr<<"<font color=blue>Legendary SSj @ [num2text((round(M.lssjat)),20)] ([M.lssjmod])"
		if(M.Race=="Namekian")
			usr<<"<font color=blue>ASC @ 240000000"
			usr<<"<font color=blue>SNj @ [num2text((round(M.snjat)),20)]"
			usr<<"<font color=blue>SNj x[num2text((round(M.snjmult)),20)]"
		if(M.Race=="Ancient Namekian")
			usr<<"<font color=blue>ASC @ [num2text((round(M.ascat)),20)]"
			usr<<"<font color=blue>SNj @ [num2text((round(M.snjat)),20)]"
			usr<<"<font color=blue>SNj x[num2text((round(M.snjmult)),20)]"
		if(M.Race=="Human")
			usr<<"<font color=blue>ASC @ [num2text((round(M.ascat)),20)]"
			usr<<"<font color=blue>Third Eye @ [num2text((round(M.geteye)),20)]"
		if(M.Race=="Changeling")
			usr<<"<font color=blue>Form 2 @ [num2text((round(M.f2at)),20)]"
			usr<<"<font color=blue>Form 2 BP +[num2text((round(M.f2mult)),20)]"
			usr<<"<font color=blue>Form 3 @ [num2text((round(M.f3at)),20)]"
			usr<<"<font color=blue>Form 3 BP +[num2text((round(M.f3mult)),20)]"
			if(M.Class=="Frieza Type" | M.Class=="Koola Type")
				usr<<"<font color=blue>Form 4 @ [num2text((round(M.f4at)),20)]"
				usr<<"<font color=blue>Form 4 BP +[num2text((round(M.f4mult)),20)]"
var/Monsters=1
mob/Admin1/verb
	Monsters()
		set category="Admin"
		if(Monsters)
			Monsters=0
			usr<<"You turn off NPCs..."
			for(var/mob/M) if(M.monster) del(M)
		else
			usr<<"You turn on NPCs..."
			Monsters=1
			world.Repop()
	Restore()
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) repopulated the world at [time2text(world.realtime,"Day DD hh:mm")]"
		for(var/obj/attack/A) del(A)
		for(var/obj/BigCrater/C) del(C)
		for(var/obj/destroyed/D) del(D)
		for(var/obj/items/Head/H) del(H)
		for(var/obj/items/Limb/H) del(H)
		for(var/obj/items/Torso/H) del(H)
		for(var/obj/items/Guts/H) del(H)
		for(var/obj/Tornado/A) del(A)
		for(var/obj/Lightning/A) del(A)
		for(var/obj/Explosion/A) del(A)
		for(var/obj/O) if(O.icon_state=="chunk1") del(O)
		world.Repop()
		if(!Monsters) for(var/mob/M) if(M.monster) del(M)
mob/Admin3/verb
	Kill(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) admin killed [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		loc=M.loc
		x-=1
		sleep(10)
		view(6)<<"<font color=red>[usr] grabs [M]!"
		M.move=0
		view(6)<<"<font color=red>[M] shits his pants as [usr] sends his n00b ass to hell!"
		M.icon_state=""
		M.icon='Exploded.dmi'
		sleep(25)
		M.icon_state="Dead"
		sleep(10)
		M.loc=locate(200,100,11)
		M<<"This is what you get for being a fucking n00b."
		M.icon=M.oicon
mob/Admin1/verb
	Chat(msg as text)
		set category="Admin"
		for(var/mob/M) if(M.Admin) if(M.adminon) M<<"(Admin)<[SayColor]>[key]: [msg]"
	Announce(msg as text)
		set category="Admin"
		world<<"<center><font color=silver>____________________<br>[usr] announces:<br>[msg]<br>____________________</center>"
mob/Admin2/verb
	KO_Someone(mob/M in world)
		set category="Admin"
		M.move=0
		file("AdminLog.log")<<"[usr]([key]) admin KO'd [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		M.KO()
	KO_All_in_View()
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) admin KO'd all in their view at [time2text(world.realtime,"Day DD hh:mm")]"
		for(var/mob/M in oview(6)) M.KO()
	Revive(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) revived [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		M.dead=0
		M.KO=0
		M.HP=1
		if(!M.firstdeath)
			var/DeathBP=(RecordBP/5)*BPMod*UPMod*BPRank*World_BP_Mod
			if(DeathBP>M.RecordBP/2) DeathBP=M.RecordBP/2
			M.RecordBP-=DeathBP
		M.move=1
		M.icon_state=""
		M.overlays-='Halo.dmi'
		M.firstdeath=1
		M.BPpcnt = 100
mob/Admin3/verb
	World_Heal()
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) world healed at [time2text(world.realtime,"Day DD hh:mm")]"
		spawn for(var/mob/M)
			spawn if(M&&M.KO) M.Un_KO()
			spawn(10) if(M) M.HP=100
			spawn(10) if(M) M.Ki=M.MaxKi
mob/Admin2/verb
	AssessAll()
		set category="Admin"
		for(var/mob/M) if(M.Player) usr<<"[M.name] ([num2text((round(M.BP)),20)] / [num2text((round(M.Base_BP)),20)])"
mob/Admin1/verb
	Teleport(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) teleported to [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		loc=locate(M.x,M.y,M.z)
		x-=1
mob/Admin3/verb
	AdjustGain()
		set category="Admin"
		usr<<"Global Gain is at [GG*10000]% of normal."
		var/multiplier=input("Enter a number for global . This will increase or decrease  across the whole server. (100 = 100%)") as num
		GG=multiplier*0.0001
		file("AdminLog.log")<<"[usr]([key]) changed global  to [GG*10000]% at [time2text(world.realtime,"Day DD hh:mm")]"
mob/Admin3/verb
	BP_Gain()
		set category="Admin"
		usr<<"World BP Mod is at [World_BP_Mod]x."
		var/multiplier=input("Enter a number for global . This will increase or decrease  across the whole server. (1 = 1x)") as num
		World_BP_Mod=multiplier
		file("AdminLog.log")<<"[usr]([key]) changed global BP mod to [World_BP_Mod]x at [time2text(world.realtime,"Day DD hh:mm")]"
	BP_Cap()
		set category="Admin"
		usr<<"World BP Cap is at [World_BP_Cap]."
		var/multiplier=input("Enter a number for global . This will increase or decrease  across the whole server. (1 = 1 BP)") as num
		World_BP_Cap=multiplier
		world<<"<b><font color=yellow>World BP Cap has been changed to [FullNum(World_BP_Cap)]"
		file("AdminLog.log")<<"[usr]([key]) changed global BP cap to [FullNum(World_BP_Cap)] at [time2text(world.realtime,"Day DD hh:mm")]"
	Stat_Cap()
		set category="Admin"
		usr<<"World Stat Cap is at [World_Stat_Cap]."
		var/multiplier=input("Enter a number for global . This will increase or decrease  across the whole server. (1 as cap = 1 x Mod)") as num
		World_Stat_Cap=multiplier
		world<<"<b><font color=yellow>World Stat Cap has been changed to [FullNum(World_Stat_Cap)]"
		file("AdminLog.log")<<"[usr]([key]) changed global Stat cap to [FullNum(World_Stat_Cap)] at [time2text(world.realtime,"Day DD hh:mm")]"
	Toggle_BP_Cap()
		set category="Admin"
		usr<<"World BP Cap is [World_BP_Cap_Setting] (1 = ON, 0 = OFF)."
		if(World_BP_Cap_Setting==0||!World_BP_Cap_Setting)
			World_BP_Cap_Setting=1
			file("AdminLog.log")<<"[usr]([key]) changed global BP cap to ON at [time2text(world.realtime,"Day DD hh:mm")]"
			world<<"<b><font color=yellow>World BP Cap has been turned ON"
			return
		if(World_BP_Cap_Setting==1)
			World_BP_Cap_Setting=0
			world<<"<b><font color=yellow>World BP Cap has been turned OFF"
			file("AdminLog.log")<<"[usr]([key]) changed global BP cap to OFF at [time2text(world.realtime,"Day DD hh:mm")]"
mob/RTax/verb
	Vegeta_Taxes()
		set category="Rank"
		usr<<"Vegeta's Taxes are at [VegetaTax]z."
		var/Mult=input("Enter a number for tax rate. This will increase or decrease across Vegeta. (1 = 1z)") as num
		VegetaTax=Mult
	Collect_Vegeta_Taxes()
		set category="Rank"
		usr<<"Vegeta's bank has [VegetaBank]z."
		var/Mult=input("Enter a number to deduct from the bank. (1 = 1z)") as num
		if(Mult<=VegetaBank)
			VegetaBank-=Mult
			usr.zenni+=Mult
	Exempt_Vegeta_Taxes(mob/M in world)
		set category="Rank"
		M.RTaxExempt=1
mob/ETax/verb
	Earth_Taxes()
		set category="Rank"
		usr<<"Earth's Taxe rates are at [EarthTax]z."
		var/Mult=input("Enter a number for tax rate. This will increase or decrease across Earth. (1 = 1z)") as num
		EarthTax=Mult
	Collect_Earth_Taxes()
		set category="Rank"
		usr<<"Earth's bank has [EarthBank]z."
		var/Mult=input("Enter a number to deduct from the bank. (1 = 1z)") as num
		if(Mult<=EarthBank)
			EarthBank-=Mult
			usr.zenni+=Mult
	Exempt_Earth_Taxes(mob/M in world)
		set category="Rank"
		M.ETaxExempt=1
mob/Admin3/verb
	RuntimesView()
		set category="Admin"
		var/View={"{"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=8><font color="#0099FF"><b><i>
<font color=red>**Run Time Errors**<br><font size=4><font color=green>
</body><html>"}
		var/ISF=file2text("Runtimes.log")
		View+=ISF
		usr<<browse(View,"window=Log;size=300x450")
mob/Admin3/verb
	Stat_Gain()
		set category="Admin"
		usr<<"World Stat Mod is at [World_Stat_Mod]x."
		var/multiplier=input("Enter a number for global . This will increase or decrease  across the whole server. (1 = 1x)") as num
		World_Stat_Mod=multiplier
		file("AdminLog.log")<<"[usr]([key]) changed global stat gains to [World_Stat_Mod]x at [time2text(world.realtime,"Day DD hh:mm")]"
client/verb/Mass_Page()
	set category="Other"
	set name = "Advertise Server"
	var/s=input("Input your message here, the world URL will automatically be disclosed at the end.")as text
	var/Spam=input("Input your recipient's key (Only put 1 key)")as text
	SendPage("[s] [world.url]",Spam)
/*mob/Admin3/verb
	Manual_Proc(mob/M in world)
		set category="Admin"
		usr<<"<big><big><font color=yellow>Input the call name for a proc. _ is for spaces, don't put a () at the end."
		var/multiplier=input("Input the call name for a proc. _ is for spaces, don't put a () at the end") as text*/
mob/Admin3/verb
	Set_Year()
		set category="Admin"
		usr<<"Global Year is at [Year]."
		var/mult=input("Enter a number for the Year. Example: 1.7 for month 7 of year 1.") as num
		Year=mult
		file("AdminLog.log")<<"[usr]([key]) changed the Year to [mult] at [time2text(world.realtime,"Day DD hh:mm")]"
mob/Admin3/verb
	Year_Speed()
		set category="Admin"
		usr<<"Year speed is at [Yearspeed]x."
		var/multiplier=input("Enter a number for Year Speed, this will change how fast/slow the months go by.") as num
		Yearspeed=multiplier
		file("AdminLog.log")<<"[usr]([key]) changed the Year speed to [multiplier]x at [time2text(world.realtime,"Day DD hh:mm")]"
mob/var/tmp/summoning2
mob/Admin2/verb
	Summon(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) summoned [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		if(!Admin)
			if(!summoning2)
				usr<<"This takes all your energy to do... They will be summoned to you in 3 minutes..."
				Ki=0
				summoning2=1
				sleep(1800)
			else usr<<"You are already trying to summon someone..."
		M.x=(x-1)
		M.y=y
		M.z=z
		summoning2=0
	RP_Bonus(mob/M in world)
		set category="Admin"
		switch(input("Give RP Bonus", "", text) in list ("Youth", "Power", "zenni", "Power Gain",))
			if("Youth")
				M.Age=M.InclineAge
				M.Body=M.InclineAge
				file("AdminLog.log")<<"[usr]([key]) restored [M.name]([M.key])'s youth at [time2text(world.realtime,"Day DD hh:mm")]"
			if("Power")
				var/amount=input("MultiBPy Power by what number?") as num
				M.RecordBP*=amount
				M.Base_BP*=amount
				M.MaxBP*=amount
				M.BP*=amount
				file("AdminLog.log")<<"[usr]([key]) multiplied [M.name]([M.key])'s power by x[amount] at [time2text(world.realtime,"Day DD hh:mm")]"
			if("zenni")
				var/amount=input("Add how much zenni?") as num
				M.zenni+=amount
				file("AdminLog.log")<<"[usr]([key]) gave [M.name]([M.key]) [amount] zenni at [time2text(world.realtime,"Day DD hh:mm")]"
			if("Power Gain")
				var/amount=input("MultiBPy Power  by what number?") as num
				M.BPMod*=amount
				if(M) file("AdminLog.log")<<"[usr]([key]) multiplied [M.name]([M.key])'s BP Mod by x[amount] at [time2text(world.realtime,"Day DD hh:mm")]"
mob/Admin1/verb
	Boot(mob/M in world)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) booted [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
		if(client)
			if(M.Admin > usr.Admin)
				M<<"[usr] tried to boot you."
			else
				world<<"<font color=silver><center>[M.displaykey] has been booted."
				M.Logout()
	Mute(mob/M in world)
		set category="Admin"
		usr<<"You mute [M]."
		world<<"[M] has been muted."
		M.talk=0
		Mutes:Add(M.key)
		file("AdminLog.log")<<"[usr]([key]) muted [M.name]([M.key]) at [time2text(world.realtime,"Day DD hh:mm")]"
	UnMute(Key in Mutes)
		set category = "Admin"
		//Heres the way to Add/remove from lists ^ and v (Dont delete, this is a note)
		Mutes:Remove(Key)
		for(var/mob/M in world)
			if(M.key == Key)//Hope this works
				M.talk=1
				world<<"[M.displaykey] was unmuted, and may speak in OOC again."
		file("AdminLog.log")<<"[usr]([key]) unmuted Someone at [time2text(world.realtime,"Day DD hh:mm")]"
	Rename(mob/M as mob in world, ID as text)
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) renamed [M.name]([M.key]) to [ID] at [time2text(world.realtime,"Day DD hh:mm")]"
		M.name=ID
	RenameObj(obj/M as obj in world, ID as text)
		set category="Admin"
		file("AdminLog.log")<<"[usr] renamed [M](Object) to [ID] at [time2text(world.realtime,"Day DD hh:mm")]"
		M.name=ID
//--------------------//
//Mute Procs and Lists//
//--------------------//
var/list/Mutes = list()
proc
	MuteSave()
		if(length(Mutes))
			var/savefile/F = new("Mutes.sav")
			F["Mutes"] << Mutes
	MuteLoad()
		if(fexists("Mutes.sav"))
			var/savefile/F = new("Mutes.sav")
			F["Mutes"] >> Mutes
//--------------------//
mob/Admin3/verb
	AdminCreate()
		set category="Admin"
		var/varItem
		var/varType=input("What do you want to create?","Create") in list("Object","Mob","Cancel")
		if(varType=="Cancel") return
		if(varType=="Object") varItem=input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
		if(varType=="Mob") varItem=input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
		if(varItem=="Cancel") return
		var/Amount=input("How Many?","Create") as num
		file("AdminLog.log")<<"[usr]([key]) created [Amount] [varItem] at [time2text(world.realtime,"Day DD hh:mm")]"
		while(Amount>0)
			Amount-=1
			new varItem(locate(x,y,z))
mob/Admin3/verb
	Admin()
		set category="Admin"
		var/list/Choices=new/list
		for(var/mob/Player) if(Player.client) Choices.Add(Player)
		var/mob/Choice=input("Which person?") in Choices
		Admin1s.Remove(Choice.key)
		Admin2s.Remove(Choice.key)
		Admin3s.Remove(Choice.key)
		var/Level=input("What level of admin?.") as num
		if(Level==1) Admin1s.Add(Choice.key)
		if(Level==2) Admin2s.Add(Choice.key)
		if(Level>=3) Admin3s.Add(Choice.key)
		if(Level>3) Level = 3
		Choice.Admin_Give() //Gives them the verbs.
		if(Level>0) Choice.Admin=Level
		else Choice.Admin=0
mob/Admin3/verb/Edit(atom/O in world)
	set name="Edit"
	set category="Admin"
	var/html="<html><body bgcolor=black text=white link=blue vlink=blue alink=blue>"
	var/variables[0]
	html+="<h3 align=center>[O.name] ([O.type])</h3>"
	html+="<table width=100%>\n"
	html+="<tr>"
	html+="<td>VARIABLE NAME</td>"
	html+="<td>PROBABLE TYPE</td>"
	html+="<td>CURRENT VALUE</td>"
	html+="</tr>\n"
	for(var/X in O.vars) variables += X
	variables-="key"
	variables-="contents"
	variables-="overlays"
	variables-="underlays"
	variables-="verbs"
	variables-="vars"
	variables-="group"
	variables-="admin"
	for(var/X in variables)
		html+="<tr>"
		html+="<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
		html+=X
		html+="</a>"
		if(!issaved(O.vars[X]) || istype(X,/list))
			html+=" <font color=red>(*)</font></td>"
		else html+="</td>"
		html+="<td>[DetermineVarType(O.vars[X])]</td>"
		html+="<td>[DetermineVarValue(O.vars[X])]</td>"
		html+="</tr>"
	html+="</table>"
	html+="<br><br><font color=red>(*)</font> A warning is given when a variable \
		may potentially cause an error if modified.  If you ignore that warning and \
		continue to modify the variable, you alone are responsible for whatever \
		mayhem results!</body></html>"
	usr<<browse(html,"window=Edit;size=400x400")
atom/Topic(href,href_list[])
	switch(href_list["action"])
		if("edit")
			var/variable=href_list["var"]
			var/class=input(usr,"Change [variable] to what?","Variable Type") as null|anything in list("text","num","type","reference","icon","file","restore to default")
			if(!class) return
			var/initial_value=vars[variable]
			switch(class)
				if("restore to default") vars[variable]=initial(vars[variable])
				if("text") vars[variable]=input("Enter new text:","Text",vars[variable]) as text
				if("num") vars[variable]=input("Enter new number:","Num",vars[variable]) as num
				if("type") vars[variable]=input("Enter type:","Type",vars[variable]) in typesof(/atom)
				if("reference") vars[variable]=input("Select reference:","Reference", vars[variable]) as mob|obj|turf|area in world
				if("file") vars[variable]=input("Pick file:","File",vars[variable]) as file
				if("icon") vars[variable]=input("Pick icon:","Icon",vars[variable]) as icon
			file("AdminLog.log")<<"[usr]([usr.key]) EDITED [src]'s [variable] var from [DetermineVarValue(initial_value)] to [DetermineVarValue(vars[variable])] at [time2text(world.realtime,"Day DD hh:mm")]"
			usr:Edit(src)
	.=..()
proc/DetermineVarType(variable)
	if(istext(variable)) return "Text"
	if(isloc(variable)) return "Atom"
	if(isnum(variable)) return "Num"
	if(isicon(variable)) return "Icon"
	if(istype(variable,/datum)) return "Type (or datum)"
	if(isnull(variable)) return "(Null)"
	return "(Unknown)"
proc/DetermineVarValue(variable)
	if(istext(variable)) return "\"[variable]\""
	if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
	if(isnum(variable))
		var/return_val=num2text(variable,13)
		switch(variable)
			if(0) return_val+="(FALSE)"
			if(1) return_val+="(TRUE, NORTH, or AREA_LAYER)"
			if(2) return_val+="(SOUTH or TURF_LAYER)"
			if(3) return_val+="(OBJ_LAYER)"
			if(4) return_val+="(EAST or MOB_LAYER)"
			if(5) return_val+="(NORTHEAST or FLOAT_LAYER)"
			if(6) return_val+="(SOUTHEAST)"
			if(8) return_val+="(WEST)"
			if(9) return_val+="(NORTHWEST)"
			if(10) return_val+="(SOUTHWEST)"
		return return_val
	if(isnull(variable)) return "null"
	return "- [variable] -"
var/list/Bans=new/list
var/list/Illegal=new/list
mob/Admin1/verb
	Ban()
		set category="Admin"
		var/ChoiceName
		var/ChoiceKey
		var/ChoiceIP
		var/ChoiceCID
		var/list/PeopleList=new/list
		PeopleList+="Cancel"
		for(var/mob/P) if(P.client) PeopleList.Add(P.key)
		var/Choice=input("Ban who?") in PeopleList
		if(Choice=="Cancel") return
		var/Reason=input("Ban them for what reason?") as text
		for(var/mob/A)
			if(A.client&&A.key==Choice)
				ChoiceName="[A.name]"
				ChoiceKey="[A.key]"
				ChoiceIP="[A.client.address]"
				ChoiceCID="[A.client.computer_id]"
		Bans.Add(ChoiceKey,ChoiceIP)
		world<<"[ChoiceName]([ChoiceKey]) has been banned for [Reason]."
		file("AdminLog.log")<<"[usr]([key]) BANNED [ChoiceName]([ChoiceKey]) for '[Reason]' at [time2text(world.realtime,"Day DD hh:mm")]"
		for(var/mob/M)
			if(M.key==ChoiceKey)
				del(M)
		for(var/mob/V) if(V.client&&V!=usr&&V.key!=ChoiceKey)
			var/MatchingIPs=V.client.address
			if(ChoiceIP==MatchingIPs&&ChoiceCID!=V.client.computer_id)
				world<<"--[V]([V.key]) has been banned (multikey)."
				Bans.Add(V.key)
				del(V)
		Save_Ban()
	UnBan()
		set category="Admin"
		if(Bans)
			Bans.Remove("Cancel")
			Bans+="Cancel"
			var/Choice=input("UnBan who?") in Bans
			if(Choice=="Cancel") return
			world<<"[key] unbanned [Choice]."
			file("AdminLog.log")<<"[usr]([key]) UNBANNED [Choice] at [time2text(world.realtime,"Day DD hh:mm")]"
			Bans.Remove(Choice)
			Save_Ban()
mob/OwnerAdmin/verb
	Mutate(mob/M in world)
		set category = "Admin"
		set name = "Mutate"
		switch(input("Are you sure? This randomly adds or subtracts from their mods, may increase their BP by exponential levels, and make them extremely powerful.", "Mutate", text) in list ("Yes","Cancel"))
			if("Yes")
				M.AdminMutate()
			if("Cancel")
				return
mob/OwnerAdmin/verb
	Delete_Player_Save(mob/M in world)
		set category = "Admin"
		switch(input("Are you sure?", "Delete", text) in list ("Yes","Cancel"))
			if("Yes")
				fdel("Save/[M.key]")
				fdel("BackupSaves/[M.key]")
				world<<"[usr] deleted [M.displaykey]'s save."
				del(M)
			if("Cancel")
				return
	Make_Illegal_Race()
		set category="Admin"
		var/list/A=new/list
		A.Add("Saiyan")
		A.Add("Raikamen")
		A.Add("Intelijin")
		A.Add("Alien")
		A.Add("Yukenojin")
		A.Add("Basenojin")
		A.Add("Immecka-jin")
		A.Add("Torndat")
		A.Add("Kannassa-jin")
		A.Add("Konatsu-jin")
		A.Add("Half-Breed")
		A.Add("Bojack")
		A.Add("God")
		A.Add("Demon")
		A.Add("Ogre")
		A.Add("Demi-God")
		A.Add("Human")
		A.Add("Shape-Shifter")
		A.Add("Genie")
		A.Add("Spicer")
		A.Add("LSSJ")
		A.Add("Arlian")
		A.Add("Meta")
		A.Add("Space Pirate")
		A.Add("Changeling")
		A.Add("Namekian")
		A.Add("Bio-Android")
		A.Add("Cyborg")
		A.Add("Omega SP")
		A.Add("Elite Saiyan")
		A.Add("Android")
		A.Add("Majin")
		A.Add("Cancel")
		var/Choice=input("Choose Race","",text) in A
		if(Choice=="Saiyan")
			cansai=0
		if(Choice=="Majin")
			canmajin=0
		if(Choice=="LSSJ")
			canlegendary=0
		if(Choice=="Bojack")
			canbojack=0
		if(Choice=="Omega SP")
			canomega=0
		if(Choice=="Elite Saiyan")
			canelite=0
		if(Choice=="Raikamen")
			cansaib=0
		if(Choice=="Intelijin")
			canintel=0
		if(Choice=="Alien")
			canalien=0
		if(Choice=="Yukenojin")
			canyuke=0
		if(Choice=="Basenojin")
			canbas=0
		if(Choice=="Immecka-jin")
			canimmeka=0
		if(Choice=="Torndat")
			cantorndat=0
		if(Choice=="Kannassa-jin")
			cankan=0
		if(Choice=="Konatsu-jin")
			cankonat=0
		if(Choice=="Half-Breed")
			canhyb=0
		if(Choice=="God")
			cangod=0
		if(Choice=="Demon")
			candemon=0
		if(Choice=="Ogre")
			canogre=0
		if(Choice=="Demi-God")
			candemigod=0
		if(Choice=="Human")
			canhuman=0
		if(Choice=="Shape-Shifter")
			canshape=0
		if(Choice=="Genie")
			cangeni=0
		if(Choice=="Spicer")
			canspice=0
		if(Choice=="Arlian")
			canarl=0
		if(Choice=="Meta")
			canmeta=0
		if(Choice=="Space Pirate")
			canpirate=0
		if(Choice=="Changeling")
			canchangie=0
		if(Choice=="Namekian")
			canramek=0
		if(Choice=="Bio-Android")
			canbio=0
		if(Choice=="Cyborg")
			canjin=0
		if(Choice=="Android")
			candroid=0
		world<<"<b><font color=yellow>Admins just made [Choice] an illegal race"
		Illegal.Add(Choice)
		Save_Ban()
	Make_Legal_Race()
		set category="Admin"
		var/list/A=new/list
		A.Add("Saiyan")
		A.Add("Raikamen")
		A.Add("Intelijin")
		A.Add("Alien")
		A.Add("Yukenojin")
		A.Add("Basenojin")
		A.Add("Immecka-jin")
		A.Add("Torndat")
		A.Add("Kannassa-jin")
		A.Add("Konatsu-jin")
		A.Add("Half-Breed")
		A.Add("God")
		A.Add("Demon")
		A.Add("Ogre")
		A.Add("Demi-God")
		A.Add("Human")
		A.Add("Shape-Shifter")
		A.Add("Genie")
		A.Add("Spicer")
		A.Add("Bojack")
		A.Add("Arlian")
		A.Add("Meta")
		A.Add("Space Pirate")
		A.Add("Changeling")
		A.Add("Namekian")
		A.Add("Bio-Android")
		A.Add("LSSJ")
		A.Add("Omega SP")
		A.Add("Elite Saiyan")
		A.Add("Cyborg")
		A.Add("Android")
		A.Add("Majin")
		var/Choice=input("Choose Race","",text) in A
		if(Choice=="LSSJ")
			canlegendary=1
		if(Choice=="Majin")
			canmajin=1
		if(Choice=="Saiyan")
			cansai=1
		if(Choice=="Omega SP")
			canomega=1
		if(Choice=="Elite Saiyan")
			canelite=1
		if(Choice=="Raikamen")
			cansaib=1
		if(Choice=="Intelijin")
			canintel=1
		if(Choice=="Alien")
			canalien=1
		if(Choice=="Yukenojin")
			canyuke=1
		if(Choice=="Basenojin")
			canbas=1
		if(Choice=="Bojack")
			canbojack=1
		if(Choice=="Immecka-jin")
			canimmeka=1
		if(Choice=="Torndat")
			cantorndat=1
		if(Choice=="Kannassa-jin")
			cankan=1
		if(Choice=="Konatsu-jin")
			cankonat=1
		if(Choice=="Half-Breed")
			canhyb=1
		if(Choice=="God")
			cangod=1
		if(Choice=="Demon")
			candemon=1
		if(Choice=="Ogre")
			canogre=1
		if(Choice=="Demi-God")
			candemigod=1
		if(Choice=="Human")
			canhuman=1
		if(Choice=="Shape-Shifter")
			canshape=1
		if(Choice=="Genie")
			cangeni=1
		if(Choice=="Spicer")
			canspice=1
		if(Choice=="Arlian")
			canarl=1
		if(Choice=="Meta")
			canmeta=1
		if(Choice=="Space Pirate")
			canpirate=1
		if(Choice=="Changeling")
			canchangie=1
		if(Choice=="Namekian")
			canramek=1
		if(Choice=="Bio-Android")
			canbio=1
		if(Choice=="Cyborg")
			canjin=1
		if(Choice=="Android")
			candroid=1
		world<<"<b><font color=yellow>Admins just made [Choice] a legal race"
		Illegal.Remove(Choice)
		Save_Ban()
	View_Illegal_Races()
		set category = "Admin"
		if(Illegal)
			Illegal+="Exit"
			var/Choice=input("View Illegal Races") in Illegal
			if(Choice=="Exit")
				return
	Ruin_Server()
		set category="Admin"
		file("AdminLog.log")<<"[usr]([key]) used the RUIN verb"
		for(var/mob/M) M.Savable=0
		world<<"<font color=yellow>[usr] is Ruining the server..."
		fdel("Save/")
		fdel("RANK")
		fdel("Empire.rsc")
		fdel("Empire")
		world<<"<b><big><font color=yellow>Ruin Complete."
		del(world)
proc/Save_Ban()
	var/savefile/S=new("BANS")
	S["Bans"]<<Bans
	S["Illegal"]<<Illegal
proc/Load_Ban()
	if(fexists("BANS"))
		var/savefile/S=new("BANS")
		S["Bans"]>>Bans
proc/Save_Illegal()
	var/savefile/S=new("Illegal")
	S["Illegal"]<<Illegal
proc/Load_Illegal()
	if(fexists("Illegal"))
		var/savefile/S=new("Illegal")
		S["Illegal"]>>Illegal
		if(Illegal.Find(md5("Saiyan")))
			cansai=0
		if(Illegal.Find(md5("Majin")))
			canmajin=0
		if(Illegal.Find(md5("Raikamen")))
			cansaib=0
		if(Illegal.Find(md5("Intelijin")))
			canintel=0
		if(Illegal.Find(md5("Alien")))
			canalien=0
		if(Illegal.Find(md5("Yukenojin")))
			canyuke=0
		if(Illegal.Find(md5("Basenojin")))
			canbas=0
		if(Illegal.Find(md5("Immecka-jin")))
			canimmeka=0
		if(Illegal.Find(md5("Torndat")))
			cantorndat=0
		if(Illegal.Find(md5("Kannassa-jin")))
			cankan=0
		if(Illegal.Find(md5("Konatsu-jin")))
			cankonat=0
		if(Illegal.Find(md5("Half-Breed")))
			canhyb=0
		if(Illegal.Find(md5("God")))
			cangod=0
		if(Illegal.Find(md5("Demon")))
			candemon=0
		if(Illegal.Find(md5("Ogre")))
			canogre=0
		if(Illegal.Find(md5("Omega SP")))
			canomega=0
		if(Illegal.Find(md5("Elite Saiyan")))
			canelite=0
		if(Illegal.Find(md5("Demi-God")))
			candemigod=0
		if(Illegal.Find(md5("Human")))
			canhuman=0
		if(Illegal.Find(md5("Bojack")))
			canbojack=0
		if(Illegal.Find(md5("Shape-Shifter")))
			canshape=0
		if(Illegal.Find(md5("Genie")))
			cangeni=0
		if(Illegal.Find(md5("Spicer")))
			canspice=0
		if(Illegal.Find(md5("Arlian")))
			canarl=0
		if(Illegal.Find(md5("Meta")))
			canmeta=0
		if(Illegal.Find(md5("Space Pirate")))
			canpirate=0
		if(Illegal.Find(md5("Changeling")))
			canchangie=0
		if(Illegal.Find(md5("Namekian")))
			canramek=0
		if(Illegal.Find(md5("LSSJ")))
			canlegendary=0
		if(Illegal.Find(md5("Bio-Android")))
			canbio=0
		if(Illegal.Find(md5("Cyborg")))
			canjin=0
		if(Illegal.Find(md5("Android")))
			candroid=0