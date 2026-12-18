mob/var/OBPMod=1
mob/var/KeepsBody //If this is 1 you keep your body when dead.
mob/Rank/verb/Keep_Body(mob/M in view(src))
	set category="Rank"
	if(!M.KeepsBody)
		M.KeepsBody=1
		usr<<"You have made it so [M] will keep their body when they die."
	else
		M.KeepsBody=0
		usr<<"You have made it so [M] will not keep their body when they die."
mob/Rank/verb/Reincarnate(mob/M in oview(usr))
	set category="Rank"
	if(M.dead)
		switch(input(M,"[usr] has offered to help reincarnate you into another body and mind, this will purify your spirit and erase your memories, starting your life in the living world all over a. Do you want to do this?", "", text) in list ("Yes", "No",))
			if("Yes") spawn M.Reincarnation()
			if("No") view(M)<<"[M] declines being reincarnated."
	else usr<<"They are not dead..."
mob/OwnerAdmin/verb/Force_Reincarnate(mob/M in world)
	set category="Rank"
	if(M.dead)
		spawn M.Force_Reincarnation()
	else usr<<"They are not dead..."
var/tech
var/flyskill
var/zanskill
var/kkskill
var/healingskill
var/instantskill
var/manipulation
var/poweruppcnt
var/storedBP
var/strength
var/force
var/endurance
var/resistance
var/speed
var/offense
var/defense
var/energy
var/s
var/list/incarnatecontents=new/list
mob/var/Incarnate
mob/proc/Reincarnation()
	src<<"Dont log out, or youll lose everything."
	var/mob/A=new/mob
	A.Incarnate=1
	A.name=name
	tech=techskill
	flyskill=flightskill/flightmod
	zanskill=zanzoskill/zanzomod
	kkskill=ShinkenMastery/ShinkenMod
	healingskill=healskill/healmod
	instantskill=ITskill/ITMod
	manipulation=kimanip
	poweruppcnt=(MaxBPpcnt-100)/KiRegen
	storedBP=RecordBP/BPMod
	strength=Str/StrMod
	force=Pow/PowMod
	endurance=End/EndMod
	resistance=Res/ResMod
	speed=Spd/SpdMod
	offense=Offense/OffenseMod
	defense=Defense/DefenseMod
	energy=MaxKi/KiMod
	for(var/obj/KiAttacks/B in contents) incarnatecontents+=B
	A.key=key
mob/proc/Force_Reincarnation()
	src<<"Dont log out, or youll lose everything."
	var/mob/A=new/mob
	A.Incarnate=1
	A.name=name
	tech=techskill
	flyskill=flightskill/flightmod
	zanskill=zanzoskill/zanzomod
	kkskill=ShinkenMastery/ShinkenMod
	healingskill=healskill/healmod
	instantskill=ITskill/ITMod
	manipulation=kimanip
	poweruppcnt=(MaxBPpcnt-100)/KiRegen
	storedBP=RecordBP/BPMod
	strength=Str/StrMod
	force=Pow/PowMod
	endurance=End/EndMod
	resistance=Res/ResMod
	speed=Spd/SpdMod
	offense=Offense/OffenseMod
	defense=Defense/DefenseMod
	energy=MaxKi/KiMod
	for(var/obj/KiAttacks/B in contents) incarnatecontents+=B
	A.key=key
mob/proc/CheckIncarnate() if(Incarnate)
	Incarnate=0
	for(var/obj/A in incarnatecontents) contents+=A
	incarnatecontents=new/list
	flightskill=flyskill*flightmod
	techskill=tech
	zanzoskill=zanskill*zanzomod
	ShinkenMastery=kkskill*ShinkenMod
	healskill=healingskill*healmod
	ITskill=instantskill*ITMod
	kimanip=manipulation
	MaxBPpcnt=poweruppcnt*KiRegen
	RecordBP=storedBP/2
	Str=strength*StrMod
	Pow=force*PowMod
	End=endurance*EndMod
	Res=resistance*ResMod
	Spd=speed*SpdMod
	Offense=offense*OffenseMod
	Defense=defense*DefenseMod
	MaxKi=energy*KiMod

	Ki=MaxKi