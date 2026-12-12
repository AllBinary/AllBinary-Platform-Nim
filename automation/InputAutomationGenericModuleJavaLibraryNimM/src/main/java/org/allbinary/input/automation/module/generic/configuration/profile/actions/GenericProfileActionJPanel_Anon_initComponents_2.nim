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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelModule
export GenericProfileActionJPanelModule

type
    GenericProfileActionJPanel_Anon_initComponents_2* = ref object of ActionListener
        jouter*: GenericProfileActionJPanel

proc newGenericProfileActionJPanel_Anon_initComponents_2*(jouter: GenericProfileActionJPanel): GenericProfileActionJPanel_Anon_initComponents_2
proc initGenericProfileActionJPanel_Anon_initComponents_2*(this: GenericProfileActionJPanel_Anon_initComponents_2, jouter: GenericProfileActionJPanel)
method actionPerformed*(this: GenericProfileActionJPanel_Anon_initComponents_2, evt: ActionEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionJPanel_Anon_initComponents_2(this: GenericProfileActionJPanel_Anon_initComponents_2) =
    
    discard

proc initGenericProfileActionJPanel_Anon_initComponents_2*(this: GenericProfileActionJPanel_Anon_initComponents_2, jouter: GenericProfileActionJPanel) =
        this.initFieldsGenericProfileActionJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newGenericProfileActionJPanel_Anon_initComponents_2*(jouter: GenericProfileActionJPanel): GenericProfileActionJPanel_Anon_initComponents_2 =
    result = jnewNamed(GenericProfileActionJPanel_Anon_initComponents_2(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel_Anon_initComponents_2")
    initGenericProfileActionJPanel_Anon_initComponents_2(result, jouter)

method actionPerformed*(this: GenericProfileActionJPanel_Anon_initComponents_2, evt: ActionEvent) =
        this.jouter.newTimeIntervalJButtonActionPerformed(evt)

