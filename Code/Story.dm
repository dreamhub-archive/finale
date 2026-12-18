var/Story={"<html>
<head><title>Story</head></title><body>
<center><body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>



</body><html>"}
var/WritingStory=0
mob/verb/Story()
	set category="Other"
	set hidden = 0
	usr<<browse(Story,"window=Story;size=500x500")
mob/Admin2/verb/EditStory()
	set category="Admin"
	set hidden = 0
	if(!WritingStory)
		WritingStory=1
		for(var/mob/M) if(M.Admin) M<<"[usr] is editing the story..."
		Story=input(usr,"Edit!","Edit Story",Story) as message
		for(var/mob/F) if(F.Admin) F<<"[usr] is done editing the story..."
		WritingStory=0
		SaveStory()
		LoadStory()
	else usr<<"<b>Someone is already editing the story."
proc/SaveStory()
	var/savefile/S=new("STORY")
	S["Storyline"]<<Story
proc/LoadStory() if(fexists("STORY"))
	var/savefile/S=new("STORY")
	S["Storyline"]>>Story
var/Rules={"<html>
<head><title>Rules</head></title><body>
<body bgcolor="#000000"><font size=2><font color="#FFFFFF"><b>
<center><b><u>Curtain Call Rules</b></u></center>
<hr>
<hr>
<center><b>IC Guidelines</b></center>
<br>
--------------------------------------<br>
No metagaming is allowed. Metagaming is defined as using information obtained via OOC methods in IC situations, such as deciding whether or not to kill someone based on a grudge garnered from an OOC hate of said target. This also means no IC in OOC, or OOC in IC. Don't use emoticons like :) in say or RPs either, it's annoying.<br>
<br>
Do not god-mod. God-modding is defined as RPing events that define an outcome of an RP/situation. An example would be: *Soge runs forwards, jumps over the wall, and kills the man with a blast.* or *Soge jumps backwards and breaks the man's neck*. Regardless of the variety of examples I could show, don't do it. Any loopholes used in this rule will result in a warning to a ban, depending on the severity of the offense.<br>
<br>
<hr>
<center><b>OOC Guidelines</b></center>
<br>
----------------------------------------<br>
Do not spam or flood OOC. An example would be repeating LOL ten times or spamming sifauhisagf over and over again. Breaking this rule will result in either a mute or ban, depending on the severity of the offense.<br>
<br>
Do not mindlessly troll anyone on the server, including Admins as they are players too. An example would be spamming UMADBRO or trying to antagonize someone into raging or quitting or to troll back. This will result in a mute. The same applies for "flaming".<br>
<br>
Do not reveal IC into in OOC, or post RPs into OOC. This is highly annoying.
<br>
<hr>
<center><b>Technology Guidelines</b></center>
--------------------------------------<br>
Do not spam technology, it's annoying.<br>
<br>
All Borgifies and Enhances require an Admin Approved RP, 1'000'000 zenni as a cost, and a good reason as to why the borgify or enhancement was needed or wanted.<br>
<br>
Reibi RPs must be approved by admins and a 100'000'000 zenni deduction will be taken. If you wish to Reibi another character, both you and the other player will need to have RPs approved by an admin, as well as a 50'000'000 deduction, voiding the previous deduction.<br>
<br>
Space technology are not allowed to be created until year 8 unless an admin changes the rule, in which case this rule will be updated.<br>
<br>
Gravity Machines are not allowed to be used until year 10 at the earliest.<br>
<br>
<hr>
<center><b>Skill Guidelines</b></center>
<br>
--------------------------------------<br>
The following skills may be RPed for if you have 50 or more max energy:<br>
Basic<br>
Flight<br>
Power Control<br>
Zanzoken<br>
Energy Wave<br>
<br>
Rank skills may only be taught if an admin approve RP is submitted, in which the player taught must RP back and have his/her RP approved by an admin.<br>
<br>
Ranked Gods may not teleport out of the Afterlife unless there is a grave threat, being an evil entity that has at least two times the average BP, and without admin permission. An RP to leave would also be required. Normal Gods, however, are not bound by this rule.<br>
<br>
As with ranked Gods, ranked Demons may only leave the Afterlife if they have a -very- good reason, something they are required to do in person(i.e; planet destruction), and if they have an admin approved RP.<br>
<br>
Certain skills, such as Shinken(Kaioken) or Planet Destroy, may only be used in the event that they are ABSOLUTELY required and even then they must be approved by an admin. RPs are always required when using these skills, as they usually are things that will be mentioned in the story.<br>
<br>
<hr>
<center><b>Transformation Guidelines</b></center>
--------------------------------------<br>
All first-time transformations require admin approval, two RPs (Pre-Transformation and Post-Transformation), the BP required to transform, and a good enough reason or threat to transform.<br>
<br>
Any transformations made after the first time require two RPs (Pre and Post Transformation) Except the first form transformation.<br>
<br>
<hr>
<center><b>Hostile/Lethal Intent Guidelines</b></center>
--------------------------------------<br>
To declare hostile intent you have a valid reason behind it, such as being robbed, lied to, etc...<br>
<br>
AFK Killing is not allowed, as long as the person has (AFK) in their name. If not, they are free game. They may be KOed and robbed though, it just may not result in death.<br>
<br>
Attack RPs MUST say who, specifically, is being targetted or the target must be warned. This does not apply to Area of Effect skills, which automatically target everyone. All attack Rps require a countdown.<br>
<br>
Once hostile intent is declared, everyone in the immediate area is automatically in hostile intent, and may not flee without an RP and countdown. This also means that when verb is activated then anyone may verb the attacker/attackee provided they RP -something-.<br>
<br>
Lethal intent may only be declared if hostile intent is already declared and you have KOed them at least once, unless you are over 10x their BP(1000% in Sense). Declaring lethal intent automatically renders all people within the immediate area under lethal intent, meaning anyone may kill the attacker/attackee provided they RP -something-.<br>
<br>
Hostile intent is voided once the attacker/target has been KOed. In order to declare hostile intent again, you must re-RP another attack.<br>
<br>
Verb ends upon KO, so if you are KOed and regain consciousness, do not return to attacking or it will be deemed Non RP.<br>
<br>
<hr>
<center><b>Rank Guidelines</b></center>
--------------------------------------<br>
The following ranks are restricted to the listed alignments:<br>
Earth Guardian, Korin, Popo:   Good<br>
Namekian Elder:   Good<br>
All Heaven Ranks:   Good<br>
All Hell Ranks:   Evil<br>
<br>
The following ranks are required to stay on their planets for a majority of time:<br>
Earth Guardian<br>
Korin<br>
Popo<br>
All Afterlife Ranks<br>
President<br>
Namekian Elder<br>
<br>
<hr>
<center><b>Rank Buffs</b></center>
--------------------------------------<br>
Earth Guardian: Recieves the mentioned rank, a 1.5x BP increase, and a 1.5+ BP Mod increase.<br>
<br>
Korin: Recieves the mentioned rank and 2 extra beans<br>
<br>
Popo: Recieves a 1.25+ BP Mod increase.<br>
<br>
President: Recieves a 1.75+ BP Mod increase, a 1.5x BP increase, and 100'000 zenni.<br>
<br>
Turtle/Crane Hermit: Recieves their rank, a 2x BP increase(if more than 50'000 BP, then they recieve a 1.2x BP increase instead), and a 2+ BP mod increase.<br>
<br>
Makyo King: Recieves their rank, a 2x BP increase, and a 2+ BP mod increase.<br>
<br>
Namekian Elder: Recieves the mentioned rank, a 1.5x BP increase, and a 1.5+ BP Mod increase.<br>
<br>
North/South/East/West God: Recieves their ranks, a 1.5x BP increase, a +250 Energy boost, and a 1.5+ BP Mod increase<br>
<br>
Demon Lord: Recieves a 50'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
Grand God: Recieves a 10'000 BP increase, their rank, and a +1.5 BP mod increase.<br>
<br>
Godshin: Recieves a 50'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
King Yemma: Recieves a 5'000 BP increase, their rank, and a 2+ BP mod increase<br>
<br>
Geti Star King/Queen: Recieves a 10'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
Space Pirate Captain/King: Recieves a 10'000 BP increase, their rank, and 2+ BP mod increase.<br>
<br>
Mutany Leader: Recieves a 10'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
Vegeta King/Queen: Recieves a 10'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
Arconia King/Queen: Recieves a 10'000 BP increase, their rank, a 2+ BP mod increase, Fusion Dance, and Shunkan Ido.<br>
<br>
Raikamen Rouge Leader: Recieves a 8'000 BP increase, their rank, and a 2+ BP mod increase.<br>
<br>
<hr>
<center><b>Rank Notes</b></center>
--------------------------------------<br>
Mutany Leader: This rank may be obtained as an opposition rank to either King of Vegeta or Space Pirate Captain.<br>
<br>
<hr>
<center><b>Custom Races/Ranks</b></center>
--------------------------------------<br>
Vegeta Mad Scientist: 10x Intel Mod, 150'000 Zenni, and 1000 Energy.
</body><html>"}
var/WritingRules=0
mob/verb/Rules()
	set category="Other"
	usr<<browse(Rules,"window=Rules;size=500x500")
mob/Admin3/verb/EditRules()
	set category="Admin"
	if(!WritingRules)
		WritingRules=1
		for(var/mob/M) if(M.Admin) M<<"[usr] is editing the rules..."
		Rules=input(usr,"Edit!","Edit Rules",Rules) as message
		for(var/mob/F) if(F.Admin) F<<"[usr] is done editing the rules..."
		WritingRules=0
		SaveRules()
		LoadRules()
	else usr<<"<b>Someone is already editing the rules."
proc/SaveRules()
	var/savefile/S=new("Rules")
	S["Rules"]<<Rules
proc/LoadRules() if(fexists("Rules"))
	var/savefile/S=new("Rules")
	S["Rules"]>>Rules