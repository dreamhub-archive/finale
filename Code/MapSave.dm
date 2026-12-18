mob/Admin3/verb/MassKO()
	set category="Admin"
	for(var/mob/A) if(A.client) spawn A.KO()
mob/Admin2/verb/ToggleMapSave()
	set category="Admin"
	if(!mapenabled)
		usr<<"On"
		mapenabled=1
	else
		usr<<"Off"
		mapenabled=0
var/mapenabled=1
var
	EarthDisabled=0
	VegetaDisabled=0
	RamekDisabled=0
	ArliaDisabled=0
	GetiDisabled=0
	AlienDisabled=0
	IcerDisabled=0
proc
	MapSave()
		if(mapenabled)
			var/amount=0
			fdel("MapSave")
			var/savefile/F=new("MapSave")
			var/list/L=new/list
			var/image/I=image(icon='Gravity Field.dmi',layer=MOB_LAYER+5)
			for(var/turf/build/A)
				A.overlays.Remove(I)
				L.Add(A)
				amount+=1
			for(var/turf/Special/A)
				A.overlays.Remove(I)
				L.Add(A)
				amount+=1
			F<<L
			world<<"Map Saved ([amount])"
	MapLoad()
		if(fexists("MapSave"))
			var/savefile/F=new("MapSave")
			var/list/L=new/list
			F>>L
		var/obj/Planets/A = new()
		var/obj/Planets/B = new()
		var/obj/Planets/C = new()
		var/obj/Planets/D = new()
		var/obj/Planets/E = new()
		var/obj/Planets/F = new()
		var/obj/Planets/G = new()
		A.name="Earth"
		A.icon_state="Earth"
		A.loc=locate(rand(1,100),rand(100,500),29)
		B.name="Vegeta"
		B.icon_state="Vegeta"
		B.loc=locate(rand(400,500),rand(400,500),26)
		C.name="Ramek"
		C.icon_state="Namek"
		C.loc=locate(rand(100,500),rand(501,901),29)
		D.name="Arlia"
		D.icon_state="Desert Planet"
		D.loc=locate(rand(400,500),rand(1,100),26)
		E.name="Geti Star"
		E.icon_state="New Vegeta"
		E.loc=locate(rand(200,300),rand(1,100),28)
		F.name="Arconia"
		F.icon_state="Arconia"
		F.loc=locate(rand(1,100),rand(300,500),27)
		G.name="Icer"
		G.icon_state="Changeling Planet"
		G.loc=locate(rand(200,300),rand(400,500),27)
		if(EarthDisabled)
			del(A)
		if(VegetaDisabled)
			del(B)
		if(RamekDisabled)
			del(C)
		if(ArliaDisabled)
			del(D)
		if(GetiDisabled)
			del(E)
		if(AlienDisabled)
			del(F)
		if(IcerDisabled)
			del(G)
		world<<"<font size=1>Map Loaded."

proc/SaveItems()
	var/foundobjects=0
	fdel("ItemSave")
	var/savefile/F=new("ItemSave")
	var/list/L=new/list
	for(var/obj/A)
		if(A.SaveItem&&A.x>=1)
			foundobjects+=1
			A.saved_x=A.x
			A.saved_y=A.y
			A.saved_z=A.z
			L.Add(A)
	F["SavedItems"]<<L
	world<<"<font size=1>Items saved ([foundobjects] items)"
proc/LoadItems()
	var/amount=0
	for(var/obj/A) if(A.x&&A.y&&A.z) del(A)
	if(fexists("ItemSave"))
		var/savefile/F=new("ItemSave")
		var/list/L=new/list
		F["SavedItems"]>>L
		for(var/obj/A in L)
			amount+=1
			A.loc=locate(A.saved_x,A.saved_y,A.saved_z)
	world<<"<font size=1>Items Loaded ([amount])."
obj/var
	saved_x=1
	saved_y=1
	saved_z=1
	savetype
	SaveItem=0
mob/var
	saved_x=1
	saved_y=1
	saved_z=1