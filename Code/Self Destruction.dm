obj/Self_Destruct
	var/tmp/using
	verb/Self_Destruct()
		set category="Skills"
		switch(input("Destroy yourself?","",text) in list("No","Yes"))
			if("Yes")
				if(!using)
					using=1
					usr.move=0
					range(40)<<"[usr] begins gathering all the energy around him into his body!"
					sleep(30)
					range(40)<<"The ground begins to shake fiercely around [usr]!"
					sleep(30)
					range(40)<<"A huge Explosion eminates from [usr] and surrounds the area!"
					for(var/turf/T in orange(40))
						if(prob(10)) sleep(1)
						T.overlays+='Lightning flash.dmi'
						T.layer=MOB_LAYER+1
						if(usr.z!=8) spawn(rand(50,100)) new/turf/Ground8(locate(T.x,T.y,T.z))
					for(var/mob/M in range(40)) if(M!=usr)
						var/SDPower=(((usr.Pow*usr.PowMod)+(usr.BP))*(rand(9,21)/10)+(usr.Ki))
						var/ResPower=((M.Res*M.ResMod)+(M.BP))+(M.Ki)
						var/Final=((((SDPower)/(ResPower))+(usr.BP/M.BP))+(usr.Ki/M.Ki))*rand(2,4)
						if(Final<10&&usr.BP>=M.BP*0.1)
							Final=10
						if(Final<20&&usr.BP>=M.BP*0.2)
							Final=20
						if(Final<30&&usr.BP>=M.BP*0.3)
							Final=30
						if(Final<40&&usr.BP>=M.BP*0.4)
							Final=40
						if(Final<50&&usr.BP>=M.BP*0.5)
							Final=50
						if(Final<60&&usr.BP>=M.BP*0.6)
							Final=60
						if(Final<70&&usr.BP>=M.BP*0.7)
							Final=70
						if(Final<80&&usr.BP>=M.BP*0.8)
							Final=80
						if(Final<90&&usr.BP>=M.BP*0.9)
							Final=90
						if(Final<100&&usr.BP>=M.BP)
							Final=100
						if(Final<110&&usr.BP>=M.BP*1.1)
							Final=110
						if(Final<150&&usr.BP>=M.BP*1.2)
							Final=150
						if(Final<200&&usr.BP>=M.BP*1.3)
							Final=200
						if(Final<250&&usr.BP>=M.BP*1.4)
							Final=250
						if(Final<300&&usr.BP>=M.BP*1.5)
							Final=300
						if(Final<350&&usr.BP>=M.BP*1.6)
							Final=350
						if(Final<400&&usr.BP>=M.BP*1.7)
							Final=400
						if(Final<450&&usr.BP>=M.BP*1.8)
							Final=450
						if(Final<500&&usr.BP>=M.BP*1.9)
							Final=500
						if(Final<1000&&usr.BP>=M.BP*2)
							Final=1000
						M.HP-=Final
						if(M.HP<=0)
							if(M.Race=="Majin"|M.Race=="Bio-Android")
								if(BP>=M.BP*10) M.buudead=1
								else M.buudead=0
							spawn M.Death()
							view(M)<<"[M] was killed by [usr]!"
					if(prob(40))
						if(usr.CanRegen&&!usr.DeathRegen&&usr.Race!="Majin"&&usr.Race!="Bio-Android")
							usr.buudead=1
						spawn usr.Death()
					usr.Ki=0
					usr.move=1
					using=0