The propeller can be connected to lots of different things. 
NOTE: Links on this page have to be updated. Google searching with the old url generally leads to the updated link. 
----
* The humble [[LED|LED]]
* TV screen -- see [[NTSC Palette Mode|NTSC Palette Mode]]
* VGA monitor --
* Controller-less [[Monochrome LCD|MonoLCD640]]
* ["the safest way to interface a 5 V signal to the Propeller"](http://forums.parallax.com/forums/default.aspx?f=25&m=124837): try a 1 kOhm resistor, which limits current (and voltage) to safe amounts. For those rare cases where that isn't fast enough or powerful enough, see [interfacing 3V and 5V devices](http://www.sparkfun.com/commerce/present.php?p=Sensor-Interfacing).
* USB
** To connect to a host PC -- [" "Prop Dongle" Protoboard 1.5" x 2.75". Available"](http://forums.parallax.com/forums/default.aspx?f=25&m=194032)
** Using the Propeller as a [[USB Slave|USB Slave) ( full duplex serial ]]
** Using the Propeller as a [[USB Host|USB Host]]
* SPI to and from flash memory cards: ...
** [Out-of-order SD card access](http://forums.parallax.com/forums/default.aspx?f=25&m=202432)
** [Trying to understand the SPI object.](http://forums.parallax.com/forums/default.aspx?f=25&m=160682)
** [Using MicroSD card](http://forums.parallax.com/forums/default.aspx?f=25&m=199495)
** [the SPI Engine](http://forums.parallax.com/forums/default.aspx?f=25&m=197729&g=197831)
** ["booting" from a SD card](http://forums.parallax.com/forums/default.aspx?f=25&m=174744)
** [Which SD-MMC Card ?](http://forums.parallax.com/forums/default.aspx?f=25&m=161243) compares various flash memory card interfaces, DRAM (!), and FRAM.
** ["SD bootloader](http://forums.parallax.com/forums/default.aspx?f=25&m=155056) -- a very simple EEPROM-resident program that would allow you to pick an image file from an SD card, transfer it to RAM, and boot it. That's it -- no frills, no drivers, just a bootloader."
** ["high-speed reads and writes to an MMC card."](http://forums.parallax.com/forums/default.aspx?f=25&m=152601)
* SPI to and from other devices ... such as the MCP3208 and ADS1271 ADCs... *how?*
** ["Fastest Serial Speed?"](http://forums.parallax.com/forums/default.aspx?f=25&m=199979) suggests that it may be possible to "send" up to about 8MBaud. The fastest actual implementation: "Viewport v1.1 transfers data between pc host and propeller at 2Mbps using a single cog... full duplex."
** [ADC0831 ADC](http://forums.parallax.com/forums/default.aspx?f=25&m=192121)
** [PropNIC](http://ucontroller.com/) - Interface to a ENC28J60 - connect to a local LAN or run a webserver from a Propeller!
** [MCP2515](http://forums.parallax.com/forums/default.aspx?f=25&m=235215) - Interface to CAN Bus controller from a Propeller (schematic with object at exchange) - See PropCAN web for pictures ([Demo Board CAN I/F](http://propcan.moraco.us/DEMOBoard.html), [PropCAN](http://propcan.moraco.us/)) Follow the development of PropCAN at [turning on propCAN](http://propcandev.blogspot.com/) an engineering notebook Blog.
* SPI combinations
** [Read data from an A/D converter using SPI at 8000 samples per second; write to SD card](http://forums.parallax.com/forums/default.aspx?f=25&m=171257)
* I2C
** [I2C 12bit ADC for the Prop](http://forums.parallax.com/forums/default.aspx?f=25&m=190399)
** [[Using the Propeller as an I2C Slave Device|I2C Slave]]
* Serial ( "RS232" )
** [[Two-Resistor Serial Interface|Two-Resistor Serial Interface]]
* RFID
** [[RFID|RFID]] - With simple hardware
* Misc
** [multiple props](http://forums.parallax.com/forums/default.aspx?f=25&m=202540)
** [[PWM|PWM]] - Pulse Width Modulation
** [TCP/IP Stack for the Propeller](http://proptcp.googlecode.com/)
** hobby RC servo motors
*** hook the 3 wires up to: +5V and ground (a common ground with the propeller), and a 1 kOhm resistor from the propeller output to the servo input (as discussed above)
*** [how many servos can be controlled by one Prop?](http://forums.parallax.com/forums/default.aspx?f=25&m=227109&g=228734)
*** obtaining servo position
** [[DMX|DMX]] - a serial protocol for controlling professional stage lighting devices.
** Should we give a brief summary of the "received wisdom" of the "peripherals and interfacing" section of the ["Good thread index"](http://forums.parallax.com/forums/default.aspx?f=25&m=148376)
** Interfacing the propeller to other microprocessors (MC680X0): software [[OMU|OMU]], hardware [[pPropQL|pPropQL]] and [[pPropQL020|pPropQL020]]