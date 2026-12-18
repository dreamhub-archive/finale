mob/var
	absorbing=0
	absorbable=1
	absorbadd=0 //An amount added to your BP, equal to 50% of the absorbed person's BP...
	absorbmod=1 //percentage of bp obtained, 1=100%
mob/proc/absorbproc() //to make sure you cant be absorbed a for some time.
	absorbable=0
	spawn(3000)
	absorbable=1
obj/Soul_Absorb/verb/Absorb(mob/M in oview(1))
	set category="Skills"
	if(!usr.absorbing&&M.absorbable&&M.client&&!usr.KO)
		usr.absorbing=1
		if(M.KO&&!M.dead)
			if(M.Race=="Android") usr<<"You cant seem to find a soul in this one!"
			else
				if(usr.Race=="Demon")
					usr.techmod+=M.techmod/10
					usr.techskill+=M.techskill/10
				usr<<"You feel the evil within [M]'s soul, you reach reach in and absorb it!"
				M<<"You feel drained, as if the life has been sucked out of your body."
				oview(usr)<<"[usr]([usr.displaykey]) seems to suck the life straight out of [M]!"
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/4
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/5)
				usr.DeclineAge+=((M.DeclineAge-M.Age)/10)
				if(usr.absorbadd<(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))) usr.absorbadd+=usr.absorbmod*(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))
				spawn M.Death()
				spawn M.absorbproc()
		else usr<<"They must be knocked out, and must be alive, and must not have been already absorbed in the last 5 minutes."
		sleep(20)
		usr.absorbing=0
obj/Resonance_Absorb/verb/Absorb(mob/M in oview(1))
	set category="Skills"
	if(!usr.absorbing&&M.absorbable&&!usr.KO)
		usr.absorbing=1
		if(M.KO&&!M.dead)
			usr<<"You feel the rosanance of [M]'s soul, you slash into their chest and absorb it!"
			M<<"You are in extreme pain from [usr] slashing open your chest and absorbing your soul."
			oview(usr)<<"[usr]([usr.displaykey]) seems to suck the soul straight out of [M]!"
			if(usr.RecordBP<M.RecordBP)
				usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)*0.8
			if(M.RecordBP<=usr.RecordBP)
				usr.RecordBP+=((M.RecordBP/M.BPMod)*0.75)
			usr.DeclineAge+=((M.DeclineAge-M.Age)/5)
			spawn M.Death()
			spawn M.absorbproc()
		else usr<<"They must be knocked out and must not have been already absorbed in the last 5 minutes."
		sleep(20)
		usr.absorbing=0
obj/Absorb_Android/verb/Absorb(mob/M in oview(1))
	set category="Skills"
	if(!usr.absorbing&&M.absorbable&&M.client&&!usr.KO)
		usr.absorbing=1
		if(M.KO&&!M.dead)
			if(M.Race=="Android"|M.Race=="Bio-Android") if(!M.dead)
				usr<<"You bust through [M]'s chest and rip the power cell straight out of them!"
				M<<"<font color=red>POWER SYSTEM FAILURE"
				oview(usr)<<"[usr]([usr.displaykey]) rips the power cell out of [M]!"
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/3
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/5)
				usr.absorbadd+=(((M.MaxBP/5+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))
				usr.Ki+=M.Ki
				if(usr.Ki>usr.MaxKi) usr.Ki=usr.MaxKi
				spawn M.Death()
				spawn M.absorbproc()
			else if(!M.dead)
				usr<<"You begin absorbing [M]'s energy"
				oview(usr)<<"[usr]([usr.displaykey]) begins draining [M] of their energy!"
				usr.overlays+='AbsorbSparks.dmi'
				M.overlays+='AbsorbSparks.dmi'
				var/action
				while(!action)
					sleep(5)
					action=1
					for(var/mob/A in oview(1)) if(A==M)
						action=0
						usr.Ki+=M.Ki*0.1
						M.Ki-=M.Ki*0.1
						usr.absorbadd+=(M.MaxBP/50)+M.absorbadd*(M.BPpcnt/100)*(M.Anger/100)
						if(M.Ki<M.MaxKi*0.1) spawn M.Death()
				usr.overlays-='AbsorbSparks.dmi'
				M.overlays-='AbsorbSparks.dmi'
				usr.MaxKi+=(10*M.KiMod)
				spawn M.absorbproc()
		else usr<<"They must be knocked out, and must be alive, and must not have been already absorbed in the last 5 minutes."
		sleep(20)
		usr.absorbing=0
mob/var/backupoverlays
obj/Buu_Absorb/verb/Absorb(mob/M in oview(1))
	set category="Skills"
	if(!usr.absorbing&&M.absorbable&&M.client&&!usr.KO)
		usr.absorbing=1
		if(M.KO&&!M.dead)
			if(M.Race=="Majin")
				usr<<"You absorb [M] and feel a massive boost in your power!"
				M<<"[usr]([usr.displaykey]) absorbs you!"
				M.buudead=1
				oview(usr)<<"[usr]([usr.displaykey]) absorbed [M]!"
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/2
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/4)
				if(usr.absorbadd<(((M.MaxBP/1+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))) usr.absorbadd+=(((M.MaxBP/1+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))
				spawn M.Death()
				M.buudead=0
				spawn M.absorbproc()
			else
				usr<<"You absorb [M]!"
				M<<"[usr]([usr.displaykey]) absorbs you!"
				oview(usr)<<"[usr]([usr.displaykey]) absorbed [M]!"
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/3
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/5)
				usr.Makkankoicon=M.Makkankoicon
				usr.overlays-=usr.overlays
				usr.overlays+=M.overlays
				if(usr.absorbadd<(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))) usr.absorbadd+=(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))
				spawn M.Death()
				spawn M.absorbproc()
		else usr<<"They must be knocked out, and must be alive, and must not have been absorbed already in the last 5 minutes."
	sleep(20)
	usr.absorbing=0
obj/Bio_Absorb/verb/Absorb(mob/M in oview(1))
	set category="Skills"
	if(M.client) if(M.client.computer_id==usr.client.computer_id)
		del(M)
		del(usr)
	if(!usr.absorbing&&M.absorbable&&M.client&&!usr.KO)
		usr.absorbing=1
		if(M.KO&&!M.dead)
			if(M.Race=="Cyborg"|M.Race=="Android")
				usr<<"You absorb [M]!"
				M<<"[usr]([usr.displaykey]) absorbs you!"
				M.buudead=1
				oview(usr)<<"[usr]([usr.displaykey]) absorbed [M]!"
				if(usr.absorbadd<(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))) usr.absorbadd+=(((M.MaxBP/2+M.absorbadd)*(M.BPpcnt/100))*(M.Anger/100))
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/3
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/5)
				if(!usr.cell2) //&&usr.Base_BP>=usr.cell2at)
					if(M.RecordBP*M.Body>=750000)
						usr.RecordBP*=usr.cell2mult
						usr.BPMod*=usr.cell2mult
						usr.cell2=1
						usr.icon='Bio Android 2.dmi'
						usr.oicon=usr.icon
				else if(!usr.cell3) //&&usr.Base_BP>=usr.cell3at)
					if(M.RecordBP*M.Body>=1500000)
						usr.RecordBP*=usr.cell3mult
						usr.BPMod*=usr.cell3mult
						usr.cell3=1
						usr.icon='Bio Android 3.dmi'
						usr.oicon=usr.icon
				spawn M.Death()
				M.buudead=0
				spawn M.absorbproc()
			else
				usr<<"You absorb [M]!"
				M<<"[usr]([usr.displaykey]) absorbs you!"
				oview(usr)<<"[usr]([usr.displaykey]) absorbed [M]!"
				if(usr.RecordBP<M.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)*usr.BPMod)/3
				if(M.RecordBP<=usr.RecordBP)
					usr.RecordBP+=((M.RecordBP/M.BPMod)/5)
				spawn M.Death()
				spawn M.absorbproc()
		else usr<<"They must be knocked out, and must be alive, and must not have been absorbed already in the last 5 minutes."
	sleep(20)
	usr.absorbing=0
	if(usr.icon=='Bio Android 3.dmi') del(src)