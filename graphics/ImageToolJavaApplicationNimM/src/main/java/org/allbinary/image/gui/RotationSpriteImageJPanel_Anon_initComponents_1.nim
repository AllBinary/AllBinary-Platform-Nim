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
import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelModule
export RotationSpriteImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    RotationSpriteImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: RotationSpriteImageJPanel

proc newRotationSpriteImageJPanel_Anon_initComponents_1*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_initComponents_1
proc initRotationSpriteImageJPanel_Anon_initComponents_1*(this: RotationSpriteImageJPanel_Anon_initComponents_1, jouter: RotationSpriteImageJPanel)
method paint*(this: RotationSpriteImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationSpriteImageJPanel_Anon_initComponents_1(this: RotationSpriteImageJPanel_Anon_initComponents_1) =
    
    discard

proc initRotationSpriteImageJPanel_Anon_initComponents_1*(this: RotationSpriteImageJPanel_Anon_initComponents_1, jouter: RotationSpriteImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsRotationSpriteImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newRotationSpriteImageJPanel_Anon_initComponents_1*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(RotationSpriteImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.RotationSpriteImageJPanel_Anon_initComponents_1")
    initRotationSpriteImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: RotationSpriteImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newRotationSpriteImageJPanel_Anon_initComponents_1Hook1):
    newRotationSpriteImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: RotationSpriteImageJPanel): JPanel = newRotationSpriteImageJPanel_Anon_initComponents_1(jouter)

