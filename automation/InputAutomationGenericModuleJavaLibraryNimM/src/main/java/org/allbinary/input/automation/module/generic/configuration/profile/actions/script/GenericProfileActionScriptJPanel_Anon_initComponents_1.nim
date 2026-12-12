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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel as GenericProfileActionScriptJPanelModule
export GenericProfileActionScriptJPanelModule

type
    GenericProfileActionScriptJPanel_Anon_initComponents_1* = ref object of MouseAdapter
        jouter*: GenericProfileActionScriptJPanel

proc newGenericProfileActionScriptJPanel_Anon_initComponents_1*(jouter: GenericProfileActionScriptJPanel): GenericProfileActionScriptJPanel_Anon_initComponents_1
proc initGenericProfileActionScriptJPanel_Anon_initComponents_1*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, jouter: GenericProfileActionScriptJPanel)
method mouseClicked*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, evt: MouseEvent)
method mouseReleased*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, evt: MouseEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel as GenericProfileActionScriptJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionScriptJPanel_Anon_initComponents_1(this: GenericProfileActionScriptJPanel_Anon_initComponents_1) =
    
    discard

proc initGenericProfileActionScriptJPanel_Anon_initComponents_1*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, jouter: GenericProfileActionScriptJPanel) =
        when declared(initMouseAdapter): initMouseAdapter(this)
        this.initFieldsGenericProfileActionScriptJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newGenericProfileActionScriptJPanel_Anon_initComponents_1*(jouter: GenericProfileActionScriptJPanel): GenericProfileActionScriptJPanel_Anon_initComponents_1 =
    result = jnewNamed(GenericProfileActionScriptJPanel_Anon_initComponents_1(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel_Anon_initComponents_1")
    initGenericProfileActionScriptJPanel_Anon_initComponents_1(result, jouter)

method mouseClicked*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, evt: MouseEvent) =
        this.jouter.actionScriptJTreeMouseClicked(evt)

method mouseReleased*(this: GenericProfileActionScriptJPanel_Anon_initComponents_1, evt: MouseEvent) =
        this.jouter.actionScriptJTreeMouseReleased(evt)

when declared(newGenericProfileActionScriptJPanel_Anon_initComponents_1Hook1):
    newGenericProfileActionScriptJPanel_Anon_initComponents_1Hook1 = proc (jouter: GenericProfileActionScriptJPanel): MouseAdapter = newGenericProfileActionScriptJPanel_Anon_initComponents_1(jouter)

