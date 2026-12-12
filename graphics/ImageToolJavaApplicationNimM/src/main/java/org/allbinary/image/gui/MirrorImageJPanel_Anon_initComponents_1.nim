#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelModule
export MirrorImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    MirrorImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: MirrorImageJPanel

proc newMirrorImageJPanel_Anon_initComponents_1*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_initComponents_1
proc initMirrorImageJPanel_Anon_initComponents_1*(this: MirrorImageJPanel_Anon_initComponents_1, jouter: MirrorImageJPanel)
method paint*(this: MirrorImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMirrorImageJPanel_Anon_initComponents_1(this: MirrorImageJPanel_Anon_initComponents_1) =
    
    discard

proc initMirrorImageJPanel_Anon_initComponents_1*(this: MirrorImageJPanel_Anon_initComponents_1, jouter: MirrorImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsMirrorImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newMirrorImageJPanel_Anon_initComponents_1*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(MirrorImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.MirrorImageJPanel_Anon_initComponents_1")
    initMirrorImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: MirrorImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newMirrorImageJPanel_Anon_initComponents_1Hook1):
    newMirrorImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: MirrorImageJPanel): JPanel = newMirrorImageJPanel_Anon_initComponents_1(jouter)

