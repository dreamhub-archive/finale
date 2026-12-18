proc/SaveYear()
	var/savefile/S=new("Year")
	S["Year"]<<Year
	if(!GENGAIN||GENGAIN==0||GENGAIN<=0)
		GENGAIN=(Year/10)
	S["GENGAIN"]<<GENGAIN
	if(World_BP_Cap_Setting=="Off"||World_BP_Cap_Setting=="On")
		World_BP_Cap_Setting=0
	S["CAPSETTING"]<<World_BP_Cap_Setting
	if(!World_Stat_Cap)
		World_Stat_Cap=50000
	S["STATCAP"]<<World_Stat_Cap
	if(!World_BP_Cap)
		World_BP_Cap=1000000
	S["CAP"]<<World_BP_Cap
	if(!EarthTax)
		EarthTax=1
	S["EarthBank"]<<EarthBank
	if(!VegetaTax)
		VegetaTax=1
	S["VegetaBank"]<<VegetaBank
	if(!EarthBank)
		EarthBank=1
	S["EarthTax"]<<EarthTax
	if(!VegetaBank)
		VegetaBank=1
	S["VegetaTax"]<<VegetaTax
	S["Noobs"]<<Noobs
	S["Speed"]<<Yearspeed
proc/LoadYear() if(fexists("Year"))
	var/savefile/S=new("Year")
	S["CAP"]>>World_BP_Cap
	S["CAPSETTING"]>>World_BP_Cap_Setting
	if(World_BP_Cap_Setting=="Off"||World_BP_Cap_Setting=="On")
		World_BP_Cap_Setting=0
	if(!World_BP_Cap)
		World_BP_Cap=1000000
	S["EarthBank"]>>EarthBank
	if(!EarthBank)
		EarthBank=1
	S["VegetaBank"]>>VegetaBank
	if(!VegetaBank)
		VegetaBank=1
	S["EarthTax"]>>EarthTax
	if(!EarthTax)
		EarthTax=1
	S["VegetaTax"]>>VegetaTax
	if(!VegetaTax)
		VegetaTax=1
	S["Speed"] >> Yearspeed
	S["Year"]>>Year
	S["Noobs"]>>Noobs
	World_BP_Mod=0.000175
	World_Stat_Mod=1
	S["GENGAIN"]>>GENGAIN
	if(!GENGAIN||GENGAIN==0||GENGAIN<=0)
		GENGAIN=(Year/10)
	S["STATCAP"]>>World_Stat_Cap
	if(!World_Stat_Cap)
		World_Stat_Cap=50000
var/Year=0.1
var/GENGAIN=0.01
var/World_BP_Mod=1
var/World_Stat_Mod=1
var/Yearspeed=1
mob/var/AgeDiv=1
mob/var/Halfie_Year=0
mob/var/taxpayment=0
mob/var/BirthYear=0
mob/var/Hunger=0
mob/var/Has_Breed=0
mob/var/LastYear=0 //The last year they were logged on to the server.
mob/var/DeclineMod=1
proc/Years()
	Year+=0.1
	GENGAIN=(Year/10)
	world<<"It is now month [round((Year-round(Year))*10)] of year [round(Year)]"
	for(var/mob/M) if(M.client)
		M.SAge=Year+4-M.BirthYear
		if(!M.dead) M.Age+=Year-M.LastYear
		M.LastYear=Year
		M.eating=0
		if(M.deposited_zenni<0)
			M.deposited_zenni+=100
		if(M.SAge>=15)
			M.deposited_zenni+=M.deposited_zenni/25
		if(M.SAge>=35)
			M.deposited_zenni+=M.deposited_zenni/10
		if(M.SAge<15)
			M.deposited_zenni+=M.deposited_zenni/50
		if(!M.RTaxExempt&&!M.ETaxExempt)
			if(M.z==3||M.z==22)
				if(M.zenni>=VegetaTax)
					M.taxpayment=M.zenni-VegetaTax
					M.zenni-=VegetaTax
					VegetaBank+=M.taxpayment
				else
					M.taxpayment=M.zenni
					M.zenni=0
					VegetaBank+=M.taxpayment
			if(M.z==1||M.z==23)
				if(M.zenni>=EarthTax)
					M.taxpayment=M.zenni-EarthTax
					M.zenni-=EarthTax
					EarthBank+=M.taxpayment
				else
					M.taxpayment=M.zenni
					M.zenni=0
					EarthBank+=M.taxpayment
		if(!M.Has_Breed&&M.Age>=16)
			M.Has_Breed=1
			if(M.Race!="Ancient Ramek"|M.Race!="Namekian"|M.Race!="New Ramek")
				M.contents+=new/obj/Mate1
			else
				M.contents+=new/obj/Mate2
		if(M.Age<=M.InclineAge)
			M.Body=M.Age
			M.AgeStatus="Young"
		else if(M.Age>=M.DeclineAge)
			M.AgeStatus="Old"
		else M.AgeStatus="Adult"
		if(M.immortal) M.Body=25
		if(!M.immortal&&!M.dead&&M.Created)
			if(M.Age>=25&&M.Age<M.DeclineAge) M.Body=25
			else if(M.Age>=M.DeclineAge&&!M.dead)
				M.Body=25-((M.Age-M.DeclineAge)*0.5*M.DeclineMod)
				M.AgeDiv+=1
			if(M.Body<0.1)
				view(M)<<"[M] dies from old age."
				M.EnteredHBTC=0
				M.buudead=1
				M.Death()
				M.buudead=0
				M.sacredwater=0
				M.might=0
				M.yemmas=0
				M.majinized=0
				M.mystified=0
				M.Nfuse=0
				M.UP=0
				M.Age=4
				M.Body=4
		M.GreyHair()
		sleep(1)
	if(Yearspeed==0||!Yearspeed)
		Yearspeed=1
	spawn(36000/Yearspeed)
	Years()
mob/proc/AgeCheck()
	src<<"It is now month [round((Year-round(Year))*10)] of year [round(Year)]"
	SAge=Year+4-BirthYear
	if(!dead) Age+=Year-LastYear
	LastYear=Year
	if(Age<=InclineAge)
		Body=Age
		AgeStatus="Young"
	else if(Age>=DeclineAge) AgeStatus="Old"
	else AgeStatus="Adult"
	if(!immortal&&!dead)
		if(Age>=25&&Age<DeclineAge) Body=25
		else if(Age>=DeclineAge&&!dead) Body=25-(Age-DeclineAge)
		if(Body<0.1)
			view(src)<<"[src] dies from old age."
			hairchanges=0
			EnteredHBTC=0
			buudead=1
			Death()
			buudead=0
			sacredwater=0
			might=0
			yemmas=0
			majinized=0
			mystified=0
			Nfuse=0
			UP=0
			Age=4
			Body=4
mob/var/hairchanges=0
mob/proc/GreyHair() if(hair&&Age>=DeclineAge)
	while(hairchanges<round(Age)-round(DeclineAge))
		hairchanges+=1
		HairR+=4
		HairG+=4
		HairB+=4
		overlays-=hair
		hair+=rgb(4,4,4)
		overlays+=hair
		sleep(1)