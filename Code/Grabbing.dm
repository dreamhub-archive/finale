mob/verb/Steal()
	set category="Skills"
	for(var/mob/M in get_step(src,dir)) if(!KO&&M.KO&&!med&&!train&&M.attackable&&!Apeshit)
		if(M.KO)
			view(usr)<<"[src]([displaykey]) steals [M]'s zenni! ([M.zenni]z)"
			zenni+=M.zenni
			M.zenni=0
		else usr<<"They must be knocked this."
mob/var/tmp
	mob/grabbee //who is grabbing you
	grabberSTR //the strength of the person grabbing you.
	obj/objgrabbee
mob/verb
	Grab()
		set category="Skills"
		for(var/obj/Zenni/A in get_step(src,dir)) if(!KO&&!attacking)
			usr<<"You pick up [A]."
			oview(usr)<<"<font size=1><font color=teal>[usr] picks up [A.zenni]z."
			file("RPLog.log")<<"[usr] picks up [A.zenni]z    ([time2text(world.realtime,"Day DD hh:mm")])"
			usr.zenni+=A.zenni
			if(A.getkey!=usr.key&&A.getIP==usr.client.computer_id&&usr.exempt==0)
				usr << "Do not try to pick up zenni from other accounts of yours."
				file("RPLog.log")<<"[usr] tried to pick up multikey zenni    ([time2text(world.realtime,"Day DD hh:mm")])"
			del(A)
			return
		for(var/obj/items/A in get_step(src,dir)) if(!KO&&!attacking)
			if(A.Bolted)
				src<<"It is bolted to the ground, you cannot get it."
				return
			if(client&&world.host!=key)
				if(A.IP1==client.computer_id&&A.key1!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP2==client.computer_id&&A.key2!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP3==client.computer_id&&A.key3!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
			if(src)
				if(!KO)
					for(var/turf/G in view(A)) G.gravity=0
					A.Move(src)
					view(src)<<"<font color=teal><font size=1>[src] picks up [A]."
					file("RPLog.log")<<"[usr] picks up [A]    ([time2text(world.realtime,"Day DD hh:mm")])"
				else usr<<"You cant, you are knocked out."
			return
		for(var/obj/Spacepod/A in get_step(src,dir)) if(!KO&&!attacking)
			if(A.Bolted)
				src<<"It is bolted to the ground, you cannot get it."
				return
			if(client&&world.host!=key)
				if(A.IP1==client.computer_id&&A.key1!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP2==client.computer_id&&A.key2!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP3==client.computer_id&&A.key3!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
			if(src)
				if(!KO)
					for(var/turf/G in view(A)) G.gravity=0
					A.Move(src)
					view(src)<<"<font color=teal><font size=1>[src] picks up [A]."
					src.spacebreather=1
					file("RPLog.log")<<"[usr] picks up [A]    ([time2text(world.realtime,"Day DD hh:mm")])"
				else usr<<"You cant, you are knocked out."
			return
		for(var/obj/Clone_Machine/A in get_step(src,dir)) if(!KO&&!attacking)
			if(A.Bolted)
				src<<"It is bolted to the ground, you cannot get it."
				return
			if(client&&world.host!=key)
				if(A.IP1==client.computer_id&&A.key1!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP2==client.computer_id&&A.key2!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP3==client.computer_id&&A.key3!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
			if(src)
				if(!KO)
					for(var/turf/G in view(A)) G.gravity=0
					A.Move(src)
					view(src)<<"<font color=teal><font size=1>[src] picks up [A]."
					file("RPLog.log")<<"[usr] picks up [A]    ([time2text(world.realtime,"Day DD hh:mm")])"
				else usr<<"You cant, you are knocked out."
			return
		for(var/obj/items/Nav_System/A in get_step(src,dir)) if(!KO&&!attacking)
			if(A.Bolted)
				src<<"It is bolted to the ground, you cannot get it."
				return
			if(client&&world.host!=key)
				if(A.IP1==client.computer_id&&A.key1!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP2==client.computer_id&&A.key2!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
				else if(A.IP3==client.computer_id&&A.key3!=key)
					src<<"You cannot pick up items dropped by your multikey."
					return
			if(src)
				if(!KO)
					for(var/turf/G in view(A)) G.gravity=0
					A.Move(src)
					src.hasnav=1
					view(src)<<"<font color=teal><font size=1>[src] picks up [A]."
					file("RPLog.log")<<"[usr] picks up [A]    ([time2text(world.realtime,"Day DD hh:mm")])"
				else usr<<"You cant, you are knocked out."
			return
		if(!objgrabbee) for(var/obj/A in get_step(src,dir)) if(!istype(A,/obj/attack/blast)) if(!KO&&!attacking)
			usr<<"You grab [A]"
			objgrabbee=A
			attacking=1
			spawn objgrab()
			return
		else
			usr<<"You release [objgrabbee]"
			attacking=0
			objgrabbee=null
			return
		if(!grabbee) for(var/mob/M in get_step(src,dir)) if(!KO&&!attacking)
			usr<<"You grab [M]."
			grabbee=M
			M.grabberSTR=(Str*BP)
			attacking=1
			M.attacking=1
			spawn grab()
			return
		else
			usr<<"You release [grabbee]."
			attacking=0
			grabbee.attacking=0
			grabbee.grabberSTR=null
			grabbee=null
mob/proc/grab()
	while(grabbee)
		grabbee.loc=locate(x,y,z)
		grabbee.grabberSTR=Str*BP
		grabbee.dir=turn(dir,180)
		if(KO)
			view()<<"[usr] is forced to release [grabbee]!"
			grabbee.grabberSTR=null
			grabbee.attacking=0
			attacking=0
			grabbee=null
		sleep(1)
mob/proc/objgrab()
	while(objgrabbee)
		objgrabbee.loc=locate(x,y,z)
		if(KO)
			view()<<"[usr] is forced to release [objgrabbee]!"
			attacking=0
			objgrabbee=null
		sleep(1)