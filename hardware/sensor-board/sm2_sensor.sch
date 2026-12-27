<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.6.2">
<drawing>
<settings><setting alwaysvectorfont="no"/><setting verticaltext="up"/></settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="yes" active="yes"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="yes"/>
<layer number="17" name="Pads" color="2" fill="1" visible="yes" active="yes"/>
<layer number="18" name="Vias" color="2" fill="1" visible="yes" active="yes"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="yes" active="yes"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="yes" active="yes"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="yes"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="yes" active="yes"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="yes" active="yes"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="yes" active="yes"/>
<layer number="25" name="tNames" color="7" fill="1" visible="yes" active="yes"/>
<layer number="26" name="bNames" color="7" fill="1" visible="yes" active="yes"/>
<layer number="27" name="tValues" color="7" fill="1" visible="yes" active="yes"/>
<layer number="28" name="bValues" color="7" fill="1" visible="yes" active="yes"/>
<layer number="29" name="tStop" color="7" fill="1" visible="yes" active="yes"/>
<layer number="30" name="bStop" color="7" fill="1" visible="yes" active="yes"/>
<layer number="31" name="tCream" color="7" fill="1" visible="yes" active="yes"/>
<layer number="32" name="bCream" color="7" fill="1" visible="yes" active="yes"/>
<layer number="35" name="tGlue" color="7" fill="1" visible="yes" active="yes"/>
<layer number="36" name="bGlue" color="7" fill="1" visible="yes" active="yes"/>
<layer number="39" name="tKeepout" color="4" fill="1" visible="yes" active="yes"/>
<layer number="40" name="bKeepout" color="1" fill="1" visible="yes" active="yes"/>
<layer number="41" name="tRestrict" color="4" fill="1" visible="yes" active="yes"/>
<layer number="42" name="bRestrict" color="1" fill="1" visible="yes" active="yes"/>
<layer number="43" name="vRestrict" color="2" fill="1" visible="yes" active="yes"/>
<layer number="44" name="Drills" color="7" fill="1" visible="yes" active="yes"/>
<layer number="45" name="Holes" color="7" fill="1" visible="yes" active="yes"/>
<layer number="46" name="Milling" color="3" fill="1" visible="yes" active="yes"/>
<layer number="47" name="Measures" color="7" fill="1" visible="yes" active="yes"/>
<layer number="48" name="Document" color="7" fill="1" visible="yes" active="yes"/>
<layer number="49" name="Reference" color="7" fill="1" visible="yes" active="yes"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="yes"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="yes" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="sm2">
<description>3D mouse sensor board parts (generated)</description>
<packages>
<package name="TSOP6">
<smd name="1" x="-1.35" y="0.95" dx="0.9" dy="0.6" layer="1"/>
<smd name="2" x="-1.35" y="0" dx="0.9" dy="0.6" layer="1"/>
<smd name="3" x="-1.35" y="-0.95" dx="0.9" dy="0.6" layer="1"/>
<smd name="4" x="1.35" y="-0.95" dx="0.9" dy="0.6" layer="1"/>
<smd name="5" x="1.35" y="0" dx="0.9" dy="0.6" layer="1"/>
<smd name="6" x="1.35" y="0.95" dx="0.9" dy="0.6" layer="1"/>
<wire x1="-0.8" y1="1.45" x2="0.8" y2="1.45" width="0.127" layer="21"/>
<wire x1="-0.8" y1="-1.45" x2="0.8" y2="-1.45" width="0.127" layer="21"/>
<circle x="-0.55" y="1.0" radius="0.12" width="0.2" layer="21"/>
<wire x1="-0.8" y1="1.45" x2="-0.8" y2="-1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="1.45" x2="0.8" y2="-1.45" width="0.1" layer="51"/>
<text x="0" y="1.95" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
</package>
<package name="C0402">
<smd name="1" x="-0.5" y="0" dx="0.6" dy="0.6" layer="1"/>
<smd name="2" x="0.5" y="0" dx="0.6" dy="0.6" layer="1"/>
<text x="0" y="1" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
</package>
<package name="R0402">
<smd name="1" x="-0.5" y="0" dx="0.6" dy="0.6" layer="1"/>
<smd name="2" x="0.5" y="0" dx="0.6" dy="0.6" layer="1"/>
<text x="0" y="1" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
</package>
<package name="PADS4">
<pad name="1" x="-3.81" y="0" drill="1" diameter="1.7" shape="square"/>
<pad name="2" x="-1.27" y="0" drill="1" diameter="1.7"/>
<pad name="3" x="1.27" y="0" drill="1" diameter="1.7"/>
<pad name="4" x="3.81" y="0" drill="1" diameter="1.7"/>
<text x="0" y="1" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
</package>
</packages><symbols>
<symbol name="TLE493D">
<wire x1="-7.62" y1="5.08" x2="7.62" y2="5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="-5.08" x2="-7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="-7.62" y1="-5.08" x2="-7.62" y2="5.08" width="0.254" layer="94"/>
<pin name="SCL/INT" x="-10.16" y="2.54" length="short"/>
<pin name="VDD" x="-10.16" y="0" length="short"/>
<pin name="SDA" x="-10.16" y="-2.54" length="short"/>
<pin name="GND_1" x="10.16" y="2.54" length="short" rot="R180"/>
<pin name="GND_2" x="10.16" y="0" length="short" rot="R180"/>
<pin name="GND_3" x="10.16" y="-2.54" length="short" rot="R180"/>
<text x="-7.62" y="5.842" size="1.778" layer="95">&gt;NAME</text>
<text x="-7.62" y="-7.62" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="C">
<wire x1="-2.54" y1="0.762" x2="2.54" y2="0.762" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.762" x2="2.54" y2="-0.762" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" rot="R180"/>
<text x="-2.54" y="1.524" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.54" y="-3.302" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="R">
<wire x1="-2.54" y1="0.762" x2="2.54" y2="0.762" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.762" x2="2.54" y2="-0.762" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" rot="R180"/>
<text x="-2.54" y="1.524" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.54" y="-3.302" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="HDR4">
<wire x1="-2.54" y1="-7.62" x2="2.54" y2="-7.62" width="0.254" layer="94"/>
<wire x1="2.54" y1="-7.62" x2="2.54" y2="5.08" width="0.254" layer="94"/>
<wire x1="2.54" y1="5.08" x2="-2.54" y2="5.08" width="0.254" layer="94"/>
<wire x1="-2.54" y1="5.08" x2="-2.54" y2="-7.62" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="2.54" length="short"/>
<pin name="2" x="-5.08" y="0" length="short"/>
<pin name="3" x="-5.08" y="-2.54" length="short"/>
<pin name="4" x="-5.08" y="-5.08" length="short"/>
<text x="-2.54" y="5.842" size="1.778" layer="95">&gt;NAME</text>
</symbol>
</symbols><devicesets>
<deviceset name="TLE493D-W2B6" prefix="U"><description>Infineon 3D Hall sensor, I2C, TSOP6. A0..A3 variants have different factory I2C addresses.</description><gates><gate name="G$1" symbol="TLE493D" x="0" y="0"/></gates><devices><device name="" package="TSOP6"><connects>
<connect gate="G$1" pin="SCL/INT" pad="1"/>
<connect gate="G$1" pin="GND_1" pad="2"/>
<connect gate="G$1" pin="GND_2" pad="3"/>
<connect gate="G$1" pin="VDD" pad="4"/>
<connect gate="G$1" pin="GND_3" pad="5"/>
<connect gate="G$1" pin="SDA" pad="6"/>
</connects><technologies><technology name=""><attribute name="MPN" value=""/></technology></technologies></device></devices></deviceset>
<deviceset name="C0402" prefix="C" uservalue="yes"><gates><gate name="G$1" symbol="C" x="0" y="0"/></gates><devices><device name="" package="C0402"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="R0402" prefix="R" uservalue="yes"><gates><gate name="G$1" symbol="R" x="0" y="0"/></gates><devices><device name="" package="R0402"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="WIREPADS4" prefix="JP"><gates><gate name="G$1" symbol="HDR4" x="0" y="0"/></gates><devices><device name="" package="PADS4"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
</devicesets></library>
</libraries>
<attributes/><variantdefs/><classes><class number="0" name="default" width="0" drill="0"/></classes>
<parts>
<part name="U1" library="sm2" deviceset="TLE493D-W2B6" device="" value="TLE493D-W2B6-A0"><attribute name="MPN" value="TLE493DW2B6A0HTSA1"/></part>
<part name="C1" library="sm2" deviceset="C0402" device="" value="100nF"></part>
<part name="U2" library="sm2" deviceset="TLE493D-W2B6" device="" value="TLE493D-W2B6-A1"><attribute name="MPN" value="TLE493DW2B6A1HTSA1"/></part>
<part name="C2" library="sm2" deviceset="C0402" device="" value="100nF"></part>
<part name="U3" library="sm2" deviceset="TLE493D-W2B6" device="" value="TLE493D-W2B6-A2"><attribute name="MPN" value="TLE493DW2B6A2HTSA1"/></part>
<part name="C3" library="sm2" deviceset="C0402" device="" value="100nF"></part>
<part name="R1" library="sm2" deviceset="R0402" device="" value="4.7k"></part>
<part name="R2" library="sm2" deviceset="R0402" device="" value="4.7k"></part>
<part name="JP1" library="sm2" deviceset="WIREPADS4" device="" value="STEMMA-QT"></part>
</parts><sheets><sheet><plain><text x="0" y="60" size="2.54" layer="97">3D mouse sensor board (generated by SM2/pcb/gen_eagle.py)</text></plain><instances>
<instance part="U1" gate="G$1" x="0" y="20.32"/>
<instance part="C1" gate="G$1" x="50.8" y="20.32"/>
<instance part="U2" gate="G$1" x="0" y="0"/>
<instance part="C2" gate="G$1" x="50.8" y="0"/>
<instance part="U3" gate="G$1" x="0" y="-20.32"/>
<instance part="C3" gate="G$1" x="50.8" y="-20.32"/>
<instance part="R1" gate="G$1" x="71.12" y="25.4"/>
<instance part="R2" gate="G$1" x="71.12" y="10.16"/>
<instance part="JP1" gate="G$1" x="99.06" y="30.48"/>
</instances><busses/><nets>
<net name="SCL" class="0">
<segment><pinref part="U1" gate="G$1" pin="SCL/INT"/><wire x1="-10.16" y1="22.86" x2="-12.7" y2="22.86" width="0.1524" layer="91"/><label x="-12.7" y="22.86" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U2" gate="G$1" pin="SCL/INT"/><wire x1="-10.16" y1="2.54" x2="-12.7" y2="2.54" width="0.1524" layer="91"/><label x="-12.7" y="2.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U3" gate="G$1" pin="SCL/INT"/><wire x1="-10.16" y1="-17.78" x2="-12.7" y2="-17.78" width="0.1524" layer="91"/><label x="-12.7" y="-17.78" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R2" gate="G$1" pin="2"/><wire x1="76.2" y1="10.16" x2="78.74" y2="10.16" width="0.1524" layer="91"/><label x="78.74" y="10.16" size="1.27" layer="95"/></segment>
<segment><pinref part="JP1" gate="G$1" pin="4"/><wire x1="93.98" y1="25.4" x2="91.44" y2="25.4" width="0.1524" layer="91"/><label x="91.44" y="25.4" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="GND" class="0">
<segment><pinref part="U1" gate="G$1" pin="GND_1"/><wire x1="10.16" y1="22.86" x2="12.7" y2="22.86" width="0.1524" layer="91"/><label x="12.7" y="22.86" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="GND_2"/><wire x1="10.16" y1="20.32" x2="12.7" y2="20.32" width="0.1524" layer="91"/><label x="12.7" y="20.32" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="GND_3"/><wire x1="10.16" y1="17.78" x2="12.7" y2="17.78" width="0.1524" layer="91"/><label x="12.7" y="17.78" size="1.27" layer="95"/></segment>
<segment><pinref part="C1" gate="G$1" pin="2"/><wire x1="55.88" y1="20.32" x2="58.42" y2="20.32" width="0.1524" layer="91"/><label x="58.42" y="20.32" size="1.27" layer="95"/></segment>
<segment><pinref part="U2" gate="G$1" pin="GND_1"/><wire x1="10.16" y1="2.54" x2="12.7" y2="2.54" width="0.1524" layer="91"/><label x="12.7" y="2.54" size="1.27" layer="95"/></segment>
<segment><pinref part="U2" gate="G$1" pin="GND_2"/><wire x1="10.16" y1="0" x2="12.7" y2="0" width="0.1524" layer="91"/><label x="12.7" y="0" size="1.27" layer="95"/></segment>
<segment><pinref part="U2" gate="G$1" pin="GND_3"/><wire x1="10.16" y1="-2.54" x2="12.7" y2="-2.54" width="0.1524" layer="91"/><label x="12.7" y="-2.54" size="1.27" layer="95"/></segment>
<segment><pinref part="C2" gate="G$1" pin="2"/><wire x1="55.88" y1="0" x2="58.42" y2="0" width="0.1524" layer="91"/><label x="58.42" y="0" size="1.27" layer="95"/></segment>
<segment><pinref part="U3" gate="G$1" pin="GND_1"/><wire x1="10.16" y1="-17.78" x2="12.7" y2="-17.78" width="0.1524" layer="91"/><label x="12.7" y="-17.78" size="1.27" layer="95"/></segment>
<segment><pinref part="U3" gate="G$1" pin="GND_2"/><wire x1="10.16" y1="-20.32" x2="12.7" y2="-20.32" width="0.1524" layer="91"/><label x="12.7" y="-20.32" size="1.27" layer="95"/></segment>
<segment><pinref part="U3" gate="G$1" pin="GND_3"/><wire x1="10.16" y1="-22.86" x2="12.7" y2="-22.86" width="0.1524" layer="91"/><label x="12.7" y="-22.86" size="1.27" layer="95"/></segment>
<segment><pinref part="C3" gate="G$1" pin="2"/><wire x1="55.88" y1="-20.32" x2="58.42" y2="-20.32" width="0.1524" layer="91"/><label x="58.42" y="-20.32" size="1.27" layer="95"/></segment>
<segment><pinref part="JP1" gate="G$1" pin="1"/><wire x1="93.98" y1="33.02" x2="91.44" y2="33.02" width="0.1524" layer="91"/><label x="91.44" y="33.02" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="3V3" class="0">
<segment><pinref part="U1" gate="G$1" pin="VDD"/><wire x1="-10.16" y1="20.32" x2="-12.7" y2="20.32" width="0.1524" layer="91"/><label x="-12.7" y="20.32" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C1" gate="G$1" pin="1"/><wire x1="45.72" y1="20.32" x2="43.18" y2="20.32" width="0.1524" layer="91"/><label x="43.18" y="20.32" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U2" gate="G$1" pin="VDD"/><wire x1="-10.16" y1="0" x2="-12.7" y2="0" width="0.1524" layer="91"/><label x="-12.7" y="0" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C2" gate="G$1" pin="1"/><wire x1="45.72" y1="0" x2="43.18" y2="0" width="0.1524" layer="91"/><label x="43.18" y="0" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U3" gate="G$1" pin="VDD"/><wire x1="-10.16" y1="-20.32" x2="-12.7" y2="-20.32" width="0.1524" layer="91"/><label x="-12.7" y="-20.32" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C3" gate="G$1" pin="1"/><wire x1="45.72" y1="-20.32" x2="43.18" y2="-20.32" width="0.1524" layer="91"/><label x="43.18" y="-20.32" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R1" gate="G$1" pin="1"/><wire x1="66.04" y1="25.4" x2="63.5" y2="25.4" width="0.1524" layer="91"/><label x="63.5" y="25.4" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R2" gate="G$1" pin="1"/><wire x1="66.04" y1="10.16" x2="63.5" y2="10.16" width="0.1524" layer="91"/><label x="63.5" y="10.16" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="JP1" gate="G$1" pin="2"/><wire x1="93.98" y1="30.48" x2="91.44" y2="30.48" width="0.1524" layer="91"/><label x="91.44" y="30.48" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SDA" class="0">
<segment><pinref part="U1" gate="G$1" pin="SDA"/><wire x1="-10.16" y1="17.78" x2="-12.7" y2="17.78" width="0.1524" layer="91"/><label x="-12.7" y="17.78" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U2" gate="G$1" pin="SDA"/><wire x1="-10.16" y1="-2.54" x2="-12.7" y2="-2.54" width="0.1524" layer="91"/><label x="-12.7" y="-2.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U3" gate="G$1" pin="SDA"/><wire x1="-10.16" y1="-22.86" x2="-12.7" y2="-22.86" width="0.1524" layer="91"/><label x="-12.7" y="-22.86" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R1" gate="G$1" pin="2"/><wire x1="76.2" y1="25.4" x2="78.74" y2="25.4" width="0.1524" layer="91"/><label x="78.74" y="25.4" size="1.27" layer="95"/></segment>
<segment><pinref part="JP1" gate="G$1" pin="3"/><wire x1="93.98" y1="27.94" x2="91.44" y2="27.94" width="0.1524" layer="91"/><label x="91.44" y="27.94" size="1.27" layer="95" rot="R180"/></segment>
</net>
</nets></sheet></sheets></schematic></drawing></eagle>