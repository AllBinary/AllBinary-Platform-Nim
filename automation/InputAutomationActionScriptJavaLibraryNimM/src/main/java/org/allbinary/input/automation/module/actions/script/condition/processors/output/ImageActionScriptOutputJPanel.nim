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
import java/lang/Short as ShortModule
export ShortModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/Insets as InsetsModule
export InsetsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel_Anon_initComponents_1 as ImageActionScriptOutputJPanel_Anon_initComponents_1Module
export ImageActionScriptOutputJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel_Anon_initComponents_2 as ImageActionScriptOutputJPanel_Anon_initComponents_2Module
export ImageActionScriptOutputJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel_Anon_initComponents_3 as ImageActionScriptOutputJPanel_Anon_initComponents_3Module
export ImageActionScriptOutputJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel_Anon_initComponents_4 as ImageActionScriptOutputJPanel_Anon_initComponents_4Module
export ImageActionScriptOutputJPanel_Anon_initComponents_4Module
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputInterface as ImageActionScriptOutputInterfaceModule
export ImageActionScriptOutputInterfaceModule

type
    ImageActionScriptOutputJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        capturedImageActionScriptOutputInterface*: ImageActionScriptOutputInterface
        capturedImageActionJButton*: JButton
        capturedImageActionJDialog*: JDialog
        displayJCheckBox*: JCheckBox
        itemTypesJList*: JList
        jLabel1*: JLabel
        jScrollPane1*: JScrollPane
        okJButton*: JButton
        saveJCheckBox*: JCheckBox
        titleJLabel*: JLabel

proc newImageActionScriptOutputJPanel*(capturedImageActionScriptOutputInterface: ImageActionScriptOutputInterface): ImageActionScriptOutputJPanel
proc initImageActionScriptOutputJPanel*(this: ImageActionScriptOutputJPanel, capturedImageActionScriptOutputInterface: ImageActionScriptOutputInterface)
method set*(this: ImageActionScriptOutputJPanel)
method update*(this: ImageActionScriptOutputJPanel)
method setImageTypeJlistModel*(this: ImageActionScriptOutputJPanel)
method getCapturedImageActionJDialog*(this: ImageActionScriptOutputJPanel): JDialog {.discardable.}
method setCapturedImageActionJDialog*(this: ImageActionScriptOutputJPanel, capturedImageActionJDialog: JDialog)
method initComponents*(this: ImageActionScriptOutputJPanel)
method displayJCheckBoxActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent)
method okJButtonActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent)
method capturedImageActionJButtonActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes as ImageTypesModule
export ImageTypesModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/DefaultListModel as DefaultListModelModule
export DefaultListModelModule


# Java field initializers run after the base initializer
proc initFieldsImageActionScriptOutputJPanel(this: ImageActionScriptOutputJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    discard

proc initImageActionScriptOutputJPanel*(this: ImageActionScriptOutputJPanel, capturedImageActionScriptOutputInterface: ImageActionScriptOutputInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsImageActionScriptOutputJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface
        this.set()

proc newImageActionScriptOutputJPanel*(capturedImageActionScriptOutputInterface: ImageActionScriptOutputInterface): ImageActionScriptOutputJPanel =
    result = jnewNamed(ImageActionScriptOutputJPanel(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel")
    initImageActionScriptOutputJPanel(result, capturedImageActionScriptOutputInterface)

method set*(this: ImageActionScriptOutputJPanel) =
        this.setImageTypeJlistModel()
        var imageTypes: ImageTypes = this.capturedImageActionScriptOutputInterface.getImageTypes()
        var vector: BasicArrayList = imageTypes.getVector()
        var selectedArray: JArray[int32] = newJArray[int32](vector.size(), default(int32))
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType(JObject(vector.get(index)))
                selectedArray[jPostIncrement(index)] = imageType.getIndex()
        this.itemTypesJList.setSelectedIndices(selectedArray)
        if this.capturedImageActionScriptOutputInterface.isSaved():
            this.saveJCheckBox.setSelected(true)
        if this.capturedImageActionScriptOutputInterface.isSaved():
            this.displayJCheckBox.setSelected(true)
        this.capturedImageActionScriptOutputInterface.log()

method update*(this: ImageActionScriptOutputJPanel) =
        var anyType: JArray[JObject] = this.itemTypesJList.getSelectedValues()
        var imageTypes: ImageTypes = ImageTypes.valueOf(anyType)
        this.capturedImageActionScriptOutputInterface.setImageTypes(imageTypes)
        if this.saveJCheckBox.isSelected():
            this.capturedImageActionScriptOutputInterface.setSaved(true)
            discard
        else:
            this.capturedImageActionScriptOutputInterface.setSaved(false)
        if this.displayJCheckBox.isSelected():
            this.capturedImageActionScriptOutputInterface.setDisplay(true)
            discard
        else:
            this.capturedImageActionScriptOutputInterface.setDisplay(false)
        this.capturedImageActionScriptOutputInterface.log()

method setImageTypeJlistModel*(this: ImageActionScriptOutputJPanel) =
        var defaultListModel: DefaultListModel = newDefaultListModel()
        var vector: BasicArrayList = InputImageType.getAllAsVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType(JObject(vector.get(index)))
                defaultListModel.addElement(imageType.getName())
        this.itemTypesJList.setModel(defaultListModel)

method getCapturedImageActionJDialog*(this: ImageActionScriptOutputJPanel): JDialog {.discardable.} =
        return this.capturedImageActionJDialog

method setCapturedImageActionJDialog*(this: ImageActionScriptOutputJPanel, capturedImageActionJDialog: JDialog) =
        this.capturedImageActionJDialog = capturedImageActionJDialog

method initComponents*(this: ImageActionScriptOutputJPanel) =
        this.capturedImageActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.okJButton = newJButton()
        this.saveJCheckBox = newJCheckBox()
        this.displayJCheckBox = newJCheckBox()
        this.jScrollPane1 = newJScrollPane()
        this.itemTypesJList = newJList()
        this.capturedImageActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.capturedImageActionJDialog.setMinimumSize(newDimension(250, 250))
        this.titleJLabel.setText("Image Output Options")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newImageActionScriptOutputJPanel_Anon_initComponents_1(this))
        this.saveJCheckBox.setText("Save To File")
        this.saveJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.saveJCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.displayJCheckBox.setText("Display")
        this.displayJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.displayJCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.displayJCheckBox.addActionListener(newImageActionScriptOutputJPanel_Anon_initComponents_2(this))
        this.itemTypesJList.setModel(newImageActionScriptOutputJPanel_Anon_initComponents_3())
        this.jScrollPane1.setViewportView(this.itemTypesJList)
        var capturedImageActionJDialogLayout: GroupLayout = newGroupLayout(this.capturedImageActionJDialog.getContentPane())
        this.capturedImageActionJDialog.getContentPane().setLayout(capturedImageActionJDialogLayout)
        capturedImageActionJDialogLayout.setHorizontalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(61, 61, 61).addComponent(this.titleJLabel)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.displayJCheckBox).addComponent(this.saveJCheckBox, GroupLayout.Alignment.TRAILING)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(84, 84, 84).addComponent(this.okJButton)))).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.jScrollPane1, GroupLayout.DEFAULT_SIZE, 216, Short.MAX_VALUE))).addContainerGap()))
        capturedImageActionJDialogLayout.setVerticalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(5, 5, 5).addComponent(this.jScrollPane1, GroupLayout.DEFAULT_SIZE, 105, Short.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.saveJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.displayJCheckBox).addGap(9, 9, 9).addComponent(this.okJButton).addContainerGap()))
        this.setMinimumSize(newDimension(100, 0))
        this.capturedImageActionJButton.setText("Edit")
        this.capturedImageActionJButton.addActionListener(newImageActionScriptOutputJPanel_Anon_initComponents_4(this))
        this.jLabel1.setText("Capture Image:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.capturedImageActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.capturedImageActionJButton)))

method displayJCheckBoxActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent) =
        discard

method okJButtonActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent) =
        this.update()
        this.getCapturedImageActionJDialog().setVisible(false)

method capturedImageActionJButtonActionPerformed*(this: ImageActionScriptOutputJPanel, evt: ActionEvent) =
        this.getCapturedImageActionJDialog().setVisible(true)

when declared(newImageActionScriptOutputJPanelHook1):
    newImageActionScriptOutputJPanelHook1 = proc (capturedImageActionScriptOutputInterface: ImageActionScriptOutputInterface): JPanel = newImageActionScriptOutputJPanel(capturedImageActionScriptOutputInterface)

