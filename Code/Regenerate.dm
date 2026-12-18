mob/var
	regen=0
	tmp/healing=0
	healskill=1
	healmod=1
obj/Heal/verb/Heal(mob/M in oview(1))
	set category="Skills"
	if(!usr.healing && usr.Ki>=(usr.MaxKi/usr.healskill))
		usr.healing=1
		oview(usr)<<"[usr] heals [M]."
		usr<<"You heal [M]."
		M.Un_KO()
		M.HP=100
		M.Ki=M.MaxKi
		usr.HP-=30
		usr.Ki-=(usr.MaxKi/usr.healskill)
		usr.healskill+=(0.1*usr.healmod)
		sleep(50)
		usr.healing=0
obj/Regenerate/verb/Regenerate()
	set category="Skills"
	if(!usr.regen)
		usr.regen=1
		usr<<"You start to regenerate"
	else
		usr.regen=0
		usr<<"You stop regenerating"
mob/var
	UP=0
	UPMod=1
obj/Unlock_Potential/verb/Unlock_Potential()
	set category="Skills"
	var/mob/M=input("Who?","") as null|mob in view(1)
	if(M) switch(input(M,"[usr] wants to unlock your hidden powers. Do you want to do this?", "",text) in list("No","Yes"))
		if("Yes")
			if(!M.UP)
				usr<<"You use Unlock Potential on [M]."
				M.UP=1
				var/boost=100000*M.BPMod*M.UPMod*M.StatRank
				if(boost>M.RecordBP*5) boost=M.RecordBP*5
				M.RecordBP+=boost
				M.RecordBP+=500*M.UPMod
				M.Pow+=(500*M.PowMod)
				M.MaxKi+=200*M.KiMod
				M.kimanip+=10
				M.flightskill+=(20*M.flightmod)
				M.haszanzo=1
				M.zanzoskill+=(20*M.zanzomod)
				M.MaxBPpcnt+=(50*M.KiRegen)
				M.GravMastered+=50*M.GravMod
				M.DeclineAge+=10

			else usr<<"[M]'s potential is already unlocked."
			return
		if("No") usr<<"[M] declined your offer."