mob/var/tmp
	IT=0
mob/var
	ITskill=1
	ITMod=1
	knowmob
obj/Shunkan_Ido
	verb
		Shunkan_Ido(mob/V in world)
			set category="Skills"
			var/approved
			for(var/obj/Contact/A in usr.contents) if(A.name=="[V.name] ([V.displaykey])") approved=1
			if(!usr.KO)
				if(V.z==8) usr<<"You cannot reach them wherever they are..."
				else if(approved)
					if(!usr.IT&&usr.Ki>=(usr.MaxKi/usr.ITskill))
						usr.IT=1
						usr<<"You try to locate [V]'s energy signature... This might take a minute."
						oview(usr)<<"[usr] puts their fingers to his forehead as they try to concentrate..."
						usr.move=0
						sleep(600/usr.ITskill)
						usr.Ki-=(usr.MaxKi/usr.ITskill)
						usr.ITskill+=(0.1*usr.ITMod)
						if(!usr.KO&&!usr.med&&!usr.train) usr.move=0
						else usr.move=1
						if(V.BP<500000/usr.ITskill&&V.z!=usr.z) usr<<"They are too weak for you to sense from here, they must be on another planet..."
						else
							usr<<"You found them..."
							oview(usr)<<"[usr] disappears in a flash!"
							for(var/mob/M in oview(1)) if(M.client)
								M.loc=V.loc
								M.x-=2
								M<<"[usr] brings you with them using Shunkan Ido..."
							usr.loc=V.loc
							usr.x-=1
							view(usr)<<"[usr] appears in an instant!"
						usr.IT=0
		Teach_Shunkan_Ido(mob/M in oview(1))
			set category="Train"
			if(M.Player)
				if(usr.ITskill>=30)
					usr<<"You begin teaching [M] the Shunkan Ido technique!"
					M.move=0
					usr.move=0
					sleep(50)
					if((M.Offense+M.Defense)>=100)
						M<<"You learn Shunkan Ido from [usr]!"
						usr<<"They were smart enough to learn after all..."
						M.contents+=new/obj/Shunkan_Ido
					else
						M<<"[usr] tries to teach you Shunkan Ido, but your too freakin' stupid!"
						usr<<"You try to teach [M] Shunkan Ido, but [M] is too freakin' dumb... Oh well, what a dumbass."
					usr.move=1
					M.move=1
				else usr<<"Your not skilled enough in this technique to teach it."
obj/Teleport/verb/God_Teleport()
	set category="Skills"
	if(Grand_God!=usr.key&&Supreme_God!=usr.key&&North_God!=usr.key&&South_God!=usr.key&&East_God!=usr.key&&West_God!=usr.key)
		if(usr.z==23|usr.z==27|usr.z==30|usr.z==26)
			usr<<"This ability wont work here."
			return
	if(!usr.KO&&usr.Ki>=usr.MaxKi)
		usr.Ki=0
		view(6)<<"[usr] seems to be concentrating, they suddenly disappear!"
		var/xx
		var/yy
		var/zz
		switch(input("Choose Destination", "", text) in list ("Earth", "Ramek", "Vegeta","Kanzabar", "Changeling Planet", "Arconia", "Checkpoint",  "Hell", "Heaven", "Nevermind",))
			if("Earth")
				xx=rand(10,250)
				yy=rand(10,240)
				zz=1
			if("Ramek")
				xx=rand(10,240)
				yy=rand(10,240)
				zz=2
			if("Vegeta")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=3
			if("Arconia")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=5
			if("Kanzabar")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=11
			if("Changeling Planet")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=4
			if("Grand God's")
				if(Grand_God==usr.key|Supreme_God==usr.key)
					xx=rand(1,300)
					yy=rand(1,300)
					zz=8
				else usr<<"You must be the Grand or Supreme God to teleport there."
			if("Checkpoint")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=6
			if("King God's")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=10
			if("Hell")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=9
			if("Heaven")
				xx=rand(170,182)
				yy=rand(123,132)
				zz=10
			if("Jungle Planet")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=17
			if("HFIL")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=20
			if("Desert Planet")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=21
			if("The Final Realms")
				if(Grand_God==usr.key|Supreme_God==usr.key)
					xx=rand(1,300)
					yy=rand(1,300)
					zz=27
				else usr<<"You must be a God Rank to teleport there."
			if("Space Station")
				xx=144
				yy=176
				zz=29
			if("Nevermind") return
		for(var/mob/V in oview(1))
			if(V.Player)
				V.loc=locate(xx,yy,zz)
				V.x-=1
				V<<"[usr] brings you with them using teleportation."
		usr.x=xx
		usr.y=yy
		usr.z=zz
		view(6)<<"[usr] appears in an instant using teleport."
	else usr<<"You need full ki to use this."

obj/Teleport2/verb/Demon_Teleport()
	set category="Skills"
	if(!usr.KO&&usr.Ki>=usr.MaxKi)
		usr.Ki=0
		view(6)<<"[usr] seems to be concentrating, they suddenly disappear!"
		var/xx
		var/yy
		var/zz
		switch(input("Choose Destination", "", text) in list ("Earth", "Ramek", "Vegeta","Kanzabar", "Changeling Planet", "Arconia", "Checkpoint",  "Hell", "Heaven", "Nevermind",))
			if("Earth")
				xx=rand(10,250)
				yy=rand(10,240)
				zz=1
			if("Ramek")
				xx=rand(10,240)
				yy=rand(10,240)
				zz=2
			if("Vegeta")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=3
			if("Arconia")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=5
			if("Kanzabar")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=11
			if("Changeling Planet")
				xx=rand(10,250)
				yy=rand(10,250)
				zz=4
			if("Grand God's")
				if(Grand_God==usr.key|Supreme_God==usr.key)
					xx=rand(1,300)
					yy=rand(1,300)
					zz=8
				else usr<<"You must be the Grand or Supreme God to teleport there."
			if("Checkpoint")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=6
			if("King God's")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=10
			if("Hell")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=9
			if("Heaven")
				xx=rand(170,182)
				yy=rand(123,132)
				zz=10
			if("Jungle Planet")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=17
			if("HFIL")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=20
			if("Desert Planet")
				xx=rand(1,300)
				yy=rand(1,300)
				zz=21
			if("Space Station")
				xx=144
				yy=176
				zz=29
			if("Nevermind") return
		for(var/mob/V in oview(1))
			if(V.Player)
				V.loc=locate(xx,yy,zz)
				V.x-=1
				V<<"[usr] brings you with them using teleportation."
		usr.x=xx
		usr.y=yy
		usr.z=zz
		view(6)<<"[usr] appears in an instant using teleport."
	else usr<<"You need full ki to use this."