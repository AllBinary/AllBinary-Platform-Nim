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
import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelModule
export CanvasImageJPanelModule

type
    CanvasImageJPanel_Anon_initComponents_5* = ref object of ActionListener
        jouter*: CanvasImageJPanel

proc newCanvasImageJPanel_Anon_initComponents_5*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_initComponents_5
proc initCanvasImageJPanel_Anon_initComponents_5*(this: CanvasImageJPanel_Anon_initComponents_5, jouter: CanvasImageJPanel)
method actionPerformed*(this: CanvasImageJPanel_Anon_initComponents_5, evt: ActionEvent)

import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsCanvasImageJPanel_Anon_initComponents_5(this: CanvasImageJPanel_Anon_initComponents_5) =
    
    discard

proc initCanvasImageJPanel_Anon_initComponents_5*(this: CanvasImageJPanel_Anon_initComponents_5, jouter: CanvasImageJPanel) =
        this.initFieldsCanvasImageJPanel_Anon_initComponents_5()
        this.jouter = jouter

proc newCanvasImageJPanel_Anon_initComponents_5*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_initComponents_5 =
    result = jnewNamed(CanvasImageJPanel_Anon_initComponents_5(), "org.allbinary.image.gui.CanvasImageJPanel_Anon_initComponents_5")
    initCanvasImageJPanel_Anon_initComponents_5(result, jouter)

method actionPerformed*(this: CanvasImageJPanel_Anon_initComponents_5, evt: ActionEvent) =
        this.jouter.widthReductionTextField1ActionPerformed(evt)

