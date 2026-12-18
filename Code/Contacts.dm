mob/verb/SetContact(mob/M in world)
	set category=null
	var/contacts=0
	for(var/obj/Contact/A in contents) contacts+=1
	if(contacts<30)
		if(M.client)
			var/disapproved
			for(var/obj/Contact/A in contents)
				if(A.name=="[M.name] ([M.displaykey])") disapproved=1
			if(!disapproved)
				var/obj/Contact/A=new/obj/Contact
				A.name="[M.name] ([M.displaykey])"
				contents+=A
	else usr<<"You can only have 30 contacts."
obj/Contact
	var/familiarity=0
	var/relation="Neutral"
	suffix="0 / Neutral"
	verb/Delete()
		set category=null
		del(src)
	verb/Relation()
		set category=null
		switch(input(text) in list("Love","Very Good","Good","Rival/Good","Rival/Bad","Neutral","Bad","Very Bad","Hate"))
			if("Neutral")
				relation="Neutral"
				suffix="[round(familiarity)] / [relation]"
			if("Rival/Bad")
				if(familiarity>=15)
					relation="Rival/Bad"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 15 or more familiarity"
			if("Rival/Good")
				if(familiarity>=15)
					relation="Rival/Good"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 15 or more familiarity"
			if("Good")
				if(familiarity>=50)
					relation="Good"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 50 or more familiarity"
			if("Bad")
				if(familiarity>=10)
					relation="Bad"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 10 or more familiarity"
			if("Very Good")
				if(familiarity>=100)
					relation="Very Good"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 100 or more familiarity"
			if("Very Bad")
				if(familiarity>=20)
					relation="Very Bad"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 20 or more familiarity"
			if("Love")
				if(familiarity>=200)
					relation="Love"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 200 or more familiarity"
			if("Hate")
				if(familiarity>=50)
					relation="Hate"
					suffix="[round(familiarity)] / [relation]"
				else usr<<"You need 50 or more familiarity"