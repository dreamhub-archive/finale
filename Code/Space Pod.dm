mob/var/tmp/inpod
obj/var
	tech=0
	techcost=0 //Tells how much money it took to upgrade it to this level.
obj/Spacepod
	density=1
	SaveItem=1
	layer=MOB_LAYER+1
	icon='Spacepod.dmi'
	var/Speed=1 //divisor of the probability of delay (*100) the pod will have when it moves.
	var/PassWord
	var/PassLevel=1
	verb/Destination()
		set category="SpacePod"
		set src in view(0)
		var/list/Choices=new/list
		Choices.Add("Cancel")
		if(tech>=1) Choices.Add("Space")
		if(tech>=5) Choices.Add("Kanzabar")
		var/A=input("Go where?") in Choices
		if(A=="Earth")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(224,45,1)
		if(A=="Ramek")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(264,282,2)
		if(A=="Vegeta")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(49,92,3)
		if(A=="Kanzabar")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(99,180,11)
		if(A=="Arconia")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(99,180,5)
		if(A=="Changeling Planet")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(121,186,4)
		if(A=="Geti Star")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(121,186,19)
		if(A=="Arlia")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(121,186,21)
		if(A=="Space")
			usr<<"ETA [5/Speed] minutes"
			sleep(100)
			usr.loc=locate(rand(1,500),rand(1,500),rand(25,26))
	verb/Info()
		set src in oview(1)
		set category=null
		usr<<"Speed: [Speed]"
		if(PassWord) usr<<"Anti-Theft Password: [PassLevel]"
		usr<<"Cost to make: [techcost]z"
	verb/Drop()
		set category=null
		set src in usr
		if(!IP1)
			IP1=usr.client.computer_id
			key1=usr.key
		else if(!IP2)
			IP2=usr.client.computer_id
			key2=usr.key
		else if(!IP3)
			key3=usr.key
			IP3=usr.client.computer_id
		else
			var/chance=rand(1,3)
			if(chance==1)
				IP1=null
				key1=null
			else if(chance==2)
				IP2=null
				key2=null
			else
				key3=null
				IP3=null
		usr.overlays-=icon
		loc = usr.loc
		usr.spacebreather=0
		//usr.UpdateInventory()
		step(src,usr.dir)
		view(usr)<<"<font size=1><font color=teal>[usr] drops [src]."
	verb/Upgrade()
		set src in oview(1)
		set category=null
		var/cost=0
		var/list/Choices=new/list
		Choices.Add("Cancel")
		if(usr.zenni>=1000*Speed) Choices.Add("Speed ([1000*Speed]z)")
		if(usr.zenni>1000&&usr.techskill>3) Choices.Add("Anti-Theft Password & Encyption ([300*PassLevel]z)")
		var/A=input("Upgrade what?") in Choices
		if(A=="Anti-Theft Password & Encyption ([300*PassLevel]z)")
			cost=300*PassLevel
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			if(!PassWord) usr<<"Password installed"
			else usr<<"Password Encryption enhanced."
			if(!PassWord) PassWord=input(usr,"Enter a permanent password.") as text
			PassLevel+=1
		if(A=="Cancel") return
		if(A=="Speed ([1000*Speed]z)")
			cost=1000*Speed
			if(usr.zenni<cost)
				usr<<"You do not have enough money ([cost]z)"
				return
			usr<<"Speed increased."
			Speed+=1
		usr<<"Cost: [cost]z"
		usr.zenni-=cost
		tech+=1
		techcost+=cost
obj/Planets
	icon='Planets.dmi'
	density=1
	New()
		..()
		start
		walk_rand(src,10,10)
		spawn(60) goto start

