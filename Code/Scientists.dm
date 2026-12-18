mob/var/creating
mob/verb/Create()
	set category="Skills"
	if(creating)
		creating=0
		usr<<"Creating off"
		for(var/obj/Creatables/A in contents) del(A)
	else
		creating=1
		usr<<"Creating on"
		for(var/A in typesof(/obj/Creatables)) new A(src)
		for(var/obj/Creatables/A in contents) if(techskill<A.neededtech|name=="Creatables") del(A)
obj/Creatables
	var/neededtech=1
	var/cost=1
	New()
		..()
		suffix="[cost]z"
		if(cost==1) del(src)
	Fishing_Pole
		icon='FishingPole.dmi'
		cost=10
		neededtech=100000000000000000 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/FishingPole(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"

	Books
		icon='Books.dmi'
		cost=10
		neededtech=1 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Book(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"

	Raikenman_Seed
		icon='Saiba Seed.dmi'
		cost=100
		neededtech=12 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Raikenman_Seed(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
				A.SBP=1000000
			else usr<<"You dont have enough money"
	Ammo
		icon='GUNS.dmi'
		icon_state="Ammo"
		cost=200
		neededtech=5 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Ammo(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Handgun
		icon='GUNS.dmi'
		icon_state="Handgun"
		cost=500
		neededtech=6 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Handgun(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	SMG
		icon='GUNS.dmi'
		icon_state="SMG"
		cost=500
		neededtech=6 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/SMG(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Rifle
		icon='GUNS.dmi'
		icon_state="Rifle"
		cost= 500
		neededtech=6 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Rifle(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Rocket_Launcher
		icon='GUNS.dmi'
		icon_state="Rocket Launcher"
		cost=500
		neededtech=6 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Rocket_Launcher(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Shotgun
		icon='GUNS.dmi'
		icon_state="Shotgun"
		cost=500
		neededtech=6 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Shotgun(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Armor
		icon='Armor_Elite.dmi'
		icon_state=""
		cost=1000
		neededtech=10 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/items/Armor(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
				var/list/Styles=new/list
				if(usr.techskill>3)
					Styles.Add("Plain")
					Styles.Add("Single Pad")
				if(usr.techskill>4)
					Styles.Add("Rit")
					Styles.Add("Full Rit")
				if(usr.techskill>5) Styles.Add("Elite Armor")
				if(usr.techskill>10) Styles.Add("Torndat Style")
				var/Z=input("What style?") in Styles
				if(A)
					if(Z=="Plain")
						A.armorincrease=1.05
						A.armordecrease=0.95
						A.icon='Clothes_Armor1.dmi'
					if(Z=="Single Pad")
						A.armorincrease=1.12
						A.armordecrease=0.91
						A.icon='Clothes_Armor2.dmi'
					if(Z=="Rit")
						A.armorincrease=1.25
						A.armordecrease=0.9
						A.icon='Armor_Rit2.dmi'
					if(Z=="Full Rit")
						A.armorincrease=1.5
						A.armordecrease=0.75
						A.icon='Armor_Rit1.dmi'
					if(Z=="Elite Armor")
						A.armorincrease=1.2
						A.armordecrease=0.92
						A.icon='Armor_Elite.dmi'
					if(Z=="Torndat Style")
						A.armorincrease=1
						A.armordecrease=1
						A.icon='Armor Yardrat.dmi'
			else usr<<"You dont have enough money"
	Blaster
		icon='Ki_Blaster.dmi'
		icon_state=""
		cost=1200
		neededtech=12 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Blaster(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	PDA
		icon='PDA.dmi'
		icon_state=""
		cost=400
		neededtech=8 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/PDA(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Artificial_Moon
		icon='Moon.dmi'
		icon_state="Off"
		cost=1500
		neededtech=15 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/Artificial_Moon(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	Scouter
		icon='Scouter.dmi'
		icon_state="Ammo"
		cost=8000
		neededtech=20 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/Scouter(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	Sword
		icon='Sword_Trunks.dmi'
		icon_state="base"
		cost=1000
		neededtech=11 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/Sword(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	Tournament_Register
		icon='Turfs 5.dmi'
		icon_state="computer"
		cost=3500
		neededtech=20 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/Tournament_Register(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	Regenerator
		cost=75000
		neededtech=50 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/Regenerator(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"

		New()
			..()
			var/image/A=image(icon='Heal Tank.dmi',icon_state="top",pixel_y=32)
			var/image/B=image(icon='Heal Tank.dmi',icon_state="bottom",pixel_y=-32)
			overlays.Remove(A,B)
			overlays.Add(A,B)
	Simulator
		icon='Space.dmi'
		icon_state="terminal"
		cost=25000
		neededtech=45 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Simulator(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Gravity
		icon='Scan Machine.dmi'
		icon_state=""
		cost=500000
		neededtech=80 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost

				var/obj/A=new/obj/items/Gravity(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost

			else usr<<"You dont have enough money"
	Spacepod
		icon='Spacepod.dmi'
		icon_state=""
		cost=175000
		neededtech=85 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/Spacepod(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Nav_System
		icon='Space.dmi'
		icon_state="terminal"
		cost=550000
		neededtech=95 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Nav_System(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Clone_Machine
		icon='Turfs 1.dmi'
		icon_state="Healing Tank"
		cost=10000000
		neededtech=200 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/Clone_Machine(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Power_Drill
		icon='Computer.dmi'
		icon_state="Terminal"
		cost=100000
		neededtech=65 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/Power_Drill(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Super_Computer
		icon='Computer.dmi'
		icon_state="Computer"
		cost=5000000
		neededtech=150 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost
				var/obj/A=new/obj/Super_Computer(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"
	Emitter
		icon='Moon2.dmi'
		icon_state="Off"
		cost=10000000
		neededtech=250 //Deletes itself from contents if the usr doesnt have the needed tech
		Click()
			if(usr.zenni>=cost)
				usr.zenni-=cost


				var/obj/A=new/obj/items/Emitter(locate(usr.x,usr.y,usr.z))
				A.techcost+=cost
			else usr<<"You dont have enough money"