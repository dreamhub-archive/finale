mob/var/deposited_zenni=0
mob/Shop/var
	item1="Nocci Suit"
	item2="Gi Top"
	item3="Gi Bottom"
	item4="Cape"
	item5="Hood"
	item6="WaistRobe"
	item7="Shades"
	item8="RedMask"
	item9="EyePatch Left"
	item10="EyePatch Right"
	item11="YellowSuit"
	item12="BlueSuit"
	item13="GoldSuit"
	item14="Handgun"
	item15="Rifle"
	item16="Shotgun"
	item17="SMG"
	item18="Rocket Launcher"
	item19="Rebreather"
	item20="Apple"
	item21="Orange"
	item22="Candy"
	item23="Weighted Clothing"
	item24="Raikamen Seed"
	item25="Bandana"
	item26="Belt"
	item27="Boots"
	item28="Gloves"
	item29="Headband"
	item30="Jacket"
	item31="GodSuit"
	item32="LongSleeveShirt"
	item33="NamekianScarf"
	item34="Pants"
	item35="Sash"
	item36="Shoes"
	item37="ShortSleeveShirt"
	item38="TankTop"
	item39="Turban"
	item40="Wristband"
mob/Shop
	icon='Tan Male.dmi'
	name = "Shop" //This is Default name if it is on Earth or some other similar Planet(Change if needed)
	verb/Talk()
		set category=null
		set src in oview(1)
		switch(input("What are you here to do?", "", text) in list ("Nothing","Eyes","Shop","Bank","Barber"))
			if("Barber")
				usr.overlays-=usr.hair
				usr.Hair()
			if("Eyes")
				var/red=input("How much red do you want to put into your Eyes?") as num
				var/green=input("How much green do you want to put into your Eyes?") as num
				var/blue=input("How much blue do you want to put into your Eyes?") as num
				var/eye = 'Eyes_Black.dmi'
				usr.eye += rgb(red,green,blue)
				usr.overlays+=eye
			if("Bank")
				usr<<"You have [usr.deposited_zenni] zenni in your account."
				switch(input("What now?","",text) in list("Nothing","Deposit","Withdraw"))
					if("Deposit")
						var/amount=input("How much do you want to put in?") as num
						if(amount>usr.zenni) alert("You cannot put in more money than you have")
						else if(amount<1) alert("You must atleast put in 1 zenni.")
						else
							if(amount>usr.zenni) amount=usr.zenni
							alert("You have deposited [amount] zenni into the bank.")
							usr.deposited_zenni+=amount
							usr.zenni-=amount
					if("Withdraw")
						var/amount=input("How much do you want to withdraw? You have [usr.deposited_zenni] zenni in your account.") as num
						if(amount>usr.deposited_zenni) alert("You cannot take out more than you have in the account.")
						else if(amount<0) alert("You must atleast take out 0 zenni.")
						else
							usr.deposited_zenni-=amount
							usr.zenni+=amount
			if("Shop")
				switch(input("What do you want to buy?", "", text) in list ("Cancel","[item1]","[item2]","[item3]","[item4]","[item5]","[item6]","[item7]","[item8]","[item9]","[item10]","[item11]","[item12]","[item13]","[item14]","[item15]","[item16]","[item17]","[item18]","[item19]","[item20]","[item21]","[item22]","[item23]","[item24]","[item25]","[item26]","[item27]","[item28]","[item29]","[item30]","[item31]","[item32]","[item33]","[item34]","[item35]","[item36]","[item37]","[item38]","[item39]","[item40]"))
					if("Gi Top")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Gi_Top
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Rebreather")
						switch(input("This will cost 1500 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=1500)
									usr.zenni-=1500
									var/obj/A=new/obj/items/Rebreather
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Apple")
						switch(input("This will cost no zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=0)
									usr.zenni-=0
									var/obj/A=new/obj/items/Apple
									usr.contents+=A
								else
									usr<<"You do not have enough money."
					if("Orange")
						switch(input("This will cost no zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=0)
									usr.zenni-=0
									var/obj/A=new/obj/items/Orange
									usr.contents+=A
								else
									usr<<"You do not have enough money."
					if("Candy")
						switch(input("This will cost no zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=0)
									usr.zenni-=0
									var/obj/A=new/obj/items/Candy
									usr.contents+=A
								else
									usr<<"You do not have enough money."
					if("Gi Bottom")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Gi_Bottom
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else
									usr<<"You do not have enough money."
					if("Cape")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Cape
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else
									usr<<"You do not have enough money."
					if("Weighted Clothing")
						switch(input("This will cost 15000 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=15000)
									usr.zenni-=15000
									var/obj/A=new/obj/items/Weighted_Gi
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon+=rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Raikamen Seed")
						var/weight=input("The more you pay me the higher quality Raikamen Seeds I will sell you.") as num
						if(weight<1) weight=1
						weight=round(weight)
						switch(input("This will cost [weight] zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=weight)
									usr.zenni-=weight
									var/obj/A=new/obj/items/Raikenman_Seed
									A.SBP=weight/100
									A.SLVL=weight/100
									if(A.SLVL<1) A.SLVL=1
									if(A.SBP<1) A.SBP=1
									A.suffix="[A.SLVL]"
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Handgun")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									usr.contents+=new/obj/items/Handgun
								else
									usr<<"You do not have enough money."
					if("Rifle")
						switch(input("This will cost 75 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=75)
									usr.zenni-=75
									usr.contents+=new/obj/items/Rifle
								else
									usr<<"You do not have enough money."
					if("Shotgun")
						switch(input("This will cost 100 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=100)
									usr.zenni-=100
									usr.contents+=new/obj/items/Shotgun
								else
									usr<<"You do not have enough money."
					if("SMG")
						switch(input("This will cost 75 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=75)
									usr.zenni-=75
									usr.contents+=new/obj/items/SMG
								else
									usr<<"You do not have enough money."
					if("Rocket Launcher")
						switch(input("This will cost 125 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=125)
									usr.zenni-=125
									usr.contents+=new/obj/items/Rocket_Launcher
								else
									usr<<"You do not have enough money."
					if("Bandana")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Bandana
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Belt")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Belt
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Boots")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Boots
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Nocci Suit")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/Nocci_Suit
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."

					if("Gloves")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Gloves
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Headband")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Headband
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Jacket")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Jacket
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("GodSuit")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/GodSuit
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("LongSleeveShirt")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/LongSleeveShirt
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("NamekianScarf")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/NamekianScarf
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Pants")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Pants
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Sash")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Sash
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Shoes")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Shoes
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("ShortSleeveShirt")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/ShortSleeveShirt
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("TankTop")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/TankTop
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Turban")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Turban
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Wristband")
						switch(input("This will cost 5 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=5)
									usr.zenni-=5
									var/obj/A=new/obj/items/Wristband
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Hood")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/Hood
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("WaistRobe")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/WaistRobe
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("Shades")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/Shades
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("RedMask")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/RedMask
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("EyePatch Left")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/EyePatch
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("EyePatch Right")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/EyePatch1
									var/red=input("How much red do you want to put into your clothes?") as num
									var/green=input("How much green do you want to put into your clothes?") as num
									var/blue=input("How much blue do you want to put into your clothes?") as num
									A.icon += rgb(red,green,blue)
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("BlueSuit")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/BlueSuit
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("YellowSuit")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/YellowSuit
									usr.contents+=A
								else usr<<"You do not have enough money."
					if("GoldSuit")
						switch(input("This will cost 50 zenni, accept?", "", text) in list ("Yes", "No",))
							if("Yes")
								if(usr.zenni>=50)
									usr.zenni-=50
									var/obj/A=new/obj/items/GoldSuit
									usr.contents+=A
								else usr<<"You do not have enough money."

/
