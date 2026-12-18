/*
Namekian fusion gives 50% more than unlock potential but its all in BP.
It can be done 4 times maximum.
*/
mob/var/Nfuse=0
mob/var
	fusee1
	fusee2
	fusee3
	fusee4
	Pfuse=0
	oldname
	dfused=0
	tpower=0
	follow=0
obj/Namekian_Fusion/verb/Namekian_Fusion()
	set name = "Fusion"
	set category="Skills"
	var/mob/M=input("Who?") as null|mob in oview(1)
	if(!M) return
	if(M==usr) return
	if(M.Nfuse>=2) usr<<"They have already fused too many times."
	switch(input(M,"[usr] wishes to do a fusion with you, you will receive the offerer's power. You can only fuse with someone 2 times.", "", text) in list ("No", "Yes",))
		if("Yes")
			if(usr.fusee1!=M&&usr.fusee2!=M&&usr.fusee3!=M&&usr.fusee4!=M)
				view(9)<<"<font color=yellow>[usr] fuses with [M]!"
				usr.PFusionPower=(M.RecordBP+usr.RecordBP)*1.75
				M.RecordBP=usr.PFusionPower
				M.RecordBP+=((1000)*M.BPMod)*M.StatRank*M.BPRank*World_BP_Mod
				M.Nfuse+=1
				if(!usr.fusee1) usr.fusee1=M
				else if(!usr.fusee2) usr.fusee2=M
				else if(!usr.fusee3) usr.fusee3=M
				else if(!usr.fusee4) usr.fusee4=M
				usr.Death()
				usr.Reincarnation()
				fdel("Save/[usr.key]")
				fdel("BackupSaves/[usr.key]")
			else usr<<"You cannot fuse with the same person twice."
mob/var
	PFusionPower=0
obj/Potara_Fusion/verb/Wear_Earrings()
	set category="Skills"
	var/mob/M=input("Who?") as null|mob in oview(1)
	if(!M) return
	if(M==usr) return
	if(usr.Pfuse>=4) usr<<"You have already fused too many times."
	switch(input(M,"[usr] wishes to do a Potara fusion with you, they will receive the your power. They can only fuse with someone 4 times.", "", text) in list ("No", "Yes",))
		if("Yes")
			if(usr.fusee1!=M&&usr.fusee2!=M&&usr.fusee3!=M&&usr.fusee4!=M)
				view(9)<<"<font color=yellow>[usr] fuses with [M]!"
				M.PFusionPower=(M.RecordBP+usr.RecordBP)*2.5
				usr.RecordBP=M.PFusionPower
				usr.Pfuse+=1
				if(!usr.fusee1) usr.fusee1=M
				else if(!usr.fusee2) usr.fusee2=M
				else if(!usr.fusee3) usr.fusee3=M
				else if(!usr.fusee4) usr.fusee4=M
				M.Death()
				M.Reincarnation()
				fdel("Save/[M.key]")
				fdel("BackupSaves/[M.key]")
			else usr<<"You cannot fuse with the same person twice."