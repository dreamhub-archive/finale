mob/var/tmp/goingssj4
mob/var
	powerup=0
	powerdown=0
	hidepower=0
	AURA='Aura Normal.dmi'
	ssj4aura
	Over
obj/Power_Control
	verb/Power_Up()
		set category="Skills"
		if(!usr.ShinkenBP&&!usr.KO)
			if(usr.powerup==2)
				if(usr.Race=="Space Pirate (Bojack)"||usr.Race=="Half-Breed"&&usr.SPType)
					if(usr.hastrans)
						if(!usr.ismystic&&!usr.ismajin)
							if(usr.ssj==1&&usr.BP>=usr.ssj2at)
								if(usr.hastrans2&&usr.BP>=usr.ssj2at)
									usr.True_Full_Power()
								else if(usr.Emotion=="Very Angry"&&usr.BP>=usr.ssj2at)
									usr.ssj2at*=0.5
									usr.True_Full_Power()
					if(!usr.hastrans&&usr.BP>=usr.ssjat)
						usr.Full_Power()
				if(usr.Race=="Space Pirate"|usr.Race=="Space Pirate (Bojack)"||usr.Race=="Half-Breed"&&usr.SPType)
					if(!usr.ssj&&usr.hastrans&&usr.BP>=usr.ssjat)
						usr.Full_Power()
			if(usr.powerup==2)
				if(usr.Race=="1/16th Saiyan"|usr.Race=="Saiyan"|usr.Race=="Half-Saiyan"||usr.Race=="Half-Breed"&&usr.SaiyanType)
					if(usr.Class!="Legendary")
						if(!usr.ismystic&&!usr.ismajin)
							//SUPER Saiyan 3
							if(usr.ssj==2&&usr.BP>=usr.ssj3at)
								if(usr.ssj3able)
									usr.SSj3()
							//SUPER Saiyan 2
							if(usr.Class!="Elite"&&usr.ssj==1&&usr.BP>=usr.ssj2at||usr.Class=="Elite"&&usr.ssj==1&&usr.ultrassj&&usr.BP>=usr.ssj2at)
								if(usr.hasssj2&&usr.BP>=usr.ssj2at)
									usr.SSj2()
							//ULTRA SUPER Saiyan
							if(usr.Class=="Elite"&&usr.ssj==1&&!usr.ultrassj&&usr.BP>=usr.ultrassjat)
								if(usr.hasussj&&usr.BP>=usr.ultrassjat)
									usr.Ultra_SSj()
							//SUPER Saiyan 1
							if(!usr.ssj&&usr.BP>=usr.ssjat)
								if(usr.hasssj&&usr.BP>=usr.ssjat)
									usr.SSj()
			if(usr.powerup==2)
				if(usr.Class=="Legendary"||usr.Race=="Half-Breed"&&usr.LSSJType)
					if(!usr.ismystic&&!usr.ismajin)
						// LSSJ
						if(usr.lssj==2&&usr.BP>=usr.lssjat)
							if(usr.hasssj&&usr.BP>=usr.lssjat)
								usr.LSSj()
						// Unrestrained SSJ
						if(usr.lssj==1&&usr.BP>=usr.unrestssjat)
							if(usr.hasssj&&usr.BP>=usr.unrestssjat)
								usr.Unrestrained_SSj()
						// restrained SSJ
						if(!usr.lssj&&usr.BP>=usr.restssjat)
							if(usr.hasssj&&usr.BP>=usr.restssjat)
								usr.Restrained_SSj()
						else if(usr.Emotion=="Very Angry"&&usr.BP>=usr.restssjat)
							usr.Restrained_SSj()
							usr.restssjat*=0.5
			if(usr.powerup==2)
				usr.Changeling_Forms()
				usr.Cell4()
				usr.SNj()
				usr.Alien_Trans_1()
				usr.Alien_Trans_2()
			if(usr.powerup==1)
				usr.powerup=2
				usr<<"You begin powering up faster."
			if(!usr.powerup&&!usr.powerdown&&!usr.hidepower)
				usr.powerup=1
				usr<<"You begin powering up."
				if(usr.Class=="Legendary") overlays+='Sparks LSSj.dmi'
				if(!usr.ssj)
					if(!usr.Over) usr.underlays+=usr.AURA
					else usr.overlays+=usr.AURA
				if(usr.ssj)
					if(usr.Race=="Mutant Saiyan") usr.underlays+='Mutant Aura.dmi'
					else
						if(usr.ssj==4) usr.underlays+=usr.ssj4aura
						if(usr.ssj==3) usr.underlays+='Aura SSj3.dmi'
						if(usr.ssj==2) usr.overlays+='SSj Aura.dmi'
						else if(usr.ssj==1)
							if(usr.ssjdrain>=300&&!usr.expandlevel)
								if(!usr.Over) usr.underlays+=usr.AURA
								else usr.overlays+=usr.AURA
							else usr.overlays+='SSj Aura.dmi'
				if(usr.snj) usr.overlays+='SNj Elec.dmi'
			if(usr.powerdown&&!usr.powerup||usr.hidepower&&!usr.powerdown&&!usr.powerup)
				usr<<"You stop powering down."
				if(!usr.Over) usr.underlays-=usr.AURA
				else usr.overlays-=usr.AURA
				usr.overlays-='SNj Elec.dmi'
				usr.powerdown=0
				usr.hidepower=0
	verb/Power_Down()
		set category="Skills"
		if(!usr.ShinkenBP)
			if(usr.powerdown)
				spawn usr.Revert()
				spawn usr.ExpandRevert()
			if(!usr.powerdown&&!usr.powerup&&!usr.hidepower)
				usr.powerdown=1
				if(!usr.Over) usr.underlays-=usr.AURA
				else usr.overlays-=usr.AURA
				usr.overlays-='SNj Elec.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.underlays-='Aura SSj3.dmi'
				usr.underlays-=usr.ssj4aura
				usr.underlays-='Mutant Aura.dmi'
				usr<<"You begin powering down."
			if(usr.powerup==1)
				usr.powerup=0
				if(!usr.Over) usr.underlays-=usr.AURA
				else usr.overlays-=usr.AURA
				usr.overlays-='SNj Elec.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.underlays-='Aura SSj3.dmi'
				usr.underlays-=usr.ssj4aura
				usr.underlays-='Mutant Aura.dmi'
				usr<<"You stop powering up."
				usr.overlays-='Sparks LSSj.dmi'
			if(usr.powerup==2)
				usr.powerup=1
				usr<<"You slow your powering up."
	verb/Hide_Power()
		set category="Skills"
		if(!usr.ShinkenBP)
			if(usr.powerdown)
				spawn usr.Revert()
				spawn usr.ExpandRevert()
				usr.powerdown=0
			if(!usr.hidepower&&!usr.powerup&&!usr.powerdown)
				usr.hidepower=1
				if(!usr.Over) usr.underlays-=usr.AURA
				else usr.overlays-=usr.AURA
				usr.overlays-='SNj Elec.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.underlays-='Aura SSj3.dmi'
				usr.underlays-=usr.ssj4aura
				usr.underlays-='Mutant Aura.dmi'
				usr<<"You hide your power."
			if(usr.powerup==1)
				usr.powerup=0
				if(!usr.Over) usr.underlays-=usr.AURA
				else usr.overlays-=usr.AURA
				usr.overlays-='SNj Elec.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.overlays-='SSj Aura.dmi'
				usr.underlays-='Aura SSj3.dmi'
				usr.underlays-=usr.ssj4aura
				usr.underlays-='Mutant Aura.dmi'
				usr<<"You stop powering up."
				usr.overlays-='Sparks LSSj.dmi'
			if(usr.powerup==2)
				usr.powerup=1
				usr<<"You slow your powering up"
mob/proc
	powerdownforkbattack()
		if(powerup)
			powerup=0
			if(!Over) underlays-=AURA
			else overlays-=AURA
			overlays-='SNj Elec.dmi'
			overlays-='SSj Aura.dmi'
			overlays-='SSj Aura.dmi'
			overlays-='SSj Aura.dmi'
			underlays-='Aura SSj3.dmi'
			underlays-=ssj4aura
			underlays-='Mutant Aura.dmi'
			src<<"You stop powering up."
	Increase_Powerup() if(BPpcnt>110) MaxKi+=0.001*KiMod*timemult