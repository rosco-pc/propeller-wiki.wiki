Here is various information about the Propeller architecture and various boards that have a Propeller on them.
----


## ![Propeller P8X32 die](files/PropDieDiagram.jpg)== 
##  
## Architecture Information 
The Propeller P8X32 chip is a multicore microcontroller. It has 8 cores, called Cogs, 32k of shared RAM, 32k of ROM, and 32 I/O pins. 
The Cogs each have their own local memory, and share access to the 32k Hub memory. They also share access to the 32 I/O pins. They, also, each have their own pair of user configurable counters with PLLs and a Video Generator that aids in driving either NTSC/PAL or VGA video outputs. 
* [[Hub RAM|Hub RAM]] - 32K Ram shared by the Cogs
* [[Cog RAM|Cog RAM]] - 512 Longs local memory per Cog
* [[Oscillator|Oscillator]] - Options and Over-Clocking
* [[Interrupts|Interrupts]] - Handling 'external signal events'
* [[Video Generator|Video Generator]] - Output Video signals
* [Propeller Data Sheet v1.4 PDF](http://www.parallax.com/sites/default/files/downloads/P8X32A-Propeller-Datasheet-v1.4.0_0.pdf)
* [Propeller Application Notes](http://www.parallax.com/downloads?title_1=an0)
##  



## Development Boards 
* [SerPlug](http://mikronauts.com/products/serplug/) an inexpensive alternative to the PropPlug - program your propeller from a serial port or USB to serial cable.
* [Chameleon PIC/AVR](http://www.chameleon-dev.com) a multi-processor "Arduino Like" system consisting of either a Microchip PIC24 16-Bit or an Atmel AVR 328P 8-Bit microcontroller and a Parallax propeller.
* [[Propeller Demo Board|Propeller Demo Board]] included in the Propeller Starter Kit
* Professional Development Board [USB](http://www.parallax.com/Store/Microcontrollers/PropellerDevelopmentBoards/tabid/514/CategoryID/73/List/0/Level/a/ProductID/515/Default.aspx?SortField=ProductName%2cProductName) & [Serial](http://www.parallax.com/Store/Microcontrollers/BASICStampDevelopmentBoards/tabid/137/CategoryID/19/List/0/SortField/0/Level/a/ProductID/123/Default.aspx) versions
* [Proto Board](http://www.parallax.com/Store/Microcontrollers/PropellerDevelopmentBoards/tabid/514/CategoryID/73/List/0/Level/a/ProductID/423/Default.aspx?SortField=ProductName%2cProductName) & [Proto Board USB](http://www.parallax.com/Store/Microcontrollers/PropellerDevelopmentBoards/tabid/514/CategoryID/73/List/0/Level/a/ProductID/509/Default.aspx?SortField=ProductName%2cProductName)
* Education Kit [40 pin DIP](http://www.parallax.com/Store/Microcontrollers/PropellerProgrammingKits/tabid/144/CategoryID/20/List/0/SortField/0/Level/a/ProductID/415/Default.aspx) & [PropStick USB](http://www.parallax.com/Store/Microcontrollers/PropellerProgrammingKits/tabid/144/CategoryID/20/List/0/SortField/0/Level/a/ProductID/506/Default.aspx) versions
* [PropRPM](http://www.parallax.com/Store/Microcontrollers/PropellerTools/tabid/143/CategoryID/19/List/0/SortField/0/Level/a/ProductID/443/Default.aspx) Rapid Prototyping Module
* [P8X32 Education Board](http://www.micro4you.com/store/parallax-propeller-p8x32/prod_40.html)
* [PropStick USB](http://www.parallax.com/Store/Microcontrollers/PropellerTools/tabid/143/CategoryID/19/List/0/SortField/0/catpageindex/2/Level/a/ProductID/411/Default.aspx)
* [Spin Stamp](http://www.parallax.com/Store/Microcontrollers/PropellerTools/tabid/143/CategoryID/19/List/0/SortField/0/catpageindex/2/Level/a/ProductID/448/Default.aspx) a Propeller chip in a stamp-like package
* [[HYDRA Game Console|HYDRA Game Console) (HGC]] included in the HYDRA Game Development Kit
* [[SpinStudio|SpinStudio]] development board and various plug-in modules that can be used with other currently available Propeller development products.
* [[HYBRID Development Kit|HYBRID Development Kit]] available as an unassembled kit or fully assembled board.
* [Hive board](http://hive-project.de/) a three-propeller design with ethernet, SRAM, SD card slot of a mostly german speaking community. Board is available as kit.
* [ The Briel PockeTerm](http://www.retrothing.com/2009/07/the-briel-pocketerm.html) available as a fully assembled board, a complete kit, or just blank PCB.
* [Propeller Platform](http://www.gadgetgangster.com/168) Arduino-style modular system.
* [Propeller Platform USB](http://gadgetgangster.com/find-a-project/56?projectnum=257) Same as the previous, but has some upgrades such as MicroSD slot and USB.
* [Propeller System Module](http://www.gadgetgangster.com/162) All-in-one with LCD display, accelerometer, SD Card Slot, and USB.
* [Morpheus: Dual Propeller SBC](http://mikronauts.com/products/morpheus/) with 512KB RAM, 1MB Flash, RTC, 256 color VGA and expansion bus,[ Mem+ 2MB](http://mikronauts.com/products/morpheus/) memory/IO expansion board with RS232 port & programming, SD card support and 16 bits digital I/O
* [Propteus: Propeller Prototyping Board](http://mikronauts.com/products/propteus/) with support for DIP Propeller, EEPROM, PropellerPlug compatible header, Reset switch, optional 4 user LED's,large prototype area, stacks on Morpheus or other Parallax boards, 12 servo headers, bussed large prototyping area.
* [Proteus](http://mikronauts.com/products/proteus/): A bussed prototyping board meant to mount on Morpheus, Propteus, Propeller Proto Board (serial and usb version) or any 4"x3" Parallax style board.
* [[SmorgasBoard 2012|smorgasboard/home]]: A collection of 23 open source propeller designs in a 11x8", tab routed PCB panel

[[I/O Bus Systems|IO Bus Systems]] for some of the above listed development boards.
[[Development Board Differences|Dev Board Differences]]- Xtals and pin usage differences between some of the above listed boards.

## Other development boards using the propeller and another processor 
* [[pPropQL|pPropQL) board. A hardware emulator of the Sinclair QL (using a MC68008]]
* [[pPropQL020|pPropQL020]] board. An extended version using a MC68EC020 microprocessor
* [[pProp040|pProp040) board. An improved version of the 020 board but with a 040 :]].