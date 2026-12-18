mob/var
	bursting
	burst
obj/Ki_Burst/verb/Ki_Burst()
	set category="Skills"
	if(!usr.bursting)
		usr.bursting=1
		if(!usr.burst)
			usr.PowMod*=2
			usr.Pow*=2
			usr.BPMod*=1.5
			usr.RecordBP*=1.5
			usr.Base_BP*=1.5
			usr.MaxBP*=1.5
			usr.BP_Unleechable=1
			usr.BP*=1.5
			usr<<"You focus on the energy surrounding you and bring it into your body, increasing your ki power significantly."
			usr.burst=1
		else
			usr.PowMod/=2
			usr.Pow/=2
			usr.BP_Unleechable=1
			usr.BPMod/=1.5
			usr.RecordBP/=1.5
			usr.Base_BP/=1.5
			usr.MaxBP/=1.5
			usr.BP/=1.5
			usr<<"You stop using Ki Burst."
			usr.burst=0
		sleep(10)
		usr.bursting=0
mob/var/kanassaburst
mob/var/haskanassaburst
obj/Burst/verb/Burst()
	set category="Skills"
	if(!usr.kanassaburst)
		var/bicon=usr.bursticon
		bicon+=rgb(usr.AuraR,usr.AuraG,usr.AuraB)
		var/image/I=image(icon=bicon,icon_state=usr.burststate)
		usr.overlays+=I
		usr.orefire*=0.25
		usr.PowMod*=2
		usr.Pow*=2
		usr.BPMod*=2
		usr.RecordBP*=2
		usr.BP_Unleechable=1
		usr.Base_BP*=2
		usr.MaxBP*=2
		usr.BP*=2
		usr.KiRegen*=2
		usr.HPRegen*=2
		usr.kanassaburst=1
mob/var/precognitive //for the blast avoidance...
obj/Observe/verb/Observe(mob/M in world)
	set category="Skills"
	usr.observingnow=1
	usr.client.perspective=EYE_PERSPECTIVE
	usr.client.eye=M
	if(M==usr) usr.observingnow=0