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
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelModule
export ResizeImageJPanelModule

type
    ResizeImageJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: ResizeImageJPanel

proc newResizeImageJPanel_Anon_initComponents_3*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_initComponents_3
proc initResizeImageJPanel_Anon_initComponents_3*(this: ResizeImageJPanel_Anon_initComponents_3, jouter: ResizeImageJPanel)
method actionPerformed*(this: ResizeImageJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsResizeImageJPanel_Anon_initComponents_3(this: ResizeImageJPanel_Anon_initComponents_3) =
    
    discard

proc initResizeImageJPanel_Anon_initComponents_3*(this: ResizeImageJPanel_Anon_initComponents_3, jouter: ResizeImageJPanel) =
        this.initFieldsResizeImageJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newResizeImageJPanel_Anon_initComponents_3*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_initComponents_3 =
    result = jnewNamed(ResizeImageJPanel_Anon_initComponents_3(), "org.allbinary.image.gui.ResizeImageJPanel_Anon_initComponents_3")
    initResizeImageJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: ResizeImageJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.adjustFor16AboveJButtonActionPerformed(evt)

