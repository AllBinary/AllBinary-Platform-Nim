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
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelModule
export GenericProfileActionJPanelModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/Panel as PanelModule
export PanelModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/RemoveActionScriptItemJPanel_Anon_initComponents_1 as RemoveActionScriptItemJPanel_Anon_initComponents_1Module
export RemoveActionScriptItemJPanel_Anon_initComponents_1Module

type
    RemoveActionScriptItemJPanel* = ref object of Panel
        logUtil*: LogUtil
        genericProfileActionJPanel*: GenericProfileActionJPanel
        profileActionScriptConditionInterface*: ProfileActionScriptConditionInterface
        removeJButton*: JButton

proc newRemoveActionScriptItemJPanel*(genericProfileActionJPanel: GenericProfileActionJPanel, profileActionScriptConditionInterface: ProfileActionScriptConditionInterface): RemoveActionScriptItemJPanel
proc initRemoveActionScriptItemJPanel*(this: RemoveActionScriptItemJPanel, genericProfileActionJPanel: GenericProfileActionJPanel, profileActionScriptConditionInterface: ProfileActionScriptConditionInterface)
method initComponents*(this: RemoveActionScriptItemJPanel)
method removeJButtonActionPerformed*(this: RemoveActionScriptItemJPanel, evt: ActionEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule


# Java field initializers run after the base initializer
proc initFieldsRemoveActionScriptItemJPanel(this: RemoveActionScriptItemJPanel) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initRemoveActionScriptItemJPanel*(this: RemoveActionScriptItemJPanel, genericProfileActionJPanel: GenericProfileActionJPanel, profileActionScriptConditionInterface: ProfileActionScriptConditionInterface) =
        when declared(initPanel): initPanel(this)
        this.initFieldsRemoveActionScriptItemJPanel()
        this.initComponents()
        this.genericProfileActionJPanel = genericProfileActionJPanel
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface

proc newRemoveActionScriptItemJPanel*(genericProfileActionJPanel: GenericProfileActionJPanel, profileActionScriptConditionInterface: ProfileActionScriptConditionInterface): RemoveActionScriptItemJPanel =
    result = jnewNamed(RemoveActionScriptItemJPanel(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel")
    initRemoveActionScriptItemJPanel(result, genericProfileActionJPanel, profileActionScriptConditionInterface)

method initComponents*(this: RemoveActionScriptItemJPanel) =
        this.removeJButton = newJButton()
        this.setLayout(newGridLayout())
        this.removeJButton.setText("Remove")
        this.removeJButton.addActionListener(newRemoveActionScriptItemJPanel_Anon_initComponents_1(this))
        this.add(this.removeJButton)

method removeJButtonActionPerformed*(this: RemoveActionScriptItemJPanel, evt: ActionEvent) =
        let genericProfileAction: GenericProfileAction = this.genericProfileActionJPanel.getGenericProfileAction()
        if (jIsNil(genericProfileAction)):
            this.logUtil.putF("GenericProfileAction was null", this, "removeJButtonActionPerformed")
            return
        genericProfileAction.getGenericProfileActionScript().removeCondition(this.profileActionScriptConditionInterface)
        this.genericProfileActionJPanel.updateProfileActionUI()

when declared(newRemoveActionScriptItemJPanelHook2):
    newRemoveActionScriptItemJPanelHook2 = proc (genericProfileActionJPanel: GenericProfileActionJPanel, profileActionScriptConditionInterface: ProfileActionScriptConditionInterface): Panel = newRemoveActionScriptItemJPanel(genericProfileActionJPanel, profileActionScriptConditionInterface)

