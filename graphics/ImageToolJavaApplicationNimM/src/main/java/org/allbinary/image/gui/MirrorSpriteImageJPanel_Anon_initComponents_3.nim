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
import org/allbinary/image/gui/MirrorSpriteImageJPanel as MirrorSpriteImageJPanelModule
export MirrorSpriteImageJPanelModule

type
    MirrorSpriteImageJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: MirrorSpriteImageJPanel

proc newMirrorSpriteImageJPanel_Anon_initComponents_3*(jouter: MirrorSpriteImageJPanel): MirrorSpriteImageJPanel_Anon_initComponents_3
proc initMirrorSpriteImageJPanel_Anon_initComponents_3*(this: MirrorSpriteImageJPanel_Anon_initComponents_3, jouter: MirrorSpriteImageJPanel)
method actionPerformed*(this: MirrorSpriteImageJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/image/gui/MirrorSpriteImageJPanel as MirrorSpriteImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMirrorSpriteImageJPanel_Anon_initComponents_3(this: MirrorSpriteImageJPanel_Anon_initComponents_3) =
    
    discard

proc initMirrorSpriteImageJPanel_Anon_initComponents_3*(this: MirrorSpriteImageJPanel_Anon_initComponents_3, jouter: MirrorSpriteImageJPanel) =
        this.initFieldsMirrorSpriteImageJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newMirrorSpriteImageJPanel_Anon_initComponents_3*(jouter: MirrorSpriteImageJPanel): MirrorSpriteImageJPanel_Anon_initComponents_3 =
    result = jnewNamed(MirrorSpriteImageJPanel_Anon_initComponents_3(), "org.allbinary.image.gui.MirrorSpriteImageJPanel_Anon_initComponents_3")
    initMirrorSpriteImageJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: MirrorSpriteImageJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.generateJButtonActionPerformed(evt)

