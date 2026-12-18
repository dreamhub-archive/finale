mob/var
	canbigform
	bigform
	bigformchance=1
	list/bigformoverlays=new/list
	cangivepower
	givepowerchance=1
	gavepower
	tmp/bigforming
mob/Click()
	if(usr!=src&&usr.cangivepower&&!usr.KO&&!gavepower) for(var/mob/M in oview(1,usr)) if(M==src&&M.client)
		view(usr,12)<<"[usr] transfers all their energy to [src]!!"
		usr.gavepower=1
		if(usr.Race==Race)
			Ki+=usr.Ki
			HP+=usr.HP
			Senzu+=2
		else
			Ki+=usr.Ki*0.5
			HP+=usr.HP*0.5
			Senzu+=1
		spawn usr.KO()
	if(Race=="Saiyan") if(usr==src&&!goingssj4)
		goingssj4=1
		if(hasssj4&&!ssj&&!Apeshit) SSj4()
		spawn(10) goingssj4=0
	if(usr==src&&canbigform&&!bigforming)
		bigforming=1
		spawn(20) bigforming=0
		if(!bigform)
			bigform=1
			Str*=5
			StrMod*=5
			orefire*=2
			End*=4
			EndMod*=4
			Defense*=0.5
			DefenseMod*=0.5
			HPRegen*=0.5
			KiRegen*=0.5
			bigformoverlays.Remove(bigformoverlays)
			bigformoverlays.Add(overlays)
			overlays=new/list
			var/scale=64
			var/xtiles=(scale*0.03125)
			var/ytiles=xtiles
			var/disposition=48
			for(var/obj/O in bigformoverlays)
				var/icon/I=new(O.icon)
				I.Scale(scale,scale)
				while(ytiles>0)
					sleep(1)
					overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
					xtiles-=1
					if(!xtiles)
						ytiles-=1
						xtiles=(scale*0.03125)
			scale=64
			xtiles=(scale*0.03125)
			ytiles=xtiles
			disposition=48
			var/icon/I=new(icon)
			I.Scale(scale,scale)
			while(ytiles>0)
				sleep(1)
				overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
				xtiles-=1
				if(!xtiles)
					ytiles-=1
					xtiles=(scale*0.03125)
			icon=null
		else
			bigform=0
			overlays.Remove(overlays)
			overlays.Add(bigformoverlays)
			icon=oicon
			Str*=0.2
			StrMod*=0.2
			orefire*=0.5
			End*=0.25
			EndMod*=0.25
			Defense*=2
			DefenseMod*=2
			HPRegen*=2
			KiRegen*=2