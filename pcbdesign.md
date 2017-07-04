
This page is under construction. It is intended to contain information for people designing printed circuit boards for the Propeller.

Currently a lot of placeholder text and links to forum threads. Will be summarizing info from threads as time goes by.

This page is primarily maintained by mpark, but anyone is welcome to make improvements.

Propeller chips
* Connect all Vdd and Vss. Floating Vdd or Vss pins may cause PLL failure [citation needed].
* "What destroys the PLL (actually, the logic circuits downstream from the PLL) is high current running between VDD or VSS pins. Those pins need to be tied together very closely on the PCB. As Leon said, good PCB layout is critical. Bad PCB layout can not only cause caps to be ineffective, but give current the opportunity to flow between VDD or VSS pins, which can damage the Propeller. The key is to keep things very tight. Make power routing your first priority in a PCB design. Make power traces as short as physically possible, and at least 15 or 20 mils wide."—Chip Gracey [http://forums.parallaxinc.com/forums/default.aspx?f=25&m=410277](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=410277)
* [Best practice Power/Ground on Propeller Chip](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=336759)
* [Connection of RESn Pin](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=396172)
* [Pins 30/31](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=394834)

Crystal
* The Propeller specs call for a parallel-resonant crystal with about a 20pF load capacitance (for 5MHz). If you were to substitute a series-resonant crystal or one with the wrong load capacitance, you might well see a frequency discrepancy.[*](http://forums.parallax.com/forums/default.aspx?f=25&m=331993)
* [crystal considerations thread](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=360790)
* [5MHz quartz with small housing required](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=400197) (Note: If using small watch crystal, clean out any flux or other gunk between the closely-spaced pads. Cautionary tale: [What's wrong with my PCB? [re-resolved](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=442931)])

EEPROM
* The Prop has to have an EEPROM with at least 32K bytes of storage like the AT24C256 or Microchip 24LC256. If you need to store any significant amount of data or another program (overlay), you'd need an AT24C512 or Microchip 24LC512 or possibly an AT24C1024B or Microchip 24LC1025.
* Alternative: replace the eeprom with a ramtron [FM31L278](http://www.ramtron.com/files/datasheets/FM31L27x_r3.0.pdf) device; you will have the same boot-eeprom capability (32K-unlimited writes) plus a real-time clock.[*](http://forums.parallax.com/forums/default.aspx?f=25&m=387459)

Bypass/decoupling caps
* You need one 0.1uF ceramic bypass cap next to each Vdd/Vss pair.
* [Design rules for stable propeller operation and overclocking](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=356308)
* decoupling caps on the prop. If you plan to socket the Propeller, you can fit them under the propeller, that lets you get them really close to the power supply pins. I'd do one for each side. 0.1 uf or so. I've found that Machine pin 40 pin dip sockets give you the room, the cheap sockets put a reinforcement rib right across the center, blocking the area I normally put them. My point? look at the socket you plan to use before laying out the board, or you may find problems when you decide to solder them together.
* about decoupling caps ... put down some 1208 or 806 smd device pads with short fat traces. There is nothing on the back so a ground plane would be nice there and will make the fab easier to spin. If it was my board I would allow a provision for putting smd resistors in series with all propeller traces.
* [Decoupling caps, the magic component](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=410277)

Power
* Power connector: 2.1mm center positive is what most users will have on hand.
* [Power Supply Design for Propeller](http://forums.parallax.com/forums/default.aspx?f=25&m=281570)
* [(about reverse polarity protection)](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=179984)
* "CP-202A-ND has bent pins and CP-102A-ND has smaller pins (in the pcb). Both are 2.1mm and from Digikey"[*](http://forums.parallax.com/forums/default.aspx?f=25&m=415347&g=415363#m415363)
| Power connector | [@rapidonline](http://www.rapidonline.com/Cables-Connectors/Connectors-Mains-Power/DC-Power-Connectors/PCB-Mount-DC-power-sockets/80891), [@digikey](http://search.digikey.com/scripts/DkSearch/dksus.dll?lang=en&site=US&WT.z_homepage_link=hp_go_button&KeyWords=CP-202A-ND) |
|----|----|


General
* Avoid 90 degree bends in traces.
* The main reason for avoiding 90 degree track angles is that it makes etching harder - you are more likely to get shorts, especially with narrow tracks and spacing. Mitered tracks look neater, as well.
* Other reasons not to use 90 angles is traces get narrowed at corners and they increase reflections in high frequency traces.[*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931)
* I would recomend if people have room have an sd card and 512kbit eeprom for comercial products. if you do then you can use my bootloader to install updates. [*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931)
* A good rule of thumb is to keep the traces no closer than 0.050 in from the edge of the board.
* [Ultimate Guide to Inkjet Direct PCB Printing](http://forums.parallaxinc.com/forums/default.aspx?f=15&m=382091)
* [making your own printed circuit boards?](http://forums.parallax.com/forums/default.aspx?f=15&m=384944)
* [Making PCB's](http://forums.parallax.com/forums/default.aspx?f=25&m=258070)
* [http://www.instructables.com/id/Professional-PCBs-almost-cheaper-than-making-them-/](http://www.instructables.com/id/Professional-PCBs-almost-cheaper-than-making-them-/)

Surface mount
* stencils from http://ohararp.com/
* reflow ovens are expensive so i use a convection toaster oven as one. works just as good but requires some babysitting.
* 0603 resistors are very easy to work with by hand and their smaller size makes for easier placement. [*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931)
* dissenting opinion: "0603 parts are tiny, I think that unless space is a constraint 0805 or 1206 are ok. Just making them smaller may not always be advantageous." [*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931)
* [Soldering 0805 SMD resistors and QFP-52 ICs question](http://forums.parallax.com/forums/default.aspx?f=15&m=396804)
* [SMB board design (mostly about solder)](http://forums.parallax.com/forums/default.aspx?f=15&m=393705)
* [Solder Paste -Where can I get some?](http://forums.parallax.com/forums/default.aspx?f=15&m=394198)
* [Propeller Controlled Reflow Oven](http://forums.parallax.com/forums/default.aspx?f=25&m=310534)
* [(discussion of stencils)](http://forums.parallax.com/forums/default.aspx?f=15&m=338940)
* [thread contains "Prop_44 pin custom component for your ExpressPCB library"](http://forums.parallax.com/forums/default.aspx?f=25&m=415580)

PCB fabrication houses

| [Advanced Circuits](http://www.4pcb.com/) | in Colorado[*](http://forums.parallax.com/forums/default.aspx?f=15&m=393468) |
|----|----|
| [BatchPCB](http://www.batchpcb.com/) | "is the cheapest place but it does take some time to get the boards back (they are actually made in China)"; "Nuts and volts uses a service called batch pcb I think. They take small orders until they have enough for a panel and then run it. The turnaround time varies but the price is reasonable."[*](http://forums.parallax.com/forums/default.aspx?f=15&m=393468); "I don't think it is Nuts and Volts that's directly affiliated with Batch PCB, I think it is www.sparkfun.com. If you have a lot of boards that add up to one or more panels, then Batch PCB can turn around fairly fast. I believe Batch PCB uses Gold Phoenex for the actual fab." [*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931) |
| [ExpressPCB](http://expresspcb.com/) |   |
| [http://www.futurlec.com/PCBService.shtml](http://www.futurlec.com/PCBService.shtml) | "They have an automated quote generator on-line. Reasonable prices, fast turn-around, low cost World wide shipping available.[*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931) |
| [Gold Phoenix](http://www.goldphoenixpcb.biz/) | in China; "If you need large panels"[*](http://forums.parallax.com/forums/default.aspx?f=15&m=393468) |
| [PCBexpress](http://pcbexpress.com/) |   |
| [SeeedStudio](http://www.seeedstudio.com/) | in China; "has a nice PCB service and can even partner with the designer to distribute an open hardware "product" through their online store. Low cost International shipping with tracking via Hong Kong." [*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931) |

Related thread: [Best Method for "short run" of PCBs](http://forums.parallaxinc.com/forums/default.aspx?f=25&m=453092)

PCB design software
* [Eagle](http://www.cadsoft.de/)
* [Diptrace](http://www.diptrace.com/)
* [Express PCB](http://www.expresspcb.com/)
* [FreePCB](http://www.freepcb.com/)
* [PCB123](http://www.pcb123.com/)
* [Advanced Circuits](http://www.4pcb.com/)
* [PCB Software and Production](http://forums.parallax.com/forums/default.aspx?f=25&m=419250)

You forgot to mention the best (IMHO), free (GPL), cross platform (MAC too) suite of programs for EDA (Electronic Design Automation), KiCAD. KiCAD has Schematic capture, PCB layout editor, Gerber viewer, footprint selector, footprint editor. autorouter, project manager, etc.; a complete suite capable of producing professional quality layouts..

iut-tice.ujf-grenoble.fr/kicad/

kicad.sourceforge.net/wiki/index.php/Main_Page

There's a large (2,5k member) active KiCad Yahoo Group here:

tech.groups.yahoo.com/group/kicad-users/

[Parallax approved Eagle parts](http://forums.parallax.com/forums/default.aspx?f=25&m=388258)

[Propeller Schematic Symbols for Express PCB](http://forums.parallax.com/forums/default.aspx?f=25&m=171786)

There is an excellent Homebrew PCB Yahoo Group with almost 5k members. Much help on EDA and fabricating your own PCBs:

tech.groups.yahoo.com/group/Homebrew_PCBs/

Photoboards: They really need testing. Exposure time varies from manufacturer to manufacturer (and with the kind of paper or transparency you have), and developing too.[*](http://forums.parallax.com/forums/default.aspx?f=25&m=396931)

Common numbers
* Reminder: Units: Parts come in imperial and metric sizes, sadly. When you give size it would be useful to have both for example: 50 mils (1.27mm), or 1.27 mm (0.05"). Or something similar.
* standard via size?
* I'd make your prop plug via's (holes) 1.02 mm or so - the standard size is just too small for a standard header.
* demo board pinouts
* protoboard dimensions
* DIP pin spacing

Members' boards
* [LucidGuppy's Eagle Schematic Reference Design](http://forums.parallax.com/forums/default.aspx?f=25&m=137879)
* [Cluso99's TriBladeProp](http://forums.parallax.com/forums/default.aspx?f=25&m=329999)
* [Phildapill's PropBoard thread](http://forums.parallax.com/forums/default.aspx?f=25&m=316328)
* [WBA Consulting's uSD datalogger](http://forums.parallax.com/forums/default.aspx?f=25&m=387459)
* [Cenlasoft's](http://forums.parallax.com/forums/default.aspx?f=25&m=394471)
* [eagletalontim: wanting to get started](http://forums.parallax.com/forums/default.aspx?f=25&m=396388)
* [Microcontrolled's mobile device development kit ideas](http://forums.parallax.com/forums/default.aspx?f=25&m=361625)
* [Sal Ammoniac's board](http://forums.parallax.com/forums/default.aspx?f=25&m=410587)

Other threads of interest
* [PCB drill bits](http://forums.parallax.com/forums/default.aspx?f=15&m=396789)
* [FTDI reset bug](http://forums.parallax.com/forums/default.aspx?f=25&m=392294)
* [buck/boost converters](http://forums.parallax.com/forums/default.aspx?f=25&m=393100)
* [I/O cycle timings](http://forums.parallax.com/forums/default.aspx?f=25&m=262581)
* [Minimal TV or VGA pins](http://forums.parallax.com/forums/default.aspx?f=25&m=340731)
* [3.3V step-up IC for Propeller apps?](http://forums.parallax.com/forums/default.aspx?f=25&m=410674)
* [The proper way to clean PCBs...before & after soldering](http://forums.parallax.com/forums/default.aspx?f=15&m=413718)
* [Advice on hot air rework station](http://forums.parallax.com/forums/default.aspx?f=15&m=406765)
* [Double sided but not... [Now a review of my new PCB Fab in a Box kit! pg 2](http://forums.parallax.com/forums/default.aspx?f=15&m=400225)
* [Looking for help with PCB assembly](http://forums.parallax.com/forums/default.aspx?f=25&m=413522)

[Rayman's PCB page](http://www.rayslogic.com/propeller/PropPCB/PCB_Boards.htm)