mob/var/tmp/summoning
obj/var/summoned=0
obj/Shenron
	icon='Dragon.dmi'
	icon_state="Shenron"
	density=1
obj/Porunga
	icon='Dragon.dmi'
	icon_state="Porunga"
	density=1
obj/DB/EDB/verb/Summon_Shenron()
	set category="Other"
	set src in usr
	if(!usr.summoning&&!summoned)
		summoned=1
		usr.summoning=1
		world<<"<font color=yellow>[usr] summons the great dragon Shenron!"
		sleep(20)
		var/obj/A=new/obj/Shenron
		var/xx=usr.x
		var/yy=usr.y+2
		var/zz=usr.z
		A.loc=locate(xx,yy,zz)
		view(9)<<"The Great Dragon appears and asks [usr] for their 1 wish."
		var/wishes=1
		while(wishes)
			switch(input("Make your wish.", "", text) in list ("Power","Revive","Revive-All","Immortality",))
				if("Power")
					world<<"[usr] wishes for power!"
					if(Earth_Guardian!=usr.key) usr.RecordBP+=(GG*(GuardianPower/10)*usr.BPMod*usr.StatRank)*World_BP_Mod
					else
						world<<"[usr]'s wish fails because they are the guardian."
						usr<<"You cannot increase your power with the Magnitude_Spheres, because the Magnitude_Spheres use your power to increase the power of others, and your power cant increase your own power."
				if("Revive-All")
					world<<"[usr] wishes to revive everyone!"
					var/summon
					switch(input("Summon them to you?", "", text) in list ("Yes","No",))
						if("Yes") summon=1
					for(var/mob/M)
						if(M.dead)
							M.dead=0
							M.overlays-='Halo.dmi'
							sleep(10)
							if(summon) M.loc=locate(usr.x,(usr.y-2),usr.z)
				if("Immortality")
					if(!usr.immortal)
						usr.immortal=1
						world<<"[usr] wishes for immortality!"
						usr<<"You are now immortal."
					else
						usr.immortal=0
						world<<"[usr] wishes to be mortal!"
						usr<<"You are now mortal."
			wishes-=1
		view(9)<<"Shenron yells, 'YOUR WISH HAS BEEN GRANTED! TIL THE NEXT SUMMONING, FAREWELL!'"
		sleep(20)
		view(9)<<"The seven Magnitude_Spheres scatter in all directions across the Planet!"
		var/obj/B=new/obj/attack/blast
		B.loc=locate(xx,yy,zz)
		B.icon='16.dmi'
		B.icon_state="16"
		B.icon+=rgb(255,255,0)
		B.density=0
		B.Pow=20
		B.BP=500000
		walk(B,NORTH,1)
		var/obj/C=new/obj/attack/blast
		C.loc=locate(xx,yy,zz)
		C.icon='16.dmi'
		C.icon_state="16"
		C.icon+=rgb(255,255,0)
		C.density=0
		C.Pow=20
		C.BP=500000
		walk(C,NORTHEAST,1)
		var/obj/D=new/obj/attack/blast
		D.loc=locate(xx,yy,zz)
		D.icon='16.dmi'
		D.icon_state="16"
		D.icon+=rgb(255,255,0)
		D.density=0
		D.Pow=20
		D.BP=500000
		walk(D,EAST,1)
		var/obj/F=new/obj/attack/blast
		F.loc=locate(xx,yy,zz)
		F.icon='16.dmi'
		F.icon_state="16"
		F.icon+=rgb(255,255,0)
		F.density=0
		F.Pow=20
		F.BP=500000
		walk(F,SOUTHEAST,1)
		var/obj/G=new/obj/attack/blast
		G.loc=locate(xx,yy,zz)
		G.icon='16.dmi'
		G.icon_state="16"
		G.icon+=rgb(255,255,0)
		G.density=0
		G.Pow=20
		G.BP=500000
		walk(G,SOUTH,1)
		var/obj/I=new/obj/attack/blast
		I.loc=locate(xx,yy,zz)
		I.icon='16.dmi'
		I.icon_state="16"
		I.icon+=rgb(255,255,0)
		I.density=0
		I.Pow=20
		I.BP=500000
		walk(I,SOUTHWEST,1)
		var/obj/J=new/obj/attack/blast
		J.loc=locate(xx,yy,zz)
		J.icon='16.dmi'
		J.icon_state="16"
		J.icon+=rgb(255,255,0)
		J.density=0
		J.Pow=20
		J.BP=500000
		walk(J,WEST,1)
		var/obj/K=new/obj/attack/blast
		K.loc=locate(xx,yy,zz)
		K.icon='16.dmi'
		K.icon_state="16"
		K.icon+=rgb(255,255,0)
		K.density=0
		K.Pow=20
		K.BP=500000
		walk(K,NORTHWEST,1)
		for(var/obj/Shenron/S) del(S)
		for(var/obj/items/dbs/edbs/E)
			E.loc=locate(rand(1,300),rand(1,300),1)
			E.icon_state="inactive"
		usr.summoning=0
		eactive=0
		usr.hasshenron=0
		del(src)
obj/DB/NDB/verb/Summon_Porunga()
	set category="Other"
	set src in usr
	if(!usr.summoning&&!summoned)
		summoned=1
		usr.summoning=1
		world<<"<font color=yellow>[usr] summons the great dragon Porunga!"
		sleep(20)
		var/obj/A=new/obj/Porunga
		var/xx=usr.x
		var/yy=usr.y+2
		var/zz=usr.z
		A.loc=locate(xx,yy,zz)
		view(9)<<"The Great Dragon appears and asks [usr] for their 2 wishes."
		var/wishes=2
		while(wishes)
			switch(input("Make your wishes.", "", text) in list ("Power","Revive","Revive-All","Immortality",))
				if("Power")
					world<<"[usr] wishes for power!"
					if(Namekian_Elder!=usr.key) usr.RecordBP+=(GG*(GuardianPower/10)*usr.BPMod*usr.StatRank)*World_BP_Mod
					else
						world<<"[usr]'s wish fails because they are the guardian."
						usr<<"You cannot increase your power with the Magnitude_Spheres, because the Magnitude_Spheres use your power to increase the power of others, and your power cant increase your own power."
				if("Revive-All")
					world<<"[usr] wishes to revive everyone!"
					var/summon
					switch(input("Summon them to you?", "", text) in list ("Yes","No",))
						if("Yes") summon=1
					for(var/mob/M)
						if(M.dead)
							M.dead=0
							M.overlays-='Halo.dmi'
							sleep(10)
							if(summon) M.loc=locate(usr.x,(usr.y-2),usr.z)
				if("Immortality")
					if(!usr.immortal)
						usr.immortal=1
						world<<"[usr] wishes for immortality!"
						usr<<"You are now immortal."
					else
						usr.immortal=0
						world<<"[usr] wishes to be mortal!"
						usr<<"You are now mortal."
			wishes-=1
		view(9)<<"Porunga yells, 'YOUR WISH HAS BEEN GRANTED!' and suddenly vanishes..."
		sleep(20)
		view(9)<<"The seven Magnitude_Spheres scatter in all directions across the Planet!"
		var/obj/B=new/obj/attack/blast
		B.loc=locate(xx,yy,zz)
		B.icon='16.dmi'
		B.icon_state="16"
		B.icon+=rgb(255,125,0)
		B.density=0
		B.Pow=20
		B.BP=500000
		walk(B,NORTH,1)
		var/obj/C=new/obj/attack/blast
		C.loc=locate(xx,yy,zz)
		C.icon='16.dmi'
		C.icon_state="16"
		C.icon+=rgb(255,125,0)
		C.density=0
		C.Pow=20
		C.BP=500000
		walk(C,NORTHEAST,1)
		var/obj/D=new/obj/attack/blast
		D.loc=locate(xx,yy,zz)
		D.icon='16.dmi'
		D.icon_state="16"
		D.icon+=rgb(255,125,0)
		D.density=0
		D.Pow=20
		D.BP=500000
		walk(D,EAST,1)
		var/obj/F=new/obj/attack/blast
		F.loc=locate(xx,yy,zz)
		F.icon='16.dmi'
		F.icon_state="16"
		F.icon+=rgb(255,125,0)
		F.density=0
		F.Pow=20
		F.BP=500000
		walk(F,SOUTHEAST,1)
		var/obj/G=new/obj/attack/blast
		G.loc=locate(xx,yy,zz)
		G.icon='16.dmi'
		G.icon_state="16"
		G.icon+=rgb(255,125,0)
		G.density=0
		G.Pow=20
		G.BP=500000
		walk(G,SOUTH,1)
		var/obj/I=new/obj/attack/blast
		I.loc=locate(xx,yy,zz)
		I.icon='16.dmi'
		I.icon_state="16"
		I.icon+=rgb(255,125,0)
		I.density=0
		I.Pow=20
		I.BP=500000
		walk(I,SOUTHWEST,1)
		var/obj/J=new/obj/attack/blast
		J.loc=locate(xx,yy,zz)
		J.icon='16.dmi'
		J.icon_state="16"
		J.icon+=rgb(255,125,0)
		J.density=0
		J.Pow=20
		J.BP=500000
		walk(J,WEST,1)
		var/obj/K=new/obj/attack/blast
		K.loc=locate(xx,yy,zz)
		K.icon='16.dmi'
		K.icon_state="16"
		K.icon+=rgb(255,125,0)
		K.density=0
		K.Pow=20
		K.BP=500000
		walk(K,NORTHWEST,1)
		for(var/obj/Porunga/P) del(P)
		for(var/obj/items/dbs/ndbs/N)
			N.loc=locate(rand(1,300),rand(1,300),2)
			N.icon_state="inactive"
		usr.summoning=0
		nactive=0
		usr.hasporunga=0
		del(src)
var
	eMagnitude_Spheres
	eactive=1
	nMagnitude_Spheres
	nactive=1
	dbtimer=0 //Cleaner adds 1 to this each time til it reaches 2 hours.
obj/var/ostate //original icon state
obj/items/dbs/edbs/edb1
	icon='Dragonballs.dmi'
	icon_state="1"
	SaveItem=1
	ostate="1"
obj/items/dbs/edbs/edb2
	icon='Dragonballs.dmi'
	icon_state="2"
	ostate="2"
	SaveItem=1
	pixel_y=3
obj/items/dbs/edbs/edb3
	icon='Dragonballs.dmi'
	icon_state="3"
	ostate="3"
	SaveItem=1
	pixel_y=-3
obj/items/dbs/edbs/edb4
	icon='Dragonballs.dmi'
	icon_state="4"
	ostate="4"
	SaveItem=1
	pixel_x=3
obj/items/dbs/edbs/edb5
	icon='Dragonballs.dmi'
	icon_state="5"
	ostate="5"
	SaveItem=1
	pixel_x=-3
obj/items/dbs/edbs/edb6
	icon='Dragonballs.dmi'
	icon_state="6"
	ostate="6"
	SaveItem=1
	pixel_x=3
	pixel_y=3
obj/items/dbs/edbs/edb7
	icon='Dragonballs.dmi'
	icon_state="7"
	ostate="7"
	SaveItem=1
	pixel_x=-3
	pixel_y=-3
obj/items/dbs/ndbs/ndb1
	icon='dragonball.dmi'
	icon_state="1"
	SaveItem=1
	ostate="1"
obj/items/dbs/ndbs/ndb2
	icon='dragonball.dmi'
	icon_state="2"
	SaveItem=1
	ostate="2"
	pixel_y=3
obj/items/dbs/ndbs/ndb3
	icon='dragonball.dmi'
	icon_state="3"
	SaveItem=1
	ostate="3"
	pixel_y=-3
obj/items/dbs/ndbs/ndb4
	icon='dragonball.dmi'
	icon_state="4"
	SaveItem=1
	ostate="4"
	pixel_x=3
obj/items/dbs/ndbs/ndb5
	icon='dragonball.dmi'
	icon_state="5"
	SaveItem=1
	ostate="5"
	pixel_x=-3
obj/items/dbs/ndbs/ndb6
	icon='dragonball.dmi'
	icon_state="6"
	SaveItem=1
	ostate="6"
	pixel_x=3
	pixel_y=3
obj/items/dbs/ndbs/ndb7
	icon='dragonball.dmi'
	icon_state="7"
	SaveItem=1
	ostate="7"
	pixel_x=-3
	pixel_y=-3