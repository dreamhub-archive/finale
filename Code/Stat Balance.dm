mob/var
	pfocus="Balanced"
	sfocus="Balanced"
	mfocus="Balanced"
mob/verb
	FocusPhysical()
		set category="Other"
		var/Choice=alert(src,"Choose Option","","Strength","Endurance","Balanced")
		switch(Choice)
			if("Strength") usr.pfocus="Strength"
			if("Endurance") usr.pfocus="Endurance"
			if("Balanced") usr.pfocus="Balanced"
	FocusSpiritual()
		set category="Other"
		var/Choice=alert(src,"Choose Option","","Force","Resistance","Balanced")
		switch(Choice)
			if("Force") usr.sfocus="Force"
			if("Resistance") usr.sfocus="Resistance"
			if("Balanced") usr.sfocus="Balanced"
	FocusSkills()
		set category="Other"
		var/Choice=alert(src,"Choose Option","","Offense","Defense","Balanced")
		switch(Choice)
			if("Offense") usr.mfocus="Offense"
			if("Defense") usr.mfocus="Defense"
			if("Balanced") usr.mfocus="Balanced"
mob/Admin1
	verb
		Reward_RP(mob/M in world)
			set name = "Reward RP - Stat Points"
			set category = "Admin"
			var/REWARD=input("How much?","1 Stat Point = 1*Mod*Statrank*timemult*HBTCmod")as num
			if(REWARD<0||REWARD>10000)
				src<<"You cant do that!"
			else
				M.SkillPoints+=REWARD
				M<<"You have been rewarded [REWARD] Stat Points by [usr]! (1 Stat Point = 1 x Stat Rank)"
		Reward_RP2(mob/M in world)
			set name = "Reward RP - BP"
			set category = "Admin"
			var/REWARD=input("How much?","Multiply [M.RecordBP] x ??(Base BP = True Power x BP Mod")as num
			if(REWARD<0)
				src<<"You cant do that!"
			else
				M.RecordBP*=REWARD
				M<<"You have been rewarded [REWARD]x your BP by [usr]!"
		Reward_RP3(mob/M in world)
			set name = "Reward RP - Energy"
			set category = "Admin"
			var/REWARD=input("How much?","Multiply [M.MaxKi] x ??")as num
			if(REWARD<0)
				src<<"You cant do that!"
			else
				M.MaxKi*=REWARD
				M<<"You have been rewarded [REWARD]x your energy by [usr]!"
		Fix_Stats(mob/M in world)
			set name = "Restore Stats"
			set category = "Admin"
			var/REWARD=input("Strength","How Much Strength?")as num
			var/REWARD1=input("Endurance","How Much Endurance?")as num
			var/REWARD2=input("Speed","How Much Speed?")as num
			var/REWARD3=input("Force","How Much Force?")as num
			var/REWARD4=input("Resistance","How Much Resistance?")as num
			var/REWARD5=input("Offense","How Much Offense?")as num
			var/REWARD6=input("Defense","How Much Defense?")as num
			var/REWARD7=input("Battle Power","BP = ((Input*4))")as num
			var/REWARD8=input("Energy","How Much Energy?")as num
			world<<"<font color=red>([src.key]) is restoring [M.key]'s Stats."
			M.Str=REWARD
			world<<"<font color=red>([M.key]) Strength: [M.Str]"
			M.End=REWARD1
			world<<"<font color=red>([M.key]) Endurance: [M.End]"
			M.Spd=REWARD2
			world<<"<font color=red>([M.key]) Speed: [M.Spd]"
			M.Pow=REWARD3
			world<<"<font color=red>([M.key]) Force: [M.Pow]"
			M.Res=REWARD4
			world<<"<font color=red>([M.key]) Resistance: [M.Res]"
			M.Offense=REWARD5
			world<<"<font color=red>([M.key]) Offense: [M.Offense]"
			M.Defense=REWARD6
			world<<"<font color=red>([M.key]) Defense: [M.Defense]"
			M.RecordBP=REWARD7
			world<<"<font color=red>([M.key]) BP: [M.Base_BP]"
			M.MaxKi=REWARD8
			world<<"<font color=red>([M.key]) Energy: [M.MaxKi]"

mob
	verb
		Stat_Points()
			set name = "Use Points"
			set category = "Other"
			if(src.SkillPoints<=0)
				usr<<"You have no points!";return
				src.SkillPoints=0
				return
			if(src.client)
				switch(input(src,"Distribute Points","[src.SkillPoints] Points left",text) in list ("Endurance","Speed","Force","Strength","Resistance","Defense","Offense"))
					if("Endurance")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.End+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Force")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Pow+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Strength")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Str+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Speed")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Spd+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Resistance")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Res+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Offense")
						var/POINTS=input("How much?","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Offense+=POINTS*StatRank
							src.SkillPoints-=POINTS
					if("Defense")
						var/POINTS=input("How much??","[src.SkillPoints] Left")as num
						if(POINTS<0||POINTS>src.SkillPoints)
							return
						else
							src.Defense+=POINTS*StatRank
							src.SkillPoints-=POINTS
mob/var
	strpcnt
	endpcnt
	powpcnt
	respcnt
	spdpcnt
	offpcnt
	defpcnt
	SkillPoints=7
	Holdrank=0
	total=1
mob/proc/Greatest_Stat()   //New Stat Cap 8D
	total=Str+End+Pow+Res+Spd+Offense+Defense
	strpcnt=(Str/total)*100
	endpcnt=(End/total)*100
	powpcnt=(Pow/total)*100
	respcnt=(Res/total)*100
	spdpcnt=(Spd/total)*100
	offpcnt=(Offense/total)*100
	defpcnt=(Defense/total)*100

mob/verb
	Re_Stat()
		set category="Other"
		switch(input(src,"Re-Stat","Really Reset All Stats?",text) in list ("Yes","No"))
			if("Yes")
				src.Str=500
				src.End=500
				src.Pow=500
				src.Res=500
				src.Spd=500
				src.Offense=500
				src.Defense=500
				src.StatRank=5
				src.Holdrank=1
				sleep(600)
				src.Holdrank=0