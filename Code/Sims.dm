mob/var/tmp/sim=0
mob/var/tmp/targetmob=null
obj/var/Bolted
obj/items
	Simulator
		layer=MOB_LAYER+10
		SaveItem=1
		New()
			..()
			while(src)
				if(NanoCore&&Health<MaxHealth)
					Health+=NanoCore
					if(Health>=MaxHealth)
						Health=MaxHealth
						view(src)<<"[src]: Nanites activated. Energy fully restored."
					else view(src)<<"[src]: Nanites activated. Energy partially restored."
				sleep(6000)
		icon='Space.dmi'
		icon_state="terminal"
		density=1
		var/maxbp=500
		var/Energy=1
		var/MaxEnergy=1
		var/Health=1
		var/MaxHealth=1
		var/NanoCore=0 //Recovers its own energy.
		verb/Info()
			set src in oview(1)
			set category=null
			usr<<"Armor: [Health*100] / [MaxHealth*100]"
			usr<<"Energy: [Energy*100] / [MaxEnergy*100]"
			usr<<"Sim Power: [round(maxbp)]"
			if(NanoCore) usr<<"Nano Regeneration: [NanoCore]"
			usr<<"Cost to make: [techcost]z"
		verb/Upgrade()
			set src in oview(1)
			set category=null
			if(usr.KO) return
			var/cost=0
			var/list/Choices=new/list
			Choices.Add("Cancel")
			if(usr.zenni>=500*(maxbp/500)) Choices.Add("Simulation Power ([500*(maxbp/500)]z)")
			if(usr.zenni>=1000*MaxEnergy) Choices.Add("Energy Expansion ([1000*MaxEnergy]z)")
			if(usr.zenni>=100*MaxHealth) Choices.Add("Durability ([100*MaxHealth]z)")
			if(usr.zenni>=3000*(NanoCore+1)&&usr.techskill>=5) Choices.Add("Nano Regeneration ([3000*(NanoCore+1)]z)")
			var/A=input("Upgrade what?") in Choices
			if(A=="Cancel") return
			if(A=="Simulation Power ([500*(maxbp/500)]z)")
				cost=500*(maxbp/500)
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Simulation power increased."
				maxbp*=2
			if(A=="Energy Expansion ([1000*MaxEnergy]z)")
				cost=1000*MaxEnergy
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Core expanded. Full energy restored."
				MaxEnergy+=1
				Energy=MaxEnergy
			if(A=="Durability ([100*MaxHealth]z)")
				cost=100*MaxHealth
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Durability increased. Armor fully restored"
				MaxHealth+=1
				Health=MaxHealth
			if(A=="Nano Regeneration ([3000*(NanoCore+1)]z)")
				cost=3000*(NanoCore+1)
				if(usr.zenni<cost)
					usr<<"You do not have enough money ([cost]z)"
					return
				usr<<"Nano Regeneration Increased."
				NanoCore+=1
			usr<<"Cost: [cost]z"
			usr.zenni-=cost
			tech+=1
			techcost+=cost
		Click()
			if(Energy>=0.1)
				for(var/mob/M) if(M.name=="[usr] Simulation")
					del(M)
					usr<<"Simulations cancelled."
					return
				var/mob/A=new/mob/Enemy
				A.MaxAnger=100
				var/inputbp=input("What BP will you give this simulation? This drains some of the simulator's energy each time you create one. Up to [round((maxbp),20)]") as num
				Energy-=0.1
				A.BP=inputbp
				if(A.BP>maxbp) A.BP=maxbp
				if(A.BP<1) A.BP=1
				A.MaxBP=A.BP
				A.sim=1
				A.targetmob=usr
				A.HP=100
				A.Str=usr.Str
				A.Spd=usr.Spd
				A.End=usr.End
				A.canbeleeched=0
				A.RecordBP=inputbp/4
				if(A.RecordBP>maxbp) A.RecordBP=maxbp
				if(A.RecordBP<2000) A.RecordBP=2000
				A.Offense=usr.Offense
				A.Defense=usr.Defense
				A.movespeed=5
				var/icon/I=new(usr.icon)
				I.Blend(rgb(0,0,0,100),ICON_ADD)
				A.icon=I
				A.monster=1
				A.attackable=1
				A.name="[usr] Simulation"
				A.loc=locate(usr.x,usr.y,usr.z)
		verb/Bolt()
			set category=null
			set src in oview(1)
			if(x&&y&&z&&!Bolted)
				switch(input("Bolt this to the ground so nobody can pick it up?","",text) in list("Yes","No"))
					if("Yes")
						Bolted=1
						view(src)<<"[usr] bolts the [src] to the ground."