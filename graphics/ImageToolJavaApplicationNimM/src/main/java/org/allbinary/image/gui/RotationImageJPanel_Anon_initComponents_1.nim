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
import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelModule
export RotationImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    RotationImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: RotationImageJPanel

proc newRotationImageJPanel_Anon_initComponents_1*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_initComponents_1
proc initRotationImageJPanel_Anon_initComponents_1*(this: RotationImageJPanel_Anon_initComponents_1, jouter: RotationImageJPanel)
method paint*(this: RotationImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationImageJPanel_Anon_initComponents_1(this: RotationImageJPanel_Anon_initComponents_1) =
    
    discard

proc initRotationImageJPanel_Anon_initComponents_1*(this: RotationImageJPanel_Anon_initComponents_1, jouter: RotationImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsRotationImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newRotationImageJPanel_Anon_initComponents_1*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(RotationImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.RotationImageJPanel_Anon_initComponents_1")
    initRotationImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: RotationImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newRotationImageJPanel_Anon_initComponents_1Hook1):
    newRotationImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: RotationImageJPanel): JPanel = newRotationImageJPanel_Anon_initComponents_1(jouter)

