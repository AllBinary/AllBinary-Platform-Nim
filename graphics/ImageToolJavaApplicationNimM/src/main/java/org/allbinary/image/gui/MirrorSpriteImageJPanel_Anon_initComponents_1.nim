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
import org/allbinary/image/gui/MirrorSpriteImageJPanel as MirrorSpriteImageJPanelModule
export MirrorSpriteImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    MirrorSpriteImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: MirrorSpriteImageJPanel

proc newMirrorSpriteImageJPanel_Anon_initComponents_1*(jouter: MirrorSpriteImageJPanel): MirrorSpriteImageJPanel_Anon_initComponents_1
proc initMirrorSpriteImageJPanel_Anon_initComponents_1*(this: MirrorSpriteImageJPanel_Anon_initComponents_1, jouter: MirrorSpriteImageJPanel)
method paint*(this: MirrorSpriteImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/MirrorSpriteImageJPanel as MirrorSpriteImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMirrorSpriteImageJPanel_Anon_initComponents_1(this: MirrorSpriteImageJPanel_Anon_initComponents_1) =
    
    discard

proc initMirrorSpriteImageJPanel_Anon_initComponents_1*(this: MirrorSpriteImageJPanel_Anon_initComponents_1, jouter: MirrorSpriteImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsMirrorSpriteImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newMirrorSpriteImageJPanel_Anon_initComponents_1*(jouter: MirrorSpriteImageJPanel): MirrorSpriteImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(MirrorSpriteImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.MirrorSpriteImageJPanel_Anon_initComponents_1")
    initMirrorSpriteImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: MirrorSpriteImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newMirrorSpriteImageJPanel_Anon_initComponents_1Hook1):
    newMirrorSpriteImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: MirrorSpriteImageJPanel): JPanel = newMirrorSpriteImageJPanel_Anon_initComponents_1(jouter)

