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
import java/lang/Integer as IntegerModule
export IntegerModule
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
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/CanvasImageJPanel_Anon_process_1 as CanvasImageJPanel_Anon_process_1Module
export CanvasImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/CanvasImageJPanel_Anon_initComponents_1 as CanvasImageJPanel_Anon_initComponents_1Module
export CanvasImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/CanvasImageJPanel_Anon_initComponents_2 as CanvasImageJPanel_Anon_initComponents_2Module
export CanvasImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/CanvasImageJPanel_Anon_initComponents_3 as CanvasImageJPanel_Anon_initComponents_3Module
export CanvasImageJPanel_Anon_initComponents_3Module
import org/allbinary/image/gui/CanvasImageJPanel_Anon_initComponents_4 as CanvasImageJPanel_Anon_initComponents_4Module
export CanvasImageJPanel_Anon_initComponents_4Module
import org/allbinary/image/gui/CanvasImageJPanel_Anon_initComponents_5 as CanvasImageJPanel_Anon_initComponents_5Module
export CanvasImageJPanel_Anon_initComponents_5Module

type
    CanvasImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        imageStrings*: ImageStrings
        imageProcessorInput*: ImageProcessorInput
        jresult*: BufferedImage
        generateJButton*: JButton
        heightReductionTextField*: JTextField
        heightReductionTextField1*: JTextField
        jLabel4*: JLabel
        jLabel5*: JLabel
        jLabel6*: JLabel
        jLabel7*: JLabel
        jLabel8*: JLabel
        jPanel1*: JPanel
        jPanel2*: JPanel
        widthReductionTextField*: JTextField
        widthReductionTextField1*: JTextField
        writeOverOriginalJCheckBox*: JCheckBox

converter jAsImageProcessedVisitor*(value: CanvasImageJPanel): ImageProcessedVisitor = cast[ImageProcessedVisitor](value)
converter jAsImageProcessorInputCompositeInterface*(value: CanvasImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newCanvasImageJPanel*(imageProcessorInput: ImageProcessorInput): CanvasImageJPanel
proc initCanvasImageJPanel*(this: CanvasImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: CanvasImageJPanel)
method initComponents*(this: CanvasImageJPanel)
method writeOverOriginalJCheckBoxActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent)
method generateJButtonActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent)
method widthReductionTextFieldActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent)
method widthReductionTextField1ActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: CanvasImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: CanvasImageJPanel, imageProcessorInput: ImageProcessorInput)
method visit*(this: CanvasImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32)

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/image/CanvasExpandUtil as CanvasExpandUtilModule
export CanvasExpandUtilModule
import org/allbinary/media/image/CanvasTrimUtil as CanvasTrimUtilModule
export CanvasTrimUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule


# Java field initializers run after the base initializer
proc initFieldsCanvasImageJPanel(this: CanvasImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initCanvasImageJPanel*(this: CanvasImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsCanvasImageJPanel()
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput

proc newCanvasImageJPanel*(imageProcessorInput: ImageProcessorInput): CanvasImageJPanel =
    result = jnewNamed(CanvasImageJPanel(), "org.allbinary.image.gui.CanvasImageJPanel")
    initCanvasImageJPanel(result, imageProcessorInput)

method process*(this: CanvasImageJPanel) =
        newCanvasImageJPanel_Anon_process_1(this).start()

method initComponents*(this: CanvasImageJPanel) =
        this.writeOverOriginalJCheckBox = newJCheckBox()
        this.jPanel1 = newCanvasImageJPanel_Anon_initComponents_1(this)
        this.generateJButton = newJButton()
        this.jLabel4 = newJLabel()
        this.jPanel2 = newJPanel()
        this.jLabel5 = newJLabel()
        this.widthReductionTextField = newJTextField()
        this.jLabel6 = newJLabel()
        this.heightReductionTextField = newJTextField()
        this.widthReductionTextField1 = newJTextField()
        this.jLabel7 = newJLabel()
        this.jLabel8 = newJLabel()
        this.heightReductionTextField1 = newJTextField()
        this.writeOverOriginalJCheckBox.setSelected(true)
        this.writeOverOriginalJCheckBox.setText("Write Over Original")
        this.writeOverOriginalJCheckBox.addActionListener(newCanvasImageJPanel_Anon_initComponents_2(this))
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 0, Short.MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 196, Short.MAX_VALUE))
        this.generateJButton.setText("Generate")
        this.generateJButton.addActionListener(newCanvasImageJPanel_Anon_initComponents_3(this))
        this.jLabel4.setText("Results:")
        this.jLabel5.setText("Right:")
        this.widthReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.widthReductionTextField.addActionListener(newCanvasImageJPanel_Anon_initComponents_4(this))
        this.jLabel6.setText("Bottom")
        this.heightReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.widthReductionTextField1.setText(CommonPhoneStrings.getInstance().ZERO)
        this.widthReductionTextField1.addActionListener(newCanvasImageJPanel_Anon_initComponents_5(this))
        this.jLabel7.setText("Top")
        this.jLabel8.setText("Left:")
        this.heightReductionTextField1.setText(CommonPhoneStrings.getInstance().ZERO)
        var jPanel2Layout: GroupLayout = newGroupLayout(this.jPanel2)
        this.jPanel2.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel8).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addContainerGap(140, Short.MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addGap(0, 16, Short.MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel8).addComponent(this.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel7).addComponent(this.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)))))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel4).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.generateJButton))).addGap(0, 0, Short.MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.generateJButton).addComponent(this.writeOverOriginalJCheckBox)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))

method writeOverOriginalJCheckBoxActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent) =
        discard

method generateJButtonActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent) =
        this.process()

method widthReductionTextFieldActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent) =
        discard

method widthReductionTextField1ActionPerformed*(this: CanvasImageJPanel, evt: ActionEvent) =
        discard

method getImageProcessorInput*(this: CanvasImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: CanvasImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

method visit*(this: CanvasImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32) =
        this.logUtil.putF(this.commonStrings.VISIT, this, this.commonStrings.VISIT)
        this.jresult = generatedBufferedImage
        this.getParent().repaint()
        var file: JFile = this.imageProcessorInput.getFiles()[index]
        if (not this.writeOverOriginalJCheckBox.isSelected()):
            var filePath: string = file.getAbsolutePath()
            let extensionIndex: int32 = jIndexOf(filePath, this.imageStrings.PNG_EXTENSION)
            filePath = newStringMaker().append(jSubstring(filePath, 0, extensionIndex)).append(this.commonSeps.UNDERSCORE).append(name).append(this.imageStrings.PNG_EXTENSION).toString()
            file = newJFile(filePath)
        let isWritten: bool = ImageIO.write(RenderedImage(JObject(this.jresult)), this.imageStrings.PNG, file)
        this.logUtil.putF(newStringMaker().append("File: ").append(StringUtil.getInstance().toString(file)).append(" Wrote: ").appendboolean(isWritten).toString(), this, this.commonStrings.RUN)

when declared(newCanvasImageJPanelHook1):
    newCanvasImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newCanvasImageJPanel(imageProcessorInput)

