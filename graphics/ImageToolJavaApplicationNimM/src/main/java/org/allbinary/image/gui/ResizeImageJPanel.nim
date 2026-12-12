#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Short as ShortModule
export ShortModule
import java/lang/Float as FloatModule
export FloatModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/Raster as RasterModule
export RasterModule
import java/io/File as FileModule
export FileModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessorInputCompositeInterface as ImageProcessorInputCompositeInterfaceModule
export ImageProcessorInputCompositeInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/ResizeImageJPanel_Anon_process_1 as ResizeImageJPanel_Anon_process_1Module
export ResizeImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_update_1 as ResizeImageJPanel_Anon_update_1Module
export ResizeImageJPanel_Anon_update_1Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_updateFor16Above_1 as ResizeImageJPanel_Anon_updateFor16Above_1Module
export ResizeImageJPanel_Anon_updateFor16Above_1Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_updateFor16Below_1 as ResizeImageJPanel_Anon_updateFor16Below_1Module
export ResizeImageJPanel_Anon_updateFor16Below_1Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_initComponents_1 as ResizeImageJPanel_Anon_initComponents_1Module
export ResizeImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_initComponents_2 as ResizeImageJPanel_Anon_initComponents_2Module
export ResizeImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_initComponents_3 as ResizeImageJPanel_Anon_initComponents_3Module
export ResizeImageJPanel_Anon_initComponents_3Module
import org/allbinary/image/gui/ResizeImageJPanel_Anon_initComponents_4 as ResizeImageJPanel_Anon_initComponents_4Module
export ResizeImageJPanel_Anon_initComponents_4Module

type
    ResizeImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageProcessorInput*: ImageProcessorInput
        aboveJButton*: JButton
        adjustFor16AboveJButton*: JButton
        adjustFor16BelowJButton*: JButton
        floatPercentJTextField*: JTextField
        jComboBox1*: JComboBox
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jTextField1*: JTextField
        jTextField2*: JTextField
        updateJButton*: JButton

converter jAsImageProcessorInputCompositeInterface*(value: ResizeImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newResizeImageJPanel*(imageProcessorInput: ImageProcessorInput): ResizeImageJPanel
proc initResizeImageJPanel*(this: ResizeImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: ResizeImageJPanel)
method update*(this: ResizeImageJPanel)
method updateFor16Above*(this: ResizeImageJPanel)
method updateFor16Below*(this: ResizeImageJPanel)
method getImageProcessorInput*(this: ResizeImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: ResizeImageJPanel, imageProcessorInput: ImageProcessorInput)
method initComponents*(this: ResizeImageJPanel)
method aboveJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent)
method updateJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent)
method adjustFor16AboveJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent)
method adjustFor16BelowJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent)

import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule


# Java field initializers run after the base initializer
proc initFieldsResizeImageJPanel(this: ResizeImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initResizeImageJPanel*(this: ResizeImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsResizeImageJPanel()
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput
        var numberStringArray: JArray[string] = newJArray[system.string](101, "")
        numberStringArray[0] = jstr(-1)
        block:
            var index: int32 = 1
            while index < 100:
                defer: index = index +% 1
                numberStringArray[index] = jstr(index)
        this.jComboBox1.setModel(newDefaultComboBoxModel(numberStringArray))
        let araster: Raster = this.imageProcessorInput.getBufferedImageArray()[0].getAlphaRaster()
        if (jIsNil(araster)):
            echo jstr("there is no Alpha channel!!!!!!!!!")
            discard
        else:
            echo jstr("Alpha channel found !")

proc newResizeImageJPanel*(imageProcessorInput: ImageProcessorInput): ResizeImageJPanel =
    result = jnewNamed(ResizeImageJPanel(), "org.allbinary.image.gui.ResizeImageJPanel")
    initResizeImageJPanel(result, imageProcessorInput)

method process*(this: ResizeImageJPanel) =
        newResizeImageJPanel_Anon_process_1(this).start()

method update*(this: ResizeImageJPanel) =
        newResizeImageJPanel_Anon_update_1(this).start()

method updateFor16Above*(this: ResizeImageJPanel) =
        newResizeImageJPanel_Anon_updateFor16Above_1(this).start()

method updateFor16Below*(this: ResizeImageJPanel) =
        newResizeImageJPanel_Anon_updateFor16Below_1(this).start()

method getImageProcessorInput*(this: ResizeImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: ResizeImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

method initComponents*(this: ResizeImageJPanel) =
        this.jLabel1 = newJLabel()
        this.jComboBox1 = newJComboBox()
        this.aboveJButton = newJButton()
        this.jTextField1 = newJTextField()
        this.jLabel2 = newJLabel()
        this.jLabel3 = newJLabel()
        this.jTextField2 = newJTextField()
        this.updateJButton = newJButton()
        this.floatPercentJTextField = newJTextField()
        this.adjustFor16AboveJButton = newJButton()
        this.adjustFor16BelowJButton = newJButton()
        this.jLabel1.setText("Percent:")
        this.jComboBox1.setModel(newDefaultComboBoxModel(newJArrayFrom[string](["Item 1", "Item 2", "Item 3", "Item 4"])))
        this.aboveJButton.setText("Process")
        this.aboveJButton.addActionListener(newResizeImageJPanel_Anon_initComponents_1(this))
        this.jLabel2.setText("Width:")
        this.jLabel3.setText("Height:")
        this.updateJButton.setText("Update")
        this.updateJButton.addActionListener(newResizeImageJPanel_Anon_initComponents_2(this))
        this.floatPercentJTextField.setText("-1.000000")
        this.floatPercentJTextField.setMinimumSize(newDimension(120, 22))
        this.adjustFor16AboveJButton.setText("Adjust for 16 Above")
        this.adjustFor16AboveJButton.addActionListener(newResizeImageJPanel_Anon_initComponents_3(this))
        this.adjustFor16BelowJButton.setText("Adjust for 16 Below")
        this.adjustFor16BelowJButton.addActionListener(newResizeImageJPanel_Anon_initComponents_4(this))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.jLabel3)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.jComboBox1, 0, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.jTextField1).addComponent(this.jTextField2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.adjustFor16AboveJButton).addComponent(this.adjustFor16BelowJButton)).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup(layout.createSequentialGroup().addComponent(this.updateJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.aboveJButton).addGap(0, 250, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.adjustFor16AboveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jTextField2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.adjustFor16BelowJButton)).addGap(18, 18, 18).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.aboveJButton).addComponent(this.updateJButton)).addContainerGap(175, Short.MAX_VALUE)))

method aboveJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent) =
        this.process()

method updateJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent) =
        this.update()

method adjustFor16AboveJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent) =
        this.updateFor16Above()

method adjustFor16BelowJButtonActionPerformed*(this: ResizeImageJPanel, evt: ActionEvent) =
        this.updateFor16Below()

when declared(newResizeImageJPanelHook1):
    newResizeImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newResizeImageJPanel(imageProcessorInput)

