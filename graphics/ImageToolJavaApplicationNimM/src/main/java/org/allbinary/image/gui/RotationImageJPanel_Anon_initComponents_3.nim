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
import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelModule
export RotationImageJPanelModule

type
    RotationImageJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: RotationImageJPanel

proc newRotationImageJPanel_Anon_initComponents_3*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_initComponents_3
proc initRotationImageJPanel_Anon_initComponents_3*(this: RotationImageJPanel_Anon_initComponents_3, jouter: RotationImageJPanel)
method actionPerformed*(this: RotationImageJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationImageJPanel_Anon_initComponents_3(this: RotationImageJPanel_Anon_initComponents_3) =
    
    discard

proc initRotationImageJPanel_Anon_initComponents_3*(this: RotationImageJPanel_Anon_initComponents_3, jouter: RotationImageJPanel) =
        this.initFieldsRotationImageJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newRotationImageJPanel_Anon_initComponents_3*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_initComponents_3 =
    result = jnewNamed(RotationImageJPanel_Anon_initComponents_3(), "org.allbinary.image.gui.RotationImageJPanel_Anon_initComponents_3")
    initRotationImageJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: RotationImageJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.totalAngleJComboBoxActionPerformed(evt)

