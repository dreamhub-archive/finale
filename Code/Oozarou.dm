obj/ApeshitSetting/verb/ApeshitSetting()
	set category="Other"
	if(!usr.Osetting)
		usr.Osetting=1
		usr<<"You decide that if the moon is out, you will look at it."
	else
		usr.Osetting=0
		usr<<"You decide that if the moon is out, you will -not- look at it."
mob
	var
		storedicon
		list/storedoverlays=new/list
		list/storedunderlays=new/list
		Omult=10
		Ochance=2000
		Osetting=1 //1 for enabled, 0 else
		Apeshitskill=0 //once this reaches 10 you can talk in Apeshit.
		golden
	proc
		GoldenApeshit()
			if(Race=="Saiyan"&&hasssj)
				if(!Apeshit&&Tail&&!KO)
					if(ssj) Revert()
					src<<"You look at the moon and turn into a giant monkey!"
					Apeshit=1
					storedicon=icon
					storedoverlays.Remove(overlays)
					storedunderlays.Remove(underlays)
					storedoverlays.Add(overlays)
					storedunderlays.Add(underlays)
					overlays.Remove(overlays)
					underlays.Remove(underlays)
					icon='Oozarou Gold.dmi'
					RecordBP*=Omult
					Str*=8
					BP_Unleechable=1
					StrMod*=8
					refire*=2
					Spd*=0.25
					SpdMod*=0.25
					train=0
					med=0
					move=1
					golden=1
					Mob_AI()
					spawn(1800)
					Apeshit_Revert()
		Apeshit()
			if(Race=="Saiyan"|Race=="Half-Saiyan"|Race=="Mutant Saiyan")
				if(!Apeshit&&Tail&&!KO)
					if(!ssj)
						src<<"You look at the moon and turn into a giant monkey!"
						Apeshit=1
						storedicon=icon
						storedoverlays.Remove(overlays)
						storedunderlays.Remove(underlays)
						storedoverlays.Add(overlays)
						storedunderlays.Add(underlays)
						overlays.Remove(overlays)
						underlays.Remove(underlays)
						var/icon/I='Oozarou Reg.dmi'
						I-=rgb(100,100,100)
						I+=rgb(HairR,HairG,HairB)
						icon=I
						BP_Unleechable=1
						RecordBP*=Omult
						Str*=8
						StrMod*=8
						refire*=2
						Spd*=0.25
						SpdMod*=0.25
						train=0
						med=0
						move=1
						Mob_AI()
						spawn(3000)
						Apeshit_Revert()
					else src<<"The moon comes out, it doesnt seem to have any affect on you as a Super Saiyan..."
		Apeshit_Revert()
			if(Apeshit)
				src<<"<font color=yellow>You come to your senses and return to your normal form."
				Apeshit=0
				icon=storedicon
				overlays.Remove(overlays)
				overlays.Add(storedoverlays)
				storedoverlays.Remove(storedoverlays)
				storedunderlays.Remove(storedunderlays)
				RecordBP/=Omult
				BP_Unleechable=0
				Str/=8
				StrMod/=8
				refire/=2
				Spd*=4
				SpdMod*=4
				hair=hair
				overlays-=hair
				overlays+=hair
				golden=0
				if(elite) Apeshitskill+=1
				if(Tail) Tail_Grow()
				else
					overlays-='Tail.dmi'
					underlays-='Tail.dmi'