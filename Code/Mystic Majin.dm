mob/var
	MajinMod=1.2
	MysticMod=1.3
	hasmajin
	hasmystic
	tmp/mysticing
	tmp/majining
	ismajin
	ismystic
	majinized=0 //how many People you have turned mystic/majin, max of 3.
	mystified=0
obj/Mystic/verb/Mystic()
	set category="Skills"
	if(!usr.mysticing)
		usr.mysticing=1
		if(usr.ssj==3)
			usr<<"<font color=teal>This cannot be used with Super Saiyan 3."
			usr.ismystic=0
		else if(!usr.ismystic)
			usr.ismystic=1
			usr.RecordBP*=usr.MysticMod
			usr.Base_BP*=usr.MysticMod
			usr.MaxBP*=usr.MysticMod
			usr.BP*=usr.MysticMod
			usr.BP_Unleechable=1
			usr.BPMod*=usr.MysticMod
			usr.HPRegen*=1.5
			usr.KiRegen*=5
			usr.kimanip+=10
			usr.MaxAnger*=0.5
			usr.overlays-='SSj Aura.dmi'
			usr.overlays-='Elec.dmi'
			usr.overlays-='Electric_Blue.dmi'
			usr.overlays-='Electric_Majin.dmi'
			usr.overlays+='Electric_Mystic.dmi'
			usr.overlays-=usr.ssjhair
			usr.overlays-=usr.ussjhair
			usr.overlays-=usr.ssjfphair
			usr.overlays-=usr.ssj2hair
			usr.overlays-=usr.ssj3hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays-=usr.hair
			usr.overlays+=usr.hair
		else
			usr<<"You stop using your Mystic power."
			usr.overlays-='Electric_Mystic.dmi'
			usr.ismystic=0
			usr.RecordBP/=usr.MysticMod
			usr.Base_BP/=usr.MysticMod
			usr.MaxBP/=usr.MysticMod
			usr.BP/=usr.MysticMod
			usr.BPMod/=usr.MysticMod
			usr.BP_Unleechable=1
			usr.MaxAnger*=2
			usr.HPRegen/=1.5
			usr.KiRegen/=5
			usr.kimanip-=3
			usr.Revert()
		sleep(20)
		usr.mysticing=0
obj/Majin/verb/Majin()
	set category="Skills"
	if(!usr.majining)
		usr.majining=1
		if(!usr.ismajin)
			usr.ismajin=1
			usr.RecordBP*=usr.MajinMod
			usr.BP_Unleechable=1
			usr.Base_BP*=usr.MajinMod
			usr.MaxBP*=usr.MajinMod
			usr.BP*=usr.MajinMod
			usr.BPMod*=usr.MajinMod
			usr.MaxAnger/=1.2
			usr.Str*=1.3
			usr.StrMod*=1.3
			usr.KiRegen*=0.5
			usr.overlays-='SSj Aura.dmi'
			usr.overlays-='Elec.dmi'
			usr.overlays-='Electric_Blue.dmi'
			usr.overlays+='Electric_Majin.dmi'
			usr.overlays-='Electric_Mystic.dmi'
		else
			usr.RecordBP/=usr.MajinMod
			usr.Base_BP/=usr.MajinMod
			usr.BP_Unleechable=0
			usr.MaxBP/=usr.MajinMod
			usr.BP/=usr.MajinMod
			usr.BPMod/=usr.MajinMod
			usr.MaxAnger*=1.2
			usr.Str/=1.3
			usr.StrMod/=1.3
			usr.KiRegen*=2
			usr<<"You stop using your Majin power."
			usr.overlays-='Electric_Majin.dmi'
			usr.ismajin=0
			usr.Revert()
		sleep(20)
		usr.majining=0
//ADMIN
mob/Admin3/verb/GiveMajin(mob/M in view(6))
	set category="Admin"
	M.hasmystic=0
	M.hasmajin=1
	for(var/obj/Mystic/O in M.contents) del(O)
	M.contents+=new/obj/Majin
mob/Admin3/verb/GiveMystic(mob/M in view(6))
	set category="Admin"
	M.hasmystic=1
	M.hasmajin=0
	for(var/obj/Majin/O in M.contents) del(O)
	M.contents+=new/obj/Mystic
mob/Admin3/verb/RemoveMajinMystic(mob/M in view(6))
	set category="Admin"
	M.Revert()
	M.hasmystic=0
	M.hasmajin=0
	M.ismajin=0
	M.ismystic=0
	for(var/obj/Majin/O in M.contents) del(O)
	for(var/obj/Mystic/A in M.contents) del(A)
//ADMIN
obj/Majinize/verb/Majinize(mob/M in view(1))
	set category="Admin"
	for(var/obj/Majin/A in M.contents)
		usr<<"They already have this."
		return
	if(usr.majinized<2)
		usr.majinized+=1
		usr<<"You have turned [usr.majinized] People into Majins, you can use this a max of <font color=red>2 times."
		M.hasmystic=0
		M.hasmajin=1
		for(var/obj/Mystic/O in M.contents) del(O)
		M.contents+=new/obj/Majin
	else usr<<"You cannot turn more than 2 People into Majins."
obj/Mystify/verb/Mystify(mob/M in view(1))
	set category="Admin"
	for(var/obj/Mystic/A in M.contents)
		usr<<"They already have this."
		return
	if(usr.mystified<2)
		usr.mystified+=1
		usr<<"You have turned [usr.mystified] People into Mystics, you can use this a max of <font color=red>2 times."
		M.hasmystic=1
		M.hasmajin=0
		for(var/obj/Majin/O in M.contents) del(O)
		M.contents+=new/obj/Mystic
	else usr<<"You cannot turn more than 2 People into Mystics."