mob/verb/Chronology()
	set category="Other"
	set name ="Game Guide"
	usr<<browse(Guide,"window=Guide;size=500x500")
mob/verb/Recent_Updates()
	set category="Other"
	set invisibility = 5
var/OOC=1
mob/var
	OOCing=0
	OOCon=1
	Assessing=1
	Leeching=1
	Recieved=0
	comboon=1
	OOCchannel=1
	list/Ignore=new
	OOCColor="font color=blue"
	SayColor="font color=green"
mob/var
	TextSize=2
	seetelepathy=1
	Spying=1
mob/verb
	SeeTelepathy()
		set category="Other"
		if(seetelepathy)
			usr<<"Telepathy messages off."
			seetelepathy=0
		else
			usr<<"Telepathy messages on."
			seetelepathy=1
	Goto_Spawn()
		set category="Other"
		src.Locate()
	Toggle_Leech()
		set category="Other"
		if(Leeching)
			usr<<"Leeching off."
			Leeching=0
			BP_Unleechable=1
		else
			usr<<"Leeching on."
			Leeching=1
			if(BPMod==OBPMod)
				BP_Unleechable=0
	Countdown()
		set category="Other"
		var/CDTime=input("Input the amount you wish to countdown. (i.e; 60 for 1 minute, or 30 for 30 seconds.") as num
		for(var/mob/M in view(screenx,usr)) M<<output("<font size=[M.TextSize]><[SayColor]>[name] is counting down for [CDTime] seconds","default.RPBox")
		file("RPLog.log")<<"[src] is counting down for [CDTime]    ([time2text(world.realtime,"Day DD hh:mm")])"
		sleep(CDTime*10)
		for(var/mob/M in view(screenx,usr)) M<<output("<font size=[M.TextSize]><[SayColor]>[name] has waited [CDTime] seconds","default.RPBox")
		file("RPLog.log")<<"[src] counted down for [CDTime]    ([time2text(world.realtime,"Day DD hh:mm")])"

	Combo_Toggle()
		set category="Other"
		if(comboon)
			usr<<"Combo warping off."
			comboon=0
		else
			usr<<"Combo warping on."
			comboon=1
	Toggle_RP_Spy()
		set category="Other"
		if(Spying)
			usr<<"RP Spy off."
			Spying=0
		else
			usr<<"RP Spy on."
			Spying=1
	Toggle_Assess_World()
		set category="Other"
		if(Assessing)
			usr<<"Who tab off."
			Assessing=0
		else
			usr<<"Who tab on."
			Assessing=1
	AuraLayer()
		set category="Other"
		if(Over)
			usr<<"Aura from Power Up is now an underlay."
			Over=0
		else
			usr<<"Aura from Power Up is now an overlay."
			Over=1
	TextSize()
		set category="Other"
		TextSize=input("Enter a size for the text you will see on your screen, between 1 and 10, default is 2") as num
	OOC_Color()
		set category="Other"
		switch(input("Choose Color", "", text) in list \
		("Blue","Light Blue","Red","Crimson","Purple","Teal","Yellow","Green","Pink","Custom"))
			if("Blue") OOCColor="blue"
			if("Light Blue") OOCColor="#00CCFF"
			if("Red") OOCColor="#FF3333"
			if("Crimson") OOCColor="#CC0000"
			if("Purple") OOCColor="Purple"
			if("Teal") OOCColor="teal"
			if("Yellow") OOCColor="yellow"
			if("Green") OOCColor="green"
			if("Pink") OOCColor="#FF69B4"
			if("Custom")
				OOCColor=input("Input an html color code") as text
				OOCColor=copytext(OOCColor,1,8)
		OOCColor="font color=[OOCColor]"
	Say_Color()
		set category="Other"
		switch(input("Choose Color", "", text) in list \
		("Blue","Light Blue","Red","Crimson","Purple","Teal","Yellow","Green","Pink","Custom"))
			if("Blue") SayColor="blue"
			if("Light Blue") SayColor="#00CCFF"
			if("Red") SayColor="#FF3333"
			if("Crimson") SayColor="#CC0000"
			if("Purple") SayColor="Purple"
			if("Teal") SayColor="teal"
			if("Yellow") SayColor="yellow"
			if("Green") SayColor="green"
			if("Pink") SayColor="#FF69B4"
			if("Custom")
				SayColor=input("Input an html color code") as text
				SayColor=copytext(SayColor,1,8)
		SayColor="font color=[SayColor]"
	Ignore()
		set category="Other"
		switch(input("Add or Remove someone from the ignore list?", "", text) in list ("Add","Remove","View List","Nevermind",))
			if("Add")
				var/mob/M=input("Which mob?","Mob") as null|mob in world
				if(M.client)
					Ignore+=M.key
					usr<<"[M.key] added to ignore list."
				else usr<<"They are an NPC"
			if("Remove")
				var/mob/M=input("Which mob?","Mob") as null|mob in world
				if(M.client)
					Ignore-=M.key
					usr<<"[M.key] removed from ignore list."
				else usr<<"They are an NPC"
			if("View List") usr<<"[list2params(Ignore)]"
	OOC_Channel()
		set category="Other"
		OOCchannel=input("What channel? As any number. Main channel is 1, secondary channels are 2 and 3, any others are personal channels.") as num
	Aura_and_Blast_Color()
		set category="Other"
		if(!powerup&&!shielding&&!flight)
			Aura_Color()
			Blast_Color()
			EnergyCalibrate()
		else usr<<"You have to stop powering up, down, shielding, or flying to do this."
mob/proc/EnergyCalibrate()
	var/image/A=image(icon='Flight Aura.dmi')
	A.icon+=rgb(AuraR,AuraG,AuraB)
	overlays-=FLIGHTAURA
	FLIGHTAURA=A
	var/image/I=image(icon='Shield Big.dmi')
	I.icon+=rgb(blastR,blastG,blastB)
	shieldcolor=I
	if(Race=="Cyborg") shieldcolor='BasenioBlast.dmi'
mob/verb
	OOC_Switch()
		set category="Other"
		if(src.OOCon)
			usr.OOCon=0
			usr<<"OOC text is now off."
		else
			usr.OOCon=1
			usr<<"OOC text is now visible."
	OOC(msg as text)
		set category="Other"
		msg=copytext(msg,1,500)
		if(findtext(msg,"<font")==0|findtext(msg,"   ")==0)
			if(OOC) if(!Mutes.Find(key)) for(var/mob/M) if(M.Ignore.Find(key)==0) if(M.OOCon||M.name==usr.name) if(M.OOCchannel==OOCchannel) M<<output("<font size=[M.TextSize]><[OOCColor]>[displaykey]: <font color=white>[html_encode(msg)]","default.Chat")
			else usr<<"OOC is disabled currently."
		else
			world<<"[key] ([client.address]) tried to spam. They were key banned."
			Bans.Add(key)
			Logout()
	Whisper(msg as text)
		set category="Other"
		if(Apeshit&&Apeshitskill<10) for(var/mob/M in range(usr)) M<<output("<font size=[M.TextSize]><font color=green><font face=Old English Text MT>-Apeshit yells, 'RAWR!'","default.RPBox")
		else
			for(var/mob/M in range(usr)) M<<output("<font size=[M.TextSize]>-[name] whispers something...","default.RPBox")
			for(var/mob/M in range(2)) M<<output("<font size=[M.TextSize]><[SayColor]>*[name] whispers: [html_encode(msg)]","default.RPBox")
		file("RPLog.log")<<"(Whisper)[src]: [msg]   ([time2text(world.realtime,"Day DD hh:mm")])"
	Say(msg as text)
		set category="Other"
		if(Apeshit&&Apeshitskill<10) for(var/mob/M in view(usr)) M<<output("<font size=[M.TextSize]><[SayColor]>Apeshit yells, 'RAWR!'","default.RPBox")
		else for(var/mob/M in view(screenx,usr)) M<<output("<font size=[M.TextSize]><[SayColor]>[name] says, '[html_encode(msg)]'","default.RPBox")
		file("RPLog.log")<<"[src] says, '[msg]'   ([time2text(world.realtime,"Day DD hh:mm")])"
	Think(msg as text)
		set category="Other"
		for(var/mob/M in view(screenx,usr)) M<<output("<font size=[M.TextSize]><[SayColor]>[name] thinks to themselves, '[html_encode(msg)]'","default.RPBox")
		file("RPLog.log")<<"[src] thinks to themselves, '[msg]'    ([time2text(world.realtime,"Day DD hh:mm")])"
	Roleplay(msg as message)
		set category="Other"
		if(Noobs.Find(key)) usr<<"LOLWTFUX?! ROLBPEYINGZ DOEZNT XIST WTF R U SMOKIN LOLOLOL U R GEY FHEG LOLOLO!!!!11!!"
		else
			if(Apeshit&&Apeshitskill<10)
				for(var/mob/M in range(usr))
					M<<output("<font size=[M.TextSize]><font color=green>-Apeshit yells, 'RAWR!'","default.RPBox")
			else
				for(var/mob/M in range(screenx,usr))
					M<<output("<font size=[M.TextSize]><font color=yellow>*[name] [html_encode(msg)]*","default.RPBox")
				for(var/mob/C in world)
					if(C.Admin&&C.key!=usr.key&&C.Spying&&!C.Recieved)
						C<<output("<font size=[C.TextSize]><font color=yellow>(RP Spy)*[name] [html_encode(msg)]*(RP Spy)","default.RPBox")
						C.Recieved=1
						spawn(10) C.Recieved=0
			file("RPLog.log")<<"**[src] [msg]**   ([time2text(world.realtime,"Day DD hh:mm")])"
obj/Telepathy/verb/Telepathy(mob/M in world)
	set category="Skills"
	if(Noobs.Find(usr.key)) usr<<"LOL DIS VAR IZ BROKED LOLOLOLOLOL!!!!@#$$$$@#^@$&#%&*#%*^@#$("
	else
		if(M.seetelepathy)
			var/message=input("Say what in telepathy?") as text
			if(M) M<<output("<font size=[M.TextSize]><font face=Old English Text MT><font color=red>[usr] says in telepathy, '[html_encode(message)]'","default.RPBox")
			usr<<output("<font face=Old English Text MT><font color=red>[usr] says in telepathy, '[html_encode(message)]'","default.RPBox")
			file("RPLog.log")<<"(Telepathy to [M])[src]: [message]   ([time2text(world.realtime,"Day DD hh:mm")])"
		else usr<<"They have their telepathy turned off."
mob/var/Who={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
</body><html>"}
mob/verb/Who()
	set category="Other"
	var/amount=0
	for(var/mob/M) if(M.client) amount+=1
	Who+={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
<br>Players: [amount]
</body><html>"}
	for(var/mob/M) if(M.client) Who+={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
<br><font color=[rand(2,9)][rand(2,9)][rand(2,9)][rand(2,9)][rand(2,9)][rand(2,9)]>[M.displaykey]
</body><html>"}
	usr<<browse(Who,"window=Who;size=400x400")
	Who={"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
</body><html>"}