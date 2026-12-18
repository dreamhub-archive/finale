mob/proc/Learn()
	//Learning from others...
	for(var/mob/A in oview()) if(A.client)
		if(A.blasting)
			for(var/obj/KiAttacks/Basic/B in contents) return
			src<<"You have learned the basics of energy use from watching [A]!"
			contents+=new/obj/KiAttacks/Basic
		if(A.haszanzo&&!haszanzo)
			if(prob(kimanip**20))
				src<<"You have learned the basics of zanzoken from watching [A]!"
				haszanzo=1
		if(A.flight)
			for(var/obj/Fly/B in contents) return
			if(prob(kimanip**15))
				src<<"You have learned the basics of energy flight from watching [A]!"
				contents+=new/obj/Fly
		if(A.powerup)
			for(var/obj/Power_Control/B in contents) return
			if(prob(kimanip**5))
				src<<"You have learned the basics of energy control from watching [A]!"
				contents+=new/obj/Power_Control
		if(A.blasting)
			for(var/obj/SplitForm/B in contents) return
			if(prob(kimanip**2))
				src<<"You have learned how to make splitforms from watching [A]!"
				contents+=new/obj/SplitForm

	//Learning on your own...
	if(prob(1*kimanip))
		if(prob(50))
			for(var/obj/KiAttacks/Basic/B in contents) return
			contents+=new/obj/KiAttacks/Basic
			src<<"You have learned to use energy on your own."
		if(prob(kimanip**20)&&!haszanzo)
			haszanzo=1
			src<<"You have learned zanzoken on your own."
		if(prob(kimanip**10))
			for(var/obj/Fly/B in contents) return
			contents+=new/obj/Fly
			src<<"You have learned the basics of energy flight on your own."
		if(prob(kimanip**10))
			for(var/obj/Power_Control/B in contents) return
			src<<"You have learned energy control on your own."
			contents+=new/obj/Power_Control