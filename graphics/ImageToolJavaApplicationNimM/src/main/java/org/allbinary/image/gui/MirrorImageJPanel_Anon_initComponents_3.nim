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
import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelModule
export MirrorImageJPanelModule

type
    MirrorImageJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: MirrorImageJPanel

proc newMirrorImageJPanel_Anon_initComponents_3*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_initComponents_3
proc initMirrorImageJPanel_Anon_initComponents_3*(this: MirrorImageJPanel_Anon_initComponents_3, jouter: MirrorImageJPanel)
method actionPerformed*(this: MirrorImageJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMirrorImageJPanel_Anon_initComponents_3(this: MirrorImageJPanel_Anon_initComponents_3) =
    
    discard

proc initMirrorImageJPanel_Anon_initComponents_3*(this: MirrorImageJPanel_Anon_initComponents_3, jouter: MirrorImageJPanel) =
        this.initFieldsMirrorImageJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newMirrorImageJPanel_Anon_initComponents_3*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_initComponents_3 =
    result = jnewNamed(MirrorImageJPanel_Anon_initComponents_3(), "org.allbinary.image.gui.MirrorImageJPanel_Anon_initComponents_3")
    initMirrorImageJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: MirrorImageJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.renameJRadioButtonActionPerformed(evt)

