mob/var
	oname=""
	IM=0
obj/Imitation
	var/imitating=0
	var/imitatorname=""
	var/list/imitatoroverlays=new/list
	var/imitatoricon
	verb/Imitate()
		set category="Skills"
		if(usr.IM)
			usr.IM=0
			usr.isimitate=0
			usr.name=imitatorname
			usr.name=usr.oname
			usr.overlays.Remove(usr.overlays)
			usr.overlays.Add(imitatoroverlays)
			usr.icon=usr.oicon
			imitatoroverlays.Remove(imitatoroverlays)
		if(!usr.IM)
			usr.IM=1
			usr.isimitate=1
			usr.oname="[usr.name]"
			imitatoroverlays.Add(usr.overlays)
			imitatoricon=usr.icon
			usr.imitationicon=null
			usr.imitationlay.Add(usr.overlays)
			var/list/People=new/list
			for(var/mob/A in oview(usr)) if(A.client) People.Add(A)
			var/Choice=input("Imitate who?") in People
			for(var/mob/A) if(A==Choice)
				usr.icon=A.icon
				usr.overlays.Remove(usr.overlays)
				usr.overlays.Add(A.overlays)
				usr.name=A.name
		if(!usr.isimitate)
			imitating=0
obj/Permanent_Imitation
	verb/Permanent_Imitate()
		set category = "Skills"
		if(usr.isimitate)
			usr.isimitate = 0
			usr.name="[usr.holdname]"
			usr.overlays.Remove(usr.overlays)
			usr.overlays.Add(usr.imitationlay)
			usr.imitationicon=null
			usr.imitationlay.Remove(usr.imitationlay)
		else
			usr<<"<b>You need to be imitating in order to make this form Permanent!"
mob/var/invisskill=1
mob/var/invismod=1
mob/var
	holdname=""
	isimitate=0
	imitationicon
mob/var/list/imitationlay=new/list

obj/Invisibility
	var/invising=0
	var/beforeicon
	verb/Invisibility()
		set category="Skills"
		if(!invising)
			beforeicon=usr.icon
			invising=1
			spawn while(invising)
				sleep(10)
				usr.Ki-=5
				if(prob(usr.invismod*10)&&usr.invisskill<225)
					usr.invisskill+=1
					var/icon/I=new(beforeicon)
					I.Blend(rgb(0,0,0,(255-usr.invisskill)),ICON_ADD)
					usr.icon=I
				if(usr.Ki<10)
					invising=0
					usr.icon=beforeicon
					usr<<"You can no longer sustain the invisibility."
		else
			invising=0
			usr.icon=beforeicon