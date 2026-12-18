obj/Planet_Destroy/verb/Planet_Destroy()
	set name = "Supernova"
	set category="Skills"
	if(usr.Ki>=1000)
		usr.Ki-=1000
		switch(input("Destroy this Planet?","",text) in list("No","Yes"))
			if("Yes")
				var/zz=usr.z
				view(usr)<<"<font color=yellow>*[usr] begins focusing their energy on destroying the Planet!*"
				var/obj/attack/blast/A=new/obj/attack/blast
				A.icon='15.dmi'
				A.icon_state="15"
				A.density=1
				A.loc=locate(usr.x,usr.y+1,usr.z)
				sleep(300)
				flick('Zanzoken.dmi',usr)
				if(A)
					A.icon='16.dmi'
					A.icon_state="16"
					sleep(10)
					walk(A,SOUTH,3)
					spawn(30) if(A)
						var/obj/B=new/obj
						B.icon='Giant Hole.dmi'
						B.loc=A.loc
						del(A)
				spawn(300)
					for(var/turf/T in orange(40))
						if(prob(10)) sleep(1)
						T.overlays+='Lightning flash.dmi'
						T.layer=MOB_LAYER+1
						spawn(rand(50,100)) new/turf/Ground8(locate(T.x,T.y,T.z))
				spawn(600) for(var/mob/M) if(M.z==zz) M.Quake()
				spawn(600) for(var/turf/T in block(locate(1,1,zz),locate(world.maxx,world.maxy,zz)))
					if(prob(1)) sleep(1)
					if(prob(0.5)) new/obj/BigCrater(T)
					else if(prob(0.5))
						new/obj/Lightning(T)
						new/obj/Lightning(locate(T.x,T.y+1,zz))
						new/obj/Lightning(locate(T.x,T.y-1,zz))
					else if(prob(0.5))
						new/obj/Tornado(T)
						new/obj/Tornado(locate(T.x,T.y+1,zz))
						new/obj/Tornado(locate(T.x,T.y-1,zz))
					else if(prob(0.5)) new/obj/Explosion(T)
				spawn(1200) while(prob(90)) for(var/turf/T in block(locate(1,1,zz),locate(world.maxx,world.maxy,zz)))
					if(!istype(T,/turf/Special/Teleporter))
						if(prob(1)) sleep(1)
						if(prob(50)) new/turf/Water7(T)
						else if(prob(50)) new/turf/Ground8(T)
				spawn(12000) while(prob(90)) for(var/turf/T in block(locate(1,1,zz),locate(world.maxx,world.maxy,zz)))
					if(prob(1)) sleep(1)
					if(prob(70)) new/turf/Other/Stars(T)
				for(var/turf/T in block(locate(1,1,usr.z),locate(world.maxx,world.maxy,zz))) if(istype(T,/turf/Water7)) new/turf/Ground8(T)
				if(usr.z==1)
					EarthDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Earth")
							del(S)
				if(usr.z==3)
					VegetaDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Vegeta")
							del(S)
				if(usr.z==2)
					RamekDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Ramek")
							del(S)
				if(usr.z==21)
					ArliaDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Arlia")
							del(S)
				if(usr.z==19)
					GetiDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Geti Star")
							del(S)
				if(usr.z==5)
					AlienDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Arconia")
							del(S)
				if(usr.z==4)
					IcerDisabled=1
					for(var/obj/Planets/S in world)
						if(S.name=="Changeling Planet")
							del(S)
				spawn(3000) for(var/turf/Other/Stars/T) if(T.z==zz) new/turf/Ground8(T)
	else usr<<"You do not have enough energy."