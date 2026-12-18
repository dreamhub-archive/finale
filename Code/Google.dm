var/Intro={"<html>
<head><title>Welcome to Curtain Call</head></title><body><body bgcolor="#000000"><font size=2><font color="#0099FF"><html>
<center><h1>Server Info</h1></center>
<br>
<br>
<hr>
Host: [world.host]
<br>
"}
var/WritingIntro=0
var/writingChrono=0
var/fixing=0
mob/Admin3/verb/EditIntro()
	set category="Admin"
	if(!WritingIntro)
		WritingIntro=1
		for(var/mob/M) if(M.Admin) M<<"[usr] is editing the intro..."
		Intro=input(usr,"Edit!","Edit Intro",Intro) as message
		for(var/mob/F) if(F.Admin) F<<"[usr] is done editing the intro..."
		WritingIntro=0
		SaveIntro()
		LoadIntro()
	else usr<<"<b>Someone is already editing the intro."
proc/SaveIntro()
	var/savefile/S=new("Intro")
	S["Intro"]<<Intro
proc/LoadIntro() if(fexists("Intro"))
	var/savefile/S=new("Intro")
	S["Intro"]>>Intro
obj/Crandal
	verb/ChangeIconObj(arg as icon)
		set category="Other"
		set name ="Change Object Icon"
		var/list/PeopleList=new/list
		PeopleList+="Cancel"
		for(var/obj/F in view(10)) PeopleList.Add(F)
		var/Choice=input("Change which object?") in PeopleList
		if(Choice=="Cancel") return
		else
			for(var/obj/E in view(10))
				if(Choice==E)
					E.icon = arg
					E.icon_state=input("icon state") as text
	verb/Change_Icon(arg as icon)
		set category = "Other"
		set name = "Change Icon"
		usr.icon = arg
		usr.icon_state=input("icon state") as text
	verb/Rename(obj/A in view(usr))
		set category = "Other"
		set name = "Rename Obj"
		A.name=input("") as text
	verb/Rename_Player(mob/A in view(usr))
		set category = "Other"
		set name = "Rename Player"
		var/Change=input("") as text
		spawn switch(input(A,"[usr] wishes to change your icon to [Change]", "", text) in list ("Yes","No"))
			if("Yes")
				A.name=Change
				usr<<"<b>[A] accepted the rename."
			if("No")
				usr<<"<b>[A] refused the rename."
				return
mob/Admin3/verb/EditFixes()
	set category="Admin"
	set name = "Update Story"
	set hidden =1