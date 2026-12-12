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
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelModule
export GenericProfileActionsJPanelModule

type
    GenericProfileActionsJPanel_Anon_initComponents_1* = ref object of ActionListener
        jouter*: GenericProfileActionsJPanel

proc newGenericProfileActionsJPanel_Anon_initComponents_1*(jouter: GenericProfileActionsJPanel): GenericProfileActionsJPanel_Anon_initComponents_1
proc initGenericProfileActionsJPanel_Anon_initComponents_1*(this: GenericProfileActionsJPanel_Anon_initComponents_1, jouter: GenericProfileActionsJPanel)
method actionPerformed*(this: GenericProfileActionsJPanel_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionsJPanel_Anon_initComponents_1(this: GenericProfileActionsJPanel_Anon_initComponents_1) =
    
    discard

proc initGenericProfileActionsJPanel_Anon_initComponents_1*(this: GenericProfileActionsJPanel_Anon_initComponents_1, jouter: GenericProfileActionsJPanel) =
        this.initFieldsGenericProfileActionsJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newGenericProfileActionsJPanel_Anon_initComponents_1*(jouter: GenericProfileActionsJPanel): GenericProfileActionsJPanel_Anon_initComponents_1 =
    result = jnewNamed(GenericProfileActionsJPanel_Anon_initComponents_1(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_Anon_initComponents_1")
    initGenericProfileActionsJPanel_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: GenericProfileActionsJPanel_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.okNewProfileActionJButtonActionPerformed(evt)

