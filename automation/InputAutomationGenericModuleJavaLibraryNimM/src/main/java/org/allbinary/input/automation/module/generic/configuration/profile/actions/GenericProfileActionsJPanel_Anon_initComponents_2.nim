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
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelModule
export GenericProfileActionsJPanelModule

type
    GenericProfileActionsJPanel_Anon_initComponents_2* = ref object of ListSelectionListener
        jouter*: GenericProfileActionsJPanel

proc newGenericProfileActionsJPanel_Anon_initComponents_2*(jouter: GenericProfileActionsJPanel): GenericProfileActionsJPanel_Anon_initComponents_2
proc initGenericProfileActionsJPanel_Anon_initComponents_2*(this: GenericProfileActionsJPanel_Anon_initComponents_2, jouter: GenericProfileActionsJPanel)
method valueChanged*(this: GenericProfileActionsJPanel_Anon_initComponents_2, evt: ListSelectionEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionsJPanel_Anon_initComponents_2(this: GenericProfileActionsJPanel_Anon_initComponents_2) =
    
    discard

proc initGenericProfileActionsJPanel_Anon_initComponents_2*(this: GenericProfileActionsJPanel_Anon_initComponents_2, jouter: GenericProfileActionsJPanel) =
        this.initFieldsGenericProfileActionsJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newGenericProfileActionsJPanel_Anon_initComponents_2*(jouter: GenericProfileActionsJPanel): GenericProfileActionsJPanel_Anon_initComponents_2 =
    result = jnewNamed(GenericProfileActionsJPanel_Anon_initComponents_2(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_Anon_initComponents_2")
    initGenericProfileActionsJPanel_Anon_initComponents_2(result, jouter)

method valueChanged*(this: GenericProfileActionsJPanel_Anon_initComponents_2, evt: ListSelectionEvent) =
        this.jouter.genericProfileActionsJListValueChanged(evt)

