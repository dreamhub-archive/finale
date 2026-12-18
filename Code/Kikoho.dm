obj/Kintoun
	icon='Kintoun.dmi'
	density=0
obj/KiAttacks/Kikoho
	icon='Kikoho.dmi'
	icon_state=""
	verb/Description()
		set category=null
		usr<<"This attack, like Kienzan, drains a percentage of Energy, but -also- a percentage of Health. Because of this it is a very powerful attack, its single hit power is only exceeded by perhaps the spirit bomb or maybe megaburst, each hit to the opponent knocks them very far away, each one is unblockable. It can be fired pretty rapidly but if you drain all of your health using it then it will knock you out, and has a chance to KILL you if that happens. It is probably the strongest attack in the game, in the sense that by repeating it over and over you can deal huge amounts of damage in a short period of time."
	verb/Teach(mob/M in view(1,usr))
		set category=null
		if(usr.kimanip>=12)
			if(M.kimanip>=6)
				var/hasit
				for(var/obj/KiAttacks/Kikoho/A in M.contents) hasit=1
				if(!hasit)
					view(12,usr)<<"[usr] teaches [M] the Kikoho attack."
					M.contents+=new/obj/KiAttacks/Kikoho
				else usr<<"They already have this."
			else usr<<"Their ki manipulation isnt high enough to learn this."
		else usr<<"Your ki manipulation isnt high enough to teach this."
	Click()
		if(!usr.med&&!usr.train&&!usr.KO&&usr.Ki>=usr.MaxKi*0.1&&usr.HP>=10&&!usr.blasting)
			usr.blasting=1
			usr.Ki-=usr.MaxKi*0.1
			usr.HP-=20
			spawn(10) if(usr.HP<=0)
				spawn usr.KO()
				if(prob(10)) usr.Death()
			usr.Blast_Gain()
			usr.Blast_Gain()
			usr.Blast_Gain()
			kixp+=10
			if(!firstfire)
				firstfire=1
				kinxt=usr.kinxt
			while(kixp>=kinxt)
				kixp-=kinxt
				kilevel+=1
				kinxt+=usr.kinxtadd
				usr.Learn_Attack()
				usr<<"<font color=yellow>[src] level +1"
			suffix="Level [kilevel-2] ([round(kixp)]/[round(kinxt)])"
			usr.kimanip+=(0.02*usr.kimanipmod)
			var/obj/A=new/obj/attack/blast
			var/scale=64
			var/xtiles
			var/ytiles
			var/disposition
			disposition=48
			xtiles=(scale*0.03125)
			ytiles=xtiles
			A.icon='Kikoho.dmi'
			A.icon+=rgb(usr.blastR,usr.blastG,usr.blastB)
			var/icon/I=new(A.icon)
			if(I) I.Scale(scale,scale)
			while(ytiles>0)
				if(prob(20)) sleep(1)
				A.overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
				xtiles-=1
				if(!xtiles)
					ytiles-=1
					xtiles=(scale*0.03125)
			A.icon=null
			A.Burnout()
			A.Pow=((usr.Pow)+(kilevel/10))*10
			A.BP=usr.BP*5
			A.owner=usr
			A.ownkey=usr.displaykey
			A.loc=locate(usr.x,usr.y,usr.z)
			A.dir=usr.dir
			A.KiSetting=usr.KiSet
			A.density=1
			A.shockwave=1
			step(A,usr.dir)

			var/obj/B=new/obj/attack/blast
			B.Burnout()
			B.Pow=((usr.Pow)+(kilevel/10))*10
			B.BP=usr.BP*5
			B.owner=usr
			B.ownkey=usr.displaykey
			B.loc=locate(usr.x,usr.y,usr.z)
			step(B,turn(usr.dir,90))
			B.dir=usr.dir
			B.KiSetting=usr.KiSet
			B.density=1
			B.shockwave=1
			step(B,usr.dir)

			var/obj/C=new/obj/attack/blast
			C.Burnout()
			C.Pow=((usr.Pow)+(kilevel/10))*10
			C.BP=usr.BP*5
			C.owner=usr
			C.ownkey=usr.displaykey
			C.loc=locate(usr.x,usr.y,usr.z)
			step(C,turn(usr.dir,-90))
			C.dir=usr.dir
			C.KiSetting=usr.KiSet
			C.density=1
			C.shockwave=1
			step(C,usr.dir)

			if(A) walk(A,A.dir,2)
			if(B) walk(B,B.dir,2)
			if(C) walk(C,C.dir,2)
			sleep(usr.refire*3)
			usr.blasting=0