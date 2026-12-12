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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel_Anon_initComponents_1 as GenericProfileActionsJPanel_Anon_initComponents_1Module
export GenericProfileActionsJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel_Anon_initComponents_2 as GenericProfileActionsJPanel_Anon_initComponents_2Module
export GenericProfileActionsJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel_Anon_initComponents_3 as GenericProfileActionsJPanel_Anon_initComponents_3Module
export GenericProfileActionsJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel_Anon_initComponents_4 as GenericProfileActionsJPanel_Anon_initComponents_4Module
export GenericProfileActionsJPanel_Anon_initComponents_4Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel_Anon_initComponents_5 as GenericProfileActionsJPanel_Anon_initComponents_5Module
export GenericProfileActionsJPanel_Anon_initComponents_5Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions as GenericProfileActionsModule
export GenericProfileActionsModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelModule
export GenericProfileActionJPanelModule

type
    GenericProfileActionsJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        genericProfileActions*: GenericProfileActions
        genericProfileActionJPanel*: GenericProfileActionJPanel
        blankGenericProfileActionJPanel*: JPanel
        deleteActionJButton*: JButton
        genericProfileActionsJList*: JList
        genericProfileActionsJPanel*: JPanel
        genericProfileActionsJScrollPane*: JScrollPane
        newActionJButton*: JButton
        newProfileActionJDialog*: JDialog
        newProfileActionJLabel*: JLabel
        newProfileActionJTextField*: JTextField
        okNewProfileActionJButton*: JButton
        saveJButton*: JButton

proc newGenericProfileActionsJPanel*(): GenericProfileActionsJPanel
proc initGenericProfileActionsJPanel*(this: GenericProfileActionsJPanel)
method initComponents*(this: GenericProfileActionsJPanel)
method setModel*(this: GenericProfileActionsJPanel)
method saveJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent)
method updateProfileActionUI*(this: GenericProfileActionsJPanel, profileActionNameString: string)
method genericProfileActionsJListValueChanged*(this: GenericProfileActionsJPanel, evt: ListSelectionEvent)
method okNewProfileActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent)
method deleteActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent)
method selectFirstElement*(this: GenericProfileActionsJPanel)
method getGenericProfileActionJPanel*(this: GenericProfileActionsJPanel): GenericProfileActionJPanel {.discardable.}
method setGenericProfileActionJPanel*(this: GenericProfileActionsJPanel, genericProfileActionJPanel: GenericProfileActionJPanel)
method getGenericProfileActions*(this: GenericProfileActionsJPanel): GenericProfileActions {.discardable.}
method setGenericProfileActions*(this: GenericProfileActionsJPanel, genericProfileActions: GenericProfileActions)
method newActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent)

import org/allbinary/input/automation/module/DefaultListModelHelper as DefaultListModelHelperModule
export DefaultListModelHelperModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionsJPanel(this: GenericProfileActionsJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initGenericProfileActionsJPanel*(this: GenericProfileActionsJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsGenericProfileActionsJPanel()
        this.initComponents()

proc newGenericProfileActionsJPanel*(): GenericProfileActionsJPanel =
    result = jnewNamed(GenericProfileActionsJPanel(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel")
    initGenericProfileActionsJPanel(result)

method initComponents*(this: GenericProfileActionsJPanel) =
        this.newProfileActionJDialog = newJDialog()
        this.newProfileActionJLabel = newJLabel()
        this.okNewProfileActionJButton = newJButton()
        this.newProfileActionJTextField = newJTextField()
        this.genericProfileActionsJPanel = newJPanel()
        this.genericProfileActionsJScrollPane = newJScrollPane()
        this.genericProfileActionsJList = newJList()
        this.newActionJButton = newJButton()
        this.deleteActionJButton = newJButton()
        this.saveJButton = newJButton()
        this.blankGenericProfileActionJPanel = newJPanel()
        this.newProfileActionJDialog.setMinimumSize(newDimension(250, 150))
        this.newProfileActionJDialog.setResizable(false)
        this.newProfileActionJLabel.setText("New Action Name")
        this.okNewProfileActionJButton.setText("Ok")
        this.okNewProfileActionJButton.addActionListener(newGenericProfileActionsJPanel_Anon_initComponents_1(this))
        var newProfileActionJDialogLayout: GroupLayout = newGroupLayout(this.newProfileActionJDialog.getContentPane())
        this.newProfileActionJDialog.getContentPane().setLayout(newProfileActionJDialogLayout)
        newProfileActionJDialogLayout.setHorizontalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(93, 93, 93).addComponent(this.okNewProfileActionJButton)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(75, 75, 75).addComponent(this.newProfileActionJLabel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(29, 29, 29).addComponent(this.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE))).addContainerGap(34, Short.MAX_VALUE)))
        newProfileActionJDialogLayout.setVerticalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.newProfileActionJLabel).addGap(21, 21, 21).addComponent(this.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 20, Short.MAX_VALUE).addComponent(this.okNewProfileActionJButton).addContainerGap()))
        this.genericProfileActionsJPanel.setPreferredSize(newDimension(10000, 10000))
        this.genericProfileActionsJList.addListSelectionListener(newGenericProfileActionsJPanel_Anon_initComponents_2(this))
        this.genericProfileActionsJScrollPane.setViewportView(this.genericProfileActionsJList)
        this.newActionJButton.setText("New")
        this.newActionJButton.addActionListener(newGenericProfileActionsJPanel_Anon_initComponents_3(this))
        this.deleteActionJButton.setText("Delete")
        this.deleteActionJButton.addActionListener(newGenericProfileActionsJPanel_Anon_initComponents_4(this))
        this.saveJButton.setText("Save")
        this.saveJButton.addActionListener(newGenericProfileActionsJPanel_Anon_initComponents_5(this))
        this.blankGenericProfileActionJPanel.setMinimumSize(newDimension(500, 300))
        var blankGenericProfileActionJPanelLayout: GroupLayout = newGroupLayout(this.blankGenericProfileActionJPanel)
        this.blankGenericProfileActionJPanel.setLayout(blankGenericProfileActionJPanelLayout)
        blankGenericProfileActionJPanelLayout.setHorizontalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 500, Short.MAX_VALUE))
        blankGenericProfileActionJPanelLayout.setVerticalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 296, Short.MAX_VALUE))
        var genericProfileActionsJPanelLayout: GroupLayout = newGroupLayout(this.genericProfileActionsJPanel)
        this.genericProfileActionsJPanel.setLayout(genericProfileActionsJPanelLayout)
        genericProfileActionsJPanelLayout.setHorizontalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.genericProfileActionsJScrollPane, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.blankGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.newActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.deleteActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.saveJButton).addContainerGap()))
        genericProfileActionsJPanelLayout.setVerticalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.newActionJButton).addComponent(this.deleteActionJButton).addComponent(this.saveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.blankGenericProfileActionJPanel, 0, 296, Short.MAX_VALUE).addComponent(this.genericProfileActionsJScrollPane, GroupLayout.DEFAULT_SIZE, 296, Short.MAX_VALUE)).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE))

method setModel*(this: GenericProfileActionsJPanel) =
        var defaultListModelHelper: DefaultListModelHelper = this.getGenericProfileActions().getDefaultListModelHelper()
        if defaultListModelHelper.getListModel().getSize() > 0:
            this.genericProfileActionsJList.setModel(defaultListModelHelper.getListModel())

method saveJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent) =
        try:
            this.getGenericProfileActions().save()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "saveJButtonActionPerformed", e)

method updateProfileActionUI*(this: GenericProfileActionsJPanel, profileActionNameString: string) =
        this.blankGenericProfileActionJPanel.removeAll()
        if (not jIsNil(profileActionNameString)):
            var genericProfileAction: GenericProfileAction = this.getGenericProfileActions().getAction(profileActionNameString)
            this.setGenericProfileActionJPanel(newGenericProfileActionJPanel())
            this.getGenericProfileActionJPanel().setGenericProfileAction(genericProfileAction)
            this.getGenericProfileActionJPanel().updateProfileActionUI()
            var layout: GroupLayout = GroupLayout(JObject(this.blankGenericProfileActionJPanel.getLayout()))
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            this.logUtil.putF("Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged")

method genericProfileActionsJListValueChanged*(this: GenericProfileActionsJPanel, evt: ListSelectionEvent) =
        try:
            var profileActionNameString: string = jCastString(this.genericProfileActionsJList.getSelectedValue())
            this.updateProfileActionUI(profileActionNameString)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfileActionsJListValueChanged", e)

method okNewProfileActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent) =
        try:
            var newActionName: string = this.newProfileActionJTextField.getText()
            this.getGenericProfileActions().add(newActionName)
            this.setModel()
            this.genericProfileActionsJList.setSelectedValue(newActionName, true)
            this.newProfileActionJDialog.setVisible(false)
            this.updateProfileActionUI(newActionName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileActionJButtonActionPerformed", e)

method deleteActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent) =
        try:
            var anyType: JArray[JObject] = this.genericProfileActionsJList.getSelectedValues()
            block:
                var index: int32 = 0
                while index < anyType.length:
                    defer: index = index +% 1
                    var nextSelectedValueString: string = jCastString(anyType[index])
                    this.getGenericProfileActions().remove(nextSelectedValueString)
            this.selectFirstElement()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteActionJButtonActionPerformed", e)

method selectFirstElement*(this: GenericProfileActionsJPanel) =
        this.setModel()
        if this.genericProfileActionsJList.getModel().getSize() > 0:
            this.genericProfileActionsJList.setSelectedValue(this.genericProfileActionsJList.getModel().getElementAt(0), true)
            this.updateProfileActionUI(jCastString(this.genericProfileActionsJList.getModel().getElementAt(0)))
            discard
        else:
            this.blankGenericProfileActionJPanel.removeAll()
            this.blankGenericProfileActionJPanel.repaint()

method getGenericProfileActionJPanel*(this: GenericProfileActionsJPanel): GenericProfileActionJPanel {.discardable.} =
        return this.genericProfileActionJPanel

method setGenericProfileActionJPanel*(this: GenericProfileActionsJPanel, genericProfileActionJPanel: GenericProfileActionJPanel) =
        this.genericProfileActionJPanel = genericProfileActionJPanel

method getGenericProfileActions*(this: GenericProfileActionsJPanel): GenericProfileActions {.discardable.} =
        return this.genericProfileActions

method setGenericProfileActions*(this: GenericProfileActionsJPanel, genericProfileActions: GenericProfileActions) =
        this.genericProfileActions = genericProfileActions

method newActionJButtonActionPerformed*(this: GenericProfileActionsJPanel, evt: ActionEvent) =
        this.newProfileActionJDialog.setVisible(true)

when declared(newGenericProfileActionsJPanelHook0):
    newGenericProfileActionsJPanelHook0 = proc (): JPanel = newGenericProfileActionsJPanel()

