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
# package org.allbinary.input.automation.module.generic.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Short as ShortModule
export ShortModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfiles as GenericProfilesModule
export GenericProfilesModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/Insets as InsetsModule
export InsetsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_1 as GenericModuleConfigurationJPanel_Anon_initComponents_1Module
export GenericModuleConfigurationJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_2 as GenericModuleConfigurationJPanel_Anon_initComponents_2Module
export GenericModuleConfigurationJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_3 as GenericModuleConfigurationJPanel_Anon_initComponents_3Module
export GenericModuleConfigurationJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_4 as GenericModuleConfigurationJPanel_Anon_initComponents_4Module
export GenericModuleConfigurationJPanel_Anon_initComponents_4Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_5 as GenericModuleConfigurationJPanel_Anon_initComponents_5Module
export GenericModuleConfigurationJPanel_Anon_initComponents_5Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_6 as GenericModuleConfigurationJPanel_Anon_initComponents_6Module
export GenericModuleConfigurationJPanel_Anon_initComponents_6Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_7 as GenericModuleConfigurationJPanel_Anon_initComponents_7Module
export GenericModuleConfigurationJPanel_Anon_initComponents_7Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel_Anon_initComponents_8 as GenericModuleConfigurationJPanel_Anon_initComponents_8Module
export GenericModuleConfigurationJPanel_Anon_initComponents_8Module
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationInterface as GenericModuleConfigurationInterfaceModule
export GenericModuleConfigurationInterfaceModule

type
    GenericModuleConfigurationJPanel* = ref object of JPanel
        logUtil*: LogUtil
        stringUtil*: StringUtil
        commonStrings*: CommonStrings
        genericProfiles*: GenericProfiles
        selectedGenericProfile*: GenericProfile
        blankGenericProfileActionsJPanel*: JPanel
        buttonGroup2*: ButtonGroup
        captureComparisonJCheckBox*: JCheckBox
        captureMotionAnalysisJCheckBox*: JCheckBox
        deleteProfileJButton*: JButton
        genericJTabbedPane*: JTabbedPane
        genericProfilesJList*: JList
        genericProfilesJPanel*: JPanel
        genericProfilesJScrollPane*: JScrollPane
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jPanel1*: JPanel
        newProfileJButton*: JButton
        newProfileJDialog*: JDialog
        newProfileNameJLabel*: JLabel
        newProfileNameJTextField*: JTextField
        okNewProfileJButton*: JButton
        savedCaptureJRadioButton*: JRadioButton
        screenCaptureJRadioButton*: JRadioButton

converter jAsGenericModuleConfigurationInterface*(value: GenericModuleConfigurationJPanel): GenericModuleConfigurationInterface = cast[GenericModuleConfigurationInterface](value)
proc newGenericModuleConfigurationJPanel*(): GenericModuleConfigurationJPanel
proc initGenericModuleConfigurationJPanel*(this: GenericModuleConfigurationJPanel)
method initComponents*(this: GenericModuleConfigurationJPanel)
method savedCaptureJRadioButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method screenCaptureJRadioButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method captureMotionAnalysisJCheckBoxActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method captureComparisonJCheckBoxActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method updateProfileUI*(this: GenericModuleConfigurationJPanel, profileNameString: string)
method selectFirstElement*(this: GenericModuleConfigurationJPanel)
method updateProfileOptions*(this: GenericModuleConfigurationJPanel)
method getBlankGenericProfileActionsJPanel*(this: GenericModuleConfigurationJPanel): JPanel {.discardable.}
method setBlankGenericProfileActionsJPanel*(this: GenericModuleConfigurationJPanel, blankGenericProfileActionsJPanel: JPanel)
method getGenericProfiles*(this: GenericModuleConfigurationJPanel): GenericProfiles {.discardable.}
method setGenericProfiles*(this: GenericModuleConfigurationJPanel, genericProfiles: GenericProfiles)
method getSelectedGenericProfile*(this: GenericModuleConfigurationJPanel): GenericProfile {.discardable.}
method setSelectedGenericProfile*(this: GenericModuleConfigurationJPanel, selectedGenericProfile: GenericProfile)
method genericProfilesJListValueChanged*(this: GenericModuleConfigurationJPanel, evt: ListSelectionEvent)
method deleteProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method okNewProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)
method newProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType as GenericProfileDataWorkerTypeModule
export GenericProfileDataWorkerTypeModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions as GenericProfileActionsModule
export GenericProfileActionsModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelModule
export GenericProfileActionsJPanelModule


# Java field initializers run after the base initializer
proc initFieldsGenericModuleConfigurationJPanel(this: GenericModuleConfigurationJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initGenericModuleConfigurationJPanel*(this: GenericModuleConfigurationJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsGenericModuleConfigurationJPanel()
        this.initComponents()
        this.setGenericProfiles(newGenericProfiles(GenericProfiles.DEFAULT_FILE))
        this.selectFirstElement()

proc newGenericModuleConfigurationJPanel*(): GenericModuleConfigurationJPanel =
    result = jnewNamed(GenericModuleConfigurationJPanel(), "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel")
    initGenericModuleConfigurationJPanel(result)

method initComponents*(this: GenericModuleConfigurationJPanel) =
        this.newProfileJDialog = newJDialog()
        this.okNewProfileJButton = newJButton()
        this.newProfileNameJLabel = newJLabel()
        this.newProfileNameJTextField = newJTextField()
        this.buttonGroup2 = newButtonGroup()
        this.genericJTabbedPane = newJTabbedPane()
        this.genericProfilesJPanel = newJPanel()
        this.genericProfilesJScrollPane = newJScrollPane()
        this.genericProfilesJList = newJList()
        this.newProfileJButton = newJButton()
        this.deleteProfileJButton = newJButton()
        this.jPanel1 = newJPanel()
        this.screenCaptureJRadioButton = newJRadioButton()
        this.jLabel1 = newJLabel()
        this.jLabel2 = newJLabel()
        this.savedCaptureJRadioButton = newJRadioButton()
        this.captureMotionAnalysisJCheckBox = newJCheckBox()
        this.captureComparisonJCheckBox = newJCheckBox()
        this.jLabel3 = newJLabel()
        this.blankGenericProfileActionsJPanel = newJPanel()
        this.newProfileJDialog.setMinimumSize(newDimension(250, 150))
        this.newProfileJDialog.setResizable(false)
        this.okNewProfileJButton.setText("Ok")
        this.okNewProfileJButton.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_1(this))
        this.newProfileNameJLabel.setText("New Profile Name")
        var newProfileJDialogLayout: GroupLayout = newGroupLayout(this.newProfileJDialog.getContentPane())
        this.newProfileJDialog.getContentPane().setLayout(newProfileJDialogLayout)
        newProfileJDialogLayout.setHorizontalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.newProfileNameJLabel)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(30, 30, 30).addComponent(this.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(100, 100, 100).addComponent(this.okNewProfileJButton))).addContainerGap(35, Short.MAX_VALUE)))
        newProfileJDialogLayout.setVerticalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(10, 10, 10).addComponent(this.newProfileNameJLabel).addGap(16, 16, 16).addComponent(this.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(20, 20, 20).addComponent(this.okNewProfileJButton)))
        this.setLayout(newGridLayout(1, 0))
        this.setMinimumSize(newDimension(400, 300))
        this.setPreferredSize(newDimension(700, 700))
        this.genericJTabbedPane.setToolTipText(this.stringUtil.EMPTY_STRING)
        this.genericJTabbedPane.setMinimumSize(newDimension(800, 600))
        this.genericProfilesJPanel.setMinimumSize(newDimension(400, 300))
        this.genericProfilesJPanel.setPreferredSize(newDimension(0, 0))
        this.genericProfilesJList.addListSelectionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_2(this))
        this.genericProfilesJScrollPane.setViewportView(this.genericProfilesJList)
        this.newProfileJButton.setText("New")
        this.newProfileJButton.setToolTipText("Creates a new profile")
        this.newProfileJButton.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_3(this))
        this.deleteProfileJButton.setText("Delete")
        this.deleteProfileJButton.setToolTipText("Deletes the selected profile")
        this.deleteProfileJButton.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_4(this))
        this.jPanel1.setPreferredSize(newDimension(1000, 100))
        this.screenCaptureJRadioButton.setText("Screen Captures")
        this.screenCaptureJRadioButton.setToolTipText("Records the screen into memory for logical processing")
        this.screenCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.screenCaptureJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.screenCaptureJRadioButton.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_5(this))
        this.jLabel1.setText("Profile Options")
        this.jLabel2.setText("Process From:")
        this.savedCaptureJRadioButton.setText("Saved Images")
        this.savedCaptureJRadioButton.setToolTipText("Loads images from files for logical processing.  Usually for debugging your profile actions")
        this.savedCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.savedCaptureJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.savedCaptureJRadioButton.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_6(this))
        this.captureMotionAnalysisJCheckBox.setText("Motion Analysis")
        this.captureMotionAnalysisJCheckBox.setToolTipText("Uses image comparison and contraints to locate moving objects")
        this.captureMotionAnalysisJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.captureMotionAnalysisJCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.captureMotionAnalysisJCheckBox.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_7(this))
        this.captureComparisonJCheckBox.setText("Comparison")
        this.captureComparisonJCheckBox.setToolTipText("Compares the last two input images for multi image logic")
        this.captureComparisonJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.captureComparisonJCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.captureComparisonJCheckBox.addActionListener(newGenericModuleConfigurationJPanel_Anon_initComponents_8(this))
        this.jLabel3.setText("Image Processing:")
        this.jLabel3.setToolTipText("Turns on/off various extended image processing")
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.screenCaptureJRadioButton).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.savedCaptureJRadioButton).addComponent(this.captureMotionAnalysisJCheckBox).addComponent(this.captureComparisonJCheckBox).addComponent(this.jLabel3)).addContainerGap(22, Short.MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel2).addGap(7, 7, 7).addComponent(this.screenCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.savedCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addGap(7, 7, 7).addComponent(this.captureComparisonJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.captureMotionAnalysisJCheckBox).addContainerGap(106, Short.MAX_VALUE)))
        var genericProfilesJPanelLayout: GroupLayout = newGroupLayout(this.genericProfilesJPanel)
        this.genericProfilesJPanel.setLayout(genericProfilesJPanelLayout)
        genericProfilesJPanelLayout.setHorizontalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.newProfileJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.deleteProfileJButton)).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.genericProfilesJScrollPane, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 119, Short.MAX_VALUE))).addContainerGap()))
        genericProfilesJPanelLayout.setVerticalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.newProfileJButton).addComponent(this.deleteProfileJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE).addComponent(this.genericProfilesJScrollPane, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE))))
        this.genericJTabbedPane.addTab("Profiles", this.genericProfilesJPanel)
        var blankGenericProfileActionsJPanelLayout: GroupLayout = newGroupLayout(this.blankGenericProfileActionsJPanel)
        this.blankGenericProfileActionsJPanel.setLayout(blankGenericProfileActionsJPanelLayout)
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE))
        blankGenericProfileActionsJPanelLayout.setVerticalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 275, Short.MAX_VALUE))
        this.genericJTabbedPane.addTab("Actions", this.blankGenericProfileActionsJPanel)
        this.add(this.genericJTabbedPane)

method savedCaptureJRadioButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            if this.savedCaptureJRadioButton.isSelected():
                this.logUtil.putF("Selected", this, "savedCaptureJRadioButtonActionPerformed")
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SAVED_CAPTURE)
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SCREEN_CAPTURE)
                this.screenCaptureJRadioButton.setSelected(false)
                this.getGenericProfiles().save()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "savedCaptureJRadioButtonActionPerformed", e)

method screenCaptureJRadioButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            if this.screenCaptureJRadioButton.isSelected():
                this.logUtil.putF("Selected", this, "screenCaptureJRadioButtonActionPerformed")
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SAVED_CAPTURE)
                this.savedCaptureJRadioButton.setSelected(false)
                this.getGenericProfiles().save()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "screenCaptureJRadioButtonActionPerformed", e)

method captureMotionAnalysisJCheckBoxActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            if this.captureMotionAnalysisJCheckBox.isSelected():
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.MOTION)
                discard
            else:
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.MOTION)
            this.getGenericProfiles().save()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e)

method captureComparisonJCheckBoxActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            if this.captureComparisonJCheckBox.isSelected():
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.COMPARISON)
                discard
            else:
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.COMPARISON)
            this.getGenericProfiles().save()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e)

method updateProfileUI*(this: GenericModuleConfigurationJPanel, profileNameString: string) =
        this.getBlankGenericProfileActionsJPanel().removeAll()
        if (not jIsNil(profileNameString)):
            var genericProfileActionsJPanel: GenericProfileActionsJPanel = newGenericProfileActionsJPanel()
            this.setSelectedGenericProfile(this.getGenericProfiles().get(profileNameString))
            this.getSelectedGenericProfile().setGenericProfileActions(newGenericProfileActions(genericProfileActionsJPanel, profileNameString))
            genericProfileActionsJPanel.setGenericProfileActions(this.getSelectedGenericProfile().getGenericProfileActions())
            genericProfileActionsJPanel.selectFirstElement()
            var layout: GroupLayout = GroupLayout(JObject(this.getBlankGenericProfileActionsJPanel().getLayout()))
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            this.updateProfileOptions()
            this.logUtil.putF("Setting Configuration Profile JPanel", this, "updateProfileUI")
            discard
        else:
            this.logUtil.putF("Null Configuration Profile", this, "updateProfileUI")

method selectFirstElement*(this: GenericModuleConfigurationJPanel) =
        this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel())
        if this.genericProfilesJList.getModel().getSize() > 0:
            this.genericProfilesJList.setSelectedValue(this.genericProfilesJList.getModel().getElementAt(0), true)
            this.updateProfileUI(jCastString(this.genericProfilesJList.getModel().getElementAt(0)))

method updateProfileOptions*(this: GenericModuleConfigurationJPanel) =
        this.logUtil.putF(this.commonStrings.START, this, "updateProfileOptions")
        var genericProfile: GenericProfile = this.getSelectedGenericProfile()
        var vector: BasicArrayList = genericProfile.getGenericProfileDataWorkerTypeVector()
        this.screenCaptureJRadioButton.setSelected(false)
        this.savedCaptureJRadioButton.setSelected(false)
        this.captureComparisonJCheckBox.setSelected(false)
        this.captureMotionAnalysisJCheckBox.setSelected(false)
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var genericProfileDataWorkerType: GenericProfileDataWorkerType = GenericProfileDataWorkerType(JObject(vector.get(index)))
                this.logUtil.putF(jstr(jstr(genericProfile.getName()) & jstr(" has GenericProfileDataWorkerType: ")) & jstr(genericProfileDataWorkerType.toString()), this, "updateProfileOptions")
                if (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE)):
                    this.logUtil.putF("Screen Capture Selected", this, "updateProfileOptions")
                    this.screenCaptureJRadioButton.setSelected(true)
                    discard
                elif (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE)):
                    this.logUtil.putF("Saved Capture Selected", this, "updateProfileOptions")
                    this.savedCaptureJRadioButton.setSelected(true)
                    discard
                elif (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON)):
                    this.logUtil.putF("Checking Comparison Box", this, "updateProfileOptions")
                    this.captureComparisonJCheckBox.setSelected(true)
                    discard
                elif (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION)):
                    this.logUtil.putF("Checking Motion Box", this, "updateProfileOptions")
                    this.captureMotionAnalysisJCheckBox.setSelected(true)
        if (not this.screenCaptureJRadioButton.isSelected()) and (not this.savedCaptureJRadioButton.isSelected()):
            this.screenCaptureJRadioButton.setSelected(true)
            this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
        this.logUtil.putF(this.commonStrings.END, this, "updateProfileOptions")

method getBlankGenericProfileActionsJPanel*(this: GenericModuleConfigurationJPanel): JPanel {.discardable.} =
        return this.blankGenericProfileActionsJPanel

method setBlankGenericProfileActionsJPanel*(this: GenericModuleConfigurationJPanel, blankGenericProfileActionsJPanel: JPanel) =
        this.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel

method getGenericProfiles*(this: GenericModuleConfigurationJPanel): GenericProfiles {.discardable.} =
        return this.genericProfiles

method setGenericProfiles*(this: GenericModuleConfigurationJPanel, genericProfiles: GenericProfiles) =
        this.genericProfiles = genericProfiles

method getSelectedGenericProfile*(this: GenericModuleConfigurationJPanel): GenericProfile {.discardable.} =
        return this.selectedGenericProfile

method setSelectedGenericProfile*(this: GenericModuleConfigurationJPanel, selectedGenericProfile: GenericProfile) =
        this.selectedGenericProfile = selectedGenericProfile

method genericProfilesJListValueChanged*(this: GenericModuleConfigurationJPanel, evt: ListSelectionEvent) =
        try:
            var profileNameString: string = jCastString(this.genericProfilesJList.getSelectedValue())
            this.updateProfileUI(profileNameString)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfilesJListValueChanged", e)

method deleteProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            var anyType: JArray[JObject] = this.genericProfilesJList.getSelectedValues()
            block:
                var index: int32 = 0
                while index < anyType.length:
                    defer: index = index +% 1
                    var nextSelectedValueString: string = jCastString(anyType[index])
                    this.getGenericProfiles().remove(nextSelectedValueString)
            this.selectFirstElement()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteProfileJButtonActionPerformed", e)

method okNewProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        try:
            var newProfileName: string = this.newProfileNameJTextField.getText()
            this.getGenericProfiles().add(newProfileName)
            this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel())
            this.genericProfilesJList.setSelectedValue(newProfileName, true)
            this.newProfileJDialog.setVisible(false)
            this.updateProfileUI(newProfileName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileJButtonActionPerformed", e)

method newProfileJButtonActionPerformed*(this: GenericModuleConfigurationJPanel, evt: ActionEvent) =
        this.newProfileJDialog.setVisible(true)

when declared(newGenericModuleConfigurationJPanelHook0):
    newGenericModuleConfigurationJPanelHook0 = proc (): JPanel = newGenericModuleConfigurationJPanel()

