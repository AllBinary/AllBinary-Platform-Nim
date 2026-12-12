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
import java/lang/Short as ShortModule
export ShortModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel as GenericProfileActionScriptJPanelModule
export GenericProfileActionScriptJPanelModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel_Anon_initComponents_1 as GenericProfileActionJPanel_Anon_initComponents_1Module
export GenericProfileActionJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel_Anon_initComponents_2 as GenericProfileActionJPanel_Anon_initComponents_2Module
export GenericProfileActionJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel_Anon_initComponents_3 as GenericProfileActionJPanel_Anon_initComponents_3Module
export GenericProfileActionJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule

type
    GenericProfileActionJPanel* = ref object of JPanel
        logUtil*: LogUtil
        genericProfileAction*: GenericProfileAction
        genericProfileActionScriptJPanel*: GenericProfileActionScriptJPanel
        blankProfileActionScriptJPanel*: JPanel
        genericProfileActionScriptJScrollPane*: JScrollPane
        ifJLabel*: JLabel
        newAlwaysJButton*: JButton
        newColorAtJButton*: JButton
        newTimeIntervalJButton*: JButton

proc newGenericProfileActionJPanel*(): GenericProfileActionJPanel
proc initGenericProfileActionJPanel*(this: GenericProfileActionJPanel)
method updateProfileActionUI*(this: GenericProfileActionJPanel)
method getGenericProfileAction*(this: GenericProfileActionJPanel): GenericProfileAction {.discardable.}
method setGenericProfileAction*(this: GenericProfileActionJPanel, genericProfileAction: GenericProfileAction)
method getGenericProfileActionScriptJPanel*(this: GenericProfileActionJPanel): GenericProfileActionScriptJPanel {.discardable.}
method setGenericProfileActionScriptJPanel*(this: GenericProfileActionJPanel, genericProfileActionScriptJPanel: GenericProfileActionScriptJPanel)
method initComponents*(this: GenericProfileActionJPanel)
method newTimeIntervalJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent)
method newAlwaysJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent)
method newColorAtJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/JTreeInterfaceFactory as JTreeInterfaceFactoryModule
export JTreeInterfaceFactoryModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptCondition as AlwaysActionScriptConditionModule
export AlwaysActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptCondition as ColorAtActionScriptConditionModule
export ColorAtActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptCondition as TimeIntervalActionScriptConditionModule
export TimeIntervalActionScriptConditionModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionJPanel(this: GenericProfileActionJPanel) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    
    
    discard

proc initGenericProfileActionJPanel*(this: GenericProfileActionJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsGenericProfileActionJPanel()
        this.initComponents()

proc newGenericProfileActionJPanel*(): GenericProfileActionJPanel =
    result = jnewNamed(GenericProfileActionJPanel(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel")
    initGenericProfileActionJPanel(result)

method updateProfileActionUI*(this: GenericProfileActionJPanel) =
        this.blankProfileActionScriptJPanel.removeAll()
        let genericProfileActionScriptJPanel: GenericProfileActionScriptJPanel = newGenericProfileActionScriptJPanel()
        JTreeInterfaceFactory.getInstance().set(genericProfileActionScriptJPanel)
        this.setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel)
        this.getGenericProfileActionScriptJPanel().setGenericProfileActionScript(this.getGenericProfileAction().getGenericProfileActionScript())
        this.getGenericProfileActionScriptJPanel().updateJTree()
        var layout: GroupLayout = GroupLayout(JObject(this.blankProfileActionScriptJPanel.getLayout()))
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        this.logUtil.putF("Updated UI", this, "updateUI")

method getGenericProfileAction*(this: GenericProfileActionJPanel): GenericProfileAction {.discardable.} =
        return this.genericProfileAction

method setGenericProfileAction*(this: GenericProfileActionJPanel, genericProfileAction: GenericProfileAction) =
        this.genericProfileAction = genericProfileAction

method getGenericProfileActionScriptJPanel*(this: GenericProfileActionJPanel): GenericProfileActionScriptJPanel {.discardable.} =
        return this.genericProfileActionScriptJPanel

method setGenericProfileActionScriptJPanel*(this: GenericProfileActionJPanel, genericProfileActionScriptJPanel: GenericProfileActionScriptJPanel) =
        this.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel

method initComponents*(this: GenericProfileActionJPanel) =
        this.genericProfileActionScriptJScrollPane = newJScrollPane()
        this.blankProfileActionScriptJPanel = newJPanel()
        this.ifJLabel = newJLabel()
        this.newColorAtJButton = newJButton()
        this.newTimeIntervalJButton = newJButton()
        this.newAlwaysJButton = newJButton()
        this.setMinimumSize(newDimension(440, 275))
        this.setPreferredSize(newDimension(440, 275))
        this.genericProfileActionScriptJScrollPane.setPreferredSize(newDimension(474, 270))
        this.blankProfileActionScriptJPanel.setMinimumSize(newDimension(400, 200))
        var blankProfileActionScriptJPanelLayout: GroupLayout = newGroupLayout(this.blankProfileActionScriptJPanel)
        this.blankProfileActionScriptJPanel.setLayout(blankProfileActionScriptJPanelLayout)
        blankProfileActionScriptJPanelLayout.setHorizontalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 9996, Short.MAX_VALUE))
        blankProfileActionScriptJPanelLayout.setVerticalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 9967, Short.MAX_VALUE))
        this.genericProfileActionScriptJScrollPane.setViewportView(this.blankProfileActionScriptJPanel)
        this.ifJLabel.setText("Conditions:")
        this.newColorAtJButton.setText("Color Range At")
        this.newColorAtJButton.addActionListener(newGenericProfileActionJPanel_Anon_initComponents_1(this))
        this.newTimeIntervalJButton.setText("Time Interval")
        this.newTimeIntervalJButton.addActionListener(newGenericProfileActionJPanel_Anon_initComponents_2(this))
        this.newAlwaysJButton.setText("Always On/Off")
        this.newAlwaysJButton.addActionListener(newGenericProfileActionJPanel_Anon_initComponents_3(this))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.ifJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newColorAtJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newTimeIntervalJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newAlwaysJButton).addContainerGap(61, Short.MAX_VALUE)).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 440, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.ifJLabel, GroupLayout.PREFERRED_SIZE, 14, GroupLayout.PREFERRED_SIZE).addComponent(this.newColorAtJButton).addComponent(this.newTimeIntervalJButton).addComponent(this.newAlwaysJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE)))

method newTimeIntervalJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent) =
        this.logUtil.putF("New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed")
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(JObject(newTimeIntervalActionScriptCondition())))
        this.updateProfileActionUI()

method newAlwaysJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent) =
        this.logUtil.putF("New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed")
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(JObject(newAlwaysActionScriptCondition())))
        this.updateProfileActionUI()

method newColorAtJButtonActionPerformed*(this: GenericProfileActionJPanel, evt: ActionEvent) =
        this.logUtil.putF("New Color At Action Condition", this, "newColorAtJButtonActionPerformed")
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(JObject(newColorAtActionScriptCondition())))
        this.updateProfileActionUI()

when declared(newGenericProfileActionJPanelHook0):
    newGenericProfileActionJPanelHook0 = proc (): JPanel = newGenericProfileActionJPanel()

