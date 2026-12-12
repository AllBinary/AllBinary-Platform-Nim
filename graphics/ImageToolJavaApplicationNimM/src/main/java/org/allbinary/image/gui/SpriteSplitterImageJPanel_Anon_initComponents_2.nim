#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelModule
export SpriteSplitterImageJPanelModule

type
    SpriteSplitterImageJPanel_Anon_initComponents_2* = ref object of ActionListener
        jouter*: SpriteSplitterImageJPanel

proc newSpriteSplitterImageJPanel_Anon_initComponents_2*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_initComponents_2
proc initSpriteSplitterImageJPanel_Anon_initComponents_2*(this: SpriteSplitterImageJPanel_Anon_initComponents_2, jouter: SpriteSplitterImageJPanel)
method actionPerformed*(this: SpriteSplitterImageJPanel_Anon_initComponents_2, evt: ActionEvent)

import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsSpriteSplitterImageJPanel_Anon_initComponents_2(this: SpriteSplitterImageJPanel_Anon_initComponents_2) =
    
    discard

proc initSpriteSplitterImageJPanel_Anon_initComponents_2*(this: SpriteSplitterImageJPanel_Anon_initComponents_2, jouter: SpriteSplitterImageJPanel) =
        this.initFieldsSpriteSplitterImageJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newSpriteSplitterImageJPanel_Anon_initComponents_2*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_initComponents_2 =
    result = jnewNamed(SpriteSplitterImageJPanel_Anon_initComponents_2(), "org.allbinary.image.gui.SpriteSplitterImageJPanel_Anon_initComponents_2")
    initSpriteSplitterImageJPanel_Anon_initComponents_2(result, jouter)

method actionPerformed*(this: SpriteSplitterImageJPanel_Anon_initComponents_2, evt: ActionEvent) =
        this.jouter.writeOverOriginalJCheckBoxActionPerformed(evt)

