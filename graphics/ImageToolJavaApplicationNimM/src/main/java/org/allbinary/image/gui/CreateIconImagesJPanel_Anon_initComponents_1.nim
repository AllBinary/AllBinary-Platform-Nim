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
import org/allbinary/image/gui/CreateIconImagesJPanel as CreateIconImagesJPanelModule
export CreateIconImagesJPanelModule

type
    CreateIconImagesJPanel_Anon_initComponents_1* = ref object of ActionListener
        jouter*: CreateIconImagesJPanel

proc newCreateIconImagesJPanel_Anon_initComponents_1*(jouter: CreateIconImagesJPanel): CreateIconImagesJPanel_Anon_initComponents_1
proc initCreateIconImagesJPanel_Anon_initComponents_1*(this: CreateIconImagesJPanel_Anon_initComponents_1, jouter: CreateIconImagesJPanel)
method actionPerformed*(this: CreateIconImagesJPanel_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/image/gui/CreateIconImagesJPanel as CreateIconImagesJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsCreateIconImagesJPanel_Anon_initComponents_1(this: CreateIconImagesJPanel_Anon_initComponents_1) =
    
    discard

proc initCreateIconImagesJPanel_Anon_initComponents_1*(this: CreateIconImagesJPanel_Anon_initComponents_1, jouter: CreateIconImagesJPanel) =
        this.initFieldsCreateIconImagesJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newCreateIconImagesJPanel_Anon_initComponents_1*(jouter: CreateIconImagesJPanel): CreateIconImagesJPanel_Anon_initComponents_1 =
    result = jnewNamed(CreateIconImagesJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.CreateIconImagesJPanel_Anon_initComponents_1")
    initCreateIconImagesJPanel_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: CreateIconImagesJPanel_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.aboveJButtonActionPerformed(evt)

