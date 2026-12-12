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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Short as ShortModule
export ShortModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/RenderedImage as RenderedImageModule
export RenderedImageModule
import java/io/File as FileModule
export FileModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessedVisitor as ImageProcessedVisitorModule
export ImageProcessedVisitorModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageStrings as ImageStringsModule
export ImageStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/RotationImageJPanel_Anon_process_1 as RotationImageJPanel_Anon_process_1Module
export RotationImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/RotationImageJPanel_Anon_initComponents_1 as RotationImageJPanel_Anon_initComponents_1Module
export RotationImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/RotationImageJPanel_Anon_initComponents_2 as RotationImageJPanel_Anon_initComponents_2Module
export RotationImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/RotationImageJPanel_Anon_initComponents_3 as RotationImageJPanel_Anon_initComponents_3Module
export RotationImageJPanel_Anon_initComponents_3Module

type
    RotationImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageStrings*: ImageStrings
        imageProcessorInput*: ImageProcessorInput
        jresult*: BufferedImage
        generateJButton*: JButton
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jPanel1*: JPanel
        jPanel2*: JPanel
        jPanel3*: JPanel
        totalAngleJComboBox*: JComboBox
        writeOverOriginalJCheckBox*: JCheckBox

converter jAsImageProcessedVisitor*(value: RotationImageJPanel): ImageProcessedVisitor = cast[ImageProcessedVisitor](value)
converter jAsImageProcessorInputCompositeInterface*(value: RotationImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newRotationImageJPanel*(imageProcessorInput: ImageProcessorInput): RotationImageJPanel
proc initRotationImageJPanel*(this: RotationImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: RotationImageJPanel)
method initComponents*(this: RotationImageJPanel)
method generateJButtonActionPerformed*(this: RotationImageJPanel, evt: ActionEvent)
method totalAngleJComboBoxActionPerformed*(this: RotationImageJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: RotationImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: RotationImageJPanel, imageProcessorInput: ImageProcessorInput)
method visit*(this: RotationImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32)

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageArrayRotationUtil as ImageArrayRotationUtilModule
export ImageArrayRotationUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/jdesktop/layout/GroupLayout as GroupLayoutQualifiedModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule


# Java field initializers run after the base initializer
proc initFieldsRotationImageJPanel(this: RotationImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initRotationImageJPanel*(this: RotationImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsRotationImageJPanel()
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput

proc newRotationImageJPanel*(imageProcessorInput: ImageProcessorInput): RotationImageJPanel =
    result = jnewNamed(RotationImageJPanel(), "org.allbinary.image.gui.RotationImageJPanel")
    initRotationImageJPanel(result, imageProcessorInput)

method process*(this: RotationImageJPanel) =
        newRotationImageJPanel_Anon_process_1(this).start()

method initComponents*(this: RotationImageJPanel) =
        this.jPanel1 = newRotationImageJPanel_Anon_initComponents_1(this)
        this.jPanel2 = newJPanel()
        this.jLabel1 = newJLabel()
        this.generateJButton = newJButton()
        this.totalAngleJComboBox = newJComboBox()
        this.jLabel3 = newJLabel()
        this.writeOverOriginalJCheckBox = newJCheckBox()
        this.jPanel3 = newJPanel()
        this.jLabel2 = newJLabel()
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 436, Short.MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 227, Short.MAX_VALUE))
        this.generateJButton.setText("Generate")
        this.generateJButton.addActionListener(newRotationImageJPanel_Anon_initComponents_2(this))
        this.totalAngleJComboBox.setModel(newDefaultComboBoxModel(newJArrayFrom[string]([this.commonStrings.UP, this.commonStrings.DOWN, "-90", "90"])))
        this.totalAngleJComboBox.addActionListener(newRotationImageJPanel_Anon_initComponents_3(this))
        this.jLabel3.setText("Total Angle:")
        this.writeOverOriginalJCheckBox.setText("Write Over Original")
        var jPanel2Layout: GroupLayout = newGroupLayout(this.jPanel2)
        this.jPanel2.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(this.jLabel1).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jLabel3).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.jLabel1).add(this.generateJButton).add(this.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.jLabel3).add(this.writeOverOriginalJCheckBox)))
        this.jLabel2.setText("Results:")
        var jPanel3Layout: GroupLayout = newGroupLayout(this.jPanel3)
        this.jPanel3.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(377, Short.MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, this.jPanel2, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))

method generateJButtonActionPerformed*(this: RotationImageJPanel, evt: ActionEvent) =
        this.process()

method totalAngleJComboBoxActionPerformed*(this: RotationImageJPanel, evt: ActionEvent) =
        discard

method getImageProcessorInput*(this: RotationImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: RotationImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

method visit*(this: RotationImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32) =
        this.jresult = generatedBufferedImage
        this.getParent().repaint()
        var file: JFile = this.imageProcessorInput.getFiles()[index]
        if (not this.writeOverOriginalJCheckBox.isSelected()):
            var filePath: string = file.getAbsolutePath()
            var extensionIndex: int32 = jIndexOf(filePath, this.imageStrings.PNG_EXTENSION)
            filePath = newStringMaker().append(jSubstring(filePath, 0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).append(name).append(this.imageStrings.PNG_EXTENSION).toString()
            file = newJFile(filePath)
        let isWritten: bool = ImageIO.write(RenderedImage(JObject(this.jresult)), this.imageStrings.PNG, file)
        this.logUtil.putF(jstr(jstr(jstr("File: ") & jstr(file)) & jstr(" Wrote: ")) & jstr(isWritten), this, this.commonStrings.RUN)

when declared(newRotationImageJPanelHook1):
    newRotationImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newRotationImageJPanel(imageProcessorInput)

