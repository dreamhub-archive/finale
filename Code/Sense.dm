obj/Sense2/verb/Sense_Planet()
	set category="Skills"
	var/approved
	for(var/mob/M) if(M.client&&M.key!=usr.key&&M.BP>=10000&&M.z==usr.z)
		for(var/obj/Contact/A in usr.contents) if(A.name=="[M.name] ([M.key])") approved=1
		if(usr.Race=="Cyborg"|usr.Race=="Reibi"|usr.Race=="Android"|usr.Race=="Cyborg"|usr.Race=="Meta")
			if(approved) usr<<"<br>[M.name]([M.Race])([M.x],[M.y]): BP [num2text(round(M.BP),20)]"
			else usr<<"<br>([M.Race])([M.x],[M.y]): BP [num2text(round(M.BP),20)]"
		else if(approved) usr<<"<br>[M.name]([M.Race])([M.x],[M.y]): [round(((M.BP+1)/(usr.BP+1))*100)]% your power."
		else if((((M.BP+1)/(usr.BP+1))*100)>500) usr<<"<br>([M.Race])([M.x],[M.y]): Power beyond your comprehension."
		else usr<<"<br>([M.Race])([M.x],[M.y]): [round((M.BP/usr.BP)*100)]% your power."
obj/Sense3/verb/Sense_Galaxy()
	set category="Skills"
	var/approved
	for(var/mob/M) if(M.Player&&M.key!=usr.key&&M.BP>=5000000)
		for(var/obj/Contact/A in usr.contents) if(A.name=="[M.name] ([M.key])") approved=1
		if(usr.Race=="Cyborg"|usr.Race=="Reibi"|usr.Race=="Android"|usr.Race=="Cyborg"|usr.Race=="Meta")
			if(approved) usr<<"You detect [M.name] ([M.Race]) at (z[M.z])"
			else usr<<"You detect Unknown ([M.Race]) at (z[M.z])"
		else if(approved) usr<<"You sense [M.name] ([M.Race]) at (z[M.z])"
		else usr<<"You sense someone ([M.Race]) at (z[M.z])"
mob/var
	Advantage
	Disadvantage
mob/proc/Senseproc()
	Advantage=max(Defense,Offense,Res,End,Spd,Pow,Str)
	if(Advantage==Defense) Advantage="Defense"
	if(Advantage==Offense) Advantage="Offense"
	if(Advantage==Res) Advantage="Resistance"
	if(Advantage==End) Advantage="Endurance"
	if(Advantage==Spd) Advantage="Speed"
	if(Advantage==Pow) Advantage="Force"
	if(Advantage==Str) Advantage="Strength"

	Disadvantage=min(Defense,Offense,Res,End,Spd,Pow,Str)
	if(Disadvantage==Defense) Disadvantage="Defense"
	if(Disadvantage==Offense) Disadvantage="Offense"
	if(Disadvantage==Res) Disadvantage="Resistance"
	if(Disadvantage==End) Disadvantage="Endurance"
	if(Disadvantage==Spd) Disadvantage="Speed"
	if(Disadvantage==Pow) Disadvantage="Force"
	if(Disadvantage==Str) Disadvantage="Strength"
obj/Sense/verb/Sense(mob/M in view(usr))
	set category="Skills"
	M.Senseproc()
	var/range=(2000/(usr.Offense+usr.Defense)) //Sensing accuracy. By the time you get sense, it ranges by +/- 20
	if(range<1) range=0 //Perfection of accurate sensing.
	usr<<"<br>"
	if(usr.Race=="Cyborg"|usr.Race=="Reibi"|usr.Race=="Android"|usr.Race=="Cyborg"|usr.Race=="Meta")
		usr<<"Battle Power, [num2text(round(M.BP),20)]"
		if(M.Race=="Cyborg"|M.Race=="Android") usr<<"Class [M.techrate] [M.Race]"
	else if(M.Race=="Cyborg"|M.Race=="Reibi"|M.Race=="Android"|M.Race=="Meta") usr<<"You cant sense any energy from [M]..."
	else if((((M.BP+1)/(usr.BP+1))*100)>500) usr<<"[M] is more than 500% your power."
	else usr<<"[M] is around [round((((M.BP+1)/(usr.BP+1))*100)+rand((0-range),range))]% your power."
	usr<<"[M.Emotion], [round(M.Age)] year old [M.BodyType] [M.Race]"
	usr<<"<br>"
	if(usr.Defense*usr.KiMod>300) usr<<"Advantage is [M.Advantage]"
	if(usr.Offense*usr.KiMod>300) usr<<"Disadvantage is [M.Disadvantage]"
	usr<<"<br>"
	if(usr.Offense*usr.KiMod>1000)
		var/damage=round((100-M.HP)+rand((0-range),range))
		usr<<"[damage]% damaged."
	if(usr.Defense*usr.KiMod>1000)
		var/energy=round(((M.Ki*100)/M.MaxKi)+rand((0-range),range))
		usr<<"[energy]% energy."
	usr<<"<br>"
	if(usr.thirdeye|usr.snj|usr.Race=="Kanassa-Jin"|usr.Race=="Alien"|usr.Race=="Konatsu-Jin"|usr.Race=="Immecka-Jin")
		usr<<"Decline at age [round(M.DeclineAge)]"
		usr<<"True age is [round(M.SAge)]"
		usr<<"Body is at [round(M.Body*4)]% of its full potential"
		usr<<"Ki manipulation is [round(M.kimanip)]"
		if(M.ShinkenMastery>1) usr<<"Mastered Shinken times [round(M.ShinkenMastery)]"
		usr<<"Mastered [round(M.GravMastered)]x gravity"
		usr<<"[M]'s anger is +[round(M.MaxAnger-100)]%"
		if(showstats)
			usr<<"[M] has [round(M.MaxKi)] Max Energy."
			usr<<"[M] has [round(M.Str)] Strength"
			usr<<"[M] has [round(M.End)] Endurance"
			usr<<"[M] has [round(M.Pow)] Force"
			usr<<"[M] has [round(M.Res)] Resistance"
			usr<<"[M] has [round(M.Spd)] Speed"
			usr<<"[M] has [round(M.Offense)] Offense"
			usr<<"[M] has [round(M.Defense)] Defense"
			usr<<"[M] has [round(M.HPRegen,0.1)]x Health Regeneration Rate"
			usr<<"[M] has [round(M.KiRegen,0.1)]x Energy Recovery Rate"
		else
			usr<<"[M] has [round(M.strpcnt)]% Strength"
			usr<<"[M] has [round(M.endpcnt)]% Endurance"
			usr<<"[M] has [round(M.powpcnt)]% Force"
			usr<<"[M] has [round(M.respcnt)]% Resistance"
			usr<<"[M] has [round(M.spdpcnt)]% Speed"
			usr<<"[M] has [round(M.offpcnt)]% Offense"
			usr<<"[M] has [round(M.defpcnt)]% Defense"
			usr<<"[M] has [round(M.HPRegen,0.1)]x Health Regeneration Rate"
			usr<<"[M] has [round(M.KiRegen,0.1)]x Energy Recovery Rate"