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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel as ImageActionScriptOutputJPanelModule
export ImageActionScriptOutputJPanelModule

type
    ImageActionScriptOutputJPanel_Anon_initComponents_4* = ref object of ActionListener
        jouter*: ImageActionScriptOutputJPanel

proc newImageActionScriptOutputJPanel_Anon_initComponents_4*(jouter: ImageActionScriptOutputJPanel): ImageActionScriptOutputJPanel_Anon_initComponents_4
proc initImageActionScriptOutputJPanel_Anon_initComponents_4*(this: ImageActionScriptOutputJPanel_Anon_initComponents_4, jouter: ImageActionScriptOutputJPanel)
method actionPerformed*(this: ImageActionScriptOutputJPanel_Anon_initComponents_4, evt: ActionEvent)

import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel as ImageActionScriptOutputJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageActionScriptOutputJPanel_Anon_initComponents_4(this: ImageActionScriptOutputJPanel_Anon_initComponents_4) =
    
    discard

proc initImageActionScriptOutputJPanel_Anon_initComponents_4*(this: ImageActionScriptOutputJPanel_Anon_initComponents_4, jouter: ImageActionScriptOutputJPanel) =
        this.initFieldsImageActionScriptOutputJPanel_Anon_initComponents_4()
        this.jouter = jouter

proc newImageActionScriptOutputJPanel_Anon_initComponents_4*(jouter: ImageActionScriptOutputJPanel): ImageActionScriptOutputJPanel_Anon_initComponents_4 =
    result = jnewNamed(ImageActionScriptOutputJPanel_Anon_initComponents_4(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_Anon_initComponents_4")
    initImageActionScriptOutputJPanel_Anon_initComponents_4(result, jouter)

method actionPerformed*(this: ImageActionScriptOutputJPanel_Anon_initComponents_4, evt: ActionEvent) =
        this.jouter.capturedImageActionJButtonActionPerformed(evt)

