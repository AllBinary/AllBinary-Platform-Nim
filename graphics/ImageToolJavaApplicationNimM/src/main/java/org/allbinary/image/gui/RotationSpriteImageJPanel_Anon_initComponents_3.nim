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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelModule
export RotationSpriteImageJPanelModule

type
    RotationSpriteImageJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: RotationSpriteImageJPanel

proc newRotationSpriteImageJPanel_Anon_initComponents_3*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_initComponents_3
proc initRotationSpriteImageJPanel_Anon_initComponents_3*(this: RotationSpriteImageJPanel_Anon_initComponents_3, jouter: RotationSpriteImageJPanel)
method actionPerformed*(this: RotationSpriteImageJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationSpriteImageJPanel_Anon_initComponents_3(this: RotationSpriteImageJPanel_Anon_initComponents_3) =
    
    discard

proc initRotationSpriteImageJPanel_Anon_initComponents_3*(this: RotationSpriteImageJPanel_Anon_initComponents_3, jouter: RotationSpriteImageJPanel) =
        this.initFieldsRotationSpriteImageJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newRotationSpriteImageJPanel_Anon_initComponents_3*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_initComponents_3 =
    result = jnewNamed(RotationSpriteImageJPanel_Anon_initComponents_3(), "org.allbinary.image.gui.RotationSpriteImageJPanel_Anon_initComponents_3")
    initRotationSpriteImageJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: RotationSpriteImageJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.totalAngleJComboBoxActionPerformed(evt)

