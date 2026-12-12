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
import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelModule
export ImageUnifierJPanelModule

type
    ImageUnifierJPanel_Anon_initComponents_11* = ref object of ActionListener
        jouter*: ImageUnifierJPanel

proc newImageUnifierJPanel_Anon_initComponents_11*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_11
proc initImageUnifierJPanel_Anon_initComponents_11*(this: ImageUnifierJPanel_Anon_initComponents_11, jouter: ImageUnifierJPanel)
method actionPerformed*(this: ImageUnifierJPanel_Anon_initComponents_11, evt: ActionEvent)

import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageUnifierJPanel_Anon_initComponents_11(this: ImageUnifierJPanel_Anon_initComponents_11) =
    
    discard

proc initImageUnifierJPanel_Anon_initComponents_11*(this: ImageUnifierJPanel_Anon_initComponents_11, jouter: ImageUnifierJPanel) =
        this.initFieldsImageUnifierJPanel_Anon_initComponents_11()
        this.jouter = jouter

proc newImageUnifierJPanel_Anon_initComponents_11*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_11 =
    result = jnewNamed(ImageUnifierJPanel_Anon_initComponents_11(), "org.allbinary.image.gui.ImageUnifierJPanel_Anon_initComponents_11")
    initImageUnifierJPanel_Anon_initComponents_11(result, jouter)

method actionPerformed*(this: ImageUnifierJPanel_Anon_initComponents_11, evt: ActionEvent) =
        this.jouter.jButton2ActionPerformed(evt)

