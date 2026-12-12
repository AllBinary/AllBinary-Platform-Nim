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
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_process_1 as SpriteSplitterImageJPanel_Anon_process_1Module
export SpriteSplitterImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_1 as SpriteSplitterImageJPanel_Anon_initComponents_1Module
export SpriteSplitterImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_2 as SpriteSplitterImageJPanel_Anon_initComponents_2Module
export SpriteSplitterImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_3 as SpriteSplitterImageJPanel_Anon_initComponents_3Module
export SpriteSplitterImageJPanel_Anon_initComponents_3Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_4 as SpriteSplitterImageJPanel_Anon_initComponents_4Module
export SpriteSplitterImageJPanel_Anon_initComponents_4Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_5 as SpriteSplitterImageJPanel_Anon_initComponents_5Module
export SpriteSplitterImageJPanel_Anon_initComponents_5Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_6 as SpriteSplitterImageJPanel_Anon_initComponents_6Module
export SpriteSplitterImageJPanel_Anon_initComponents_6Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_7 as SpriteSplitterImageJPanel_Anon_initComponents_7Module
export SpriteSplitterImageJPanel_Anon_initComponents_7Module
import org/allbinary/image/gui/SpriteSplitterImageJPanel_Anon_initComponents_8 as SpriteSplitterImageJPanel_Anon_initComponents_8Module
export SpriteSplitterImageJPanel_Anon_initComponents_8Module

type
    SpriteSplitterImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        imageStrings*: ImageStrings
        imageProcessorInput*: ImageProcessorInput
        jresult*: BufferedImage
        generateJButton*: JButton
        heightReductionTextField*: JTextField
        increaseHeightTextField*: JTextField
        increaseWidthTextField*: JTextField
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jLabel4*: JLabel
        jLabel5*: JLabel
        jLabel6*: JLabel
        jLabel7*: JLabel
        jLabel8*: JLabel
        jPanel1*: JPanel
        jPanel2*: JPanel
        spriteTypeJComboBox*: JComboBox
        totalAnimationsJComboBox*: JComboBox
        totalFramesJComboBox*: JComboBox
        widthReductionTextField*: JTextField
        writeOverOriginalJCheckBox*: JCheckBox

converter jAsImageProcessedVisitor*(value: SpriteSplitterImageJPanel): ImageProcessedVisitor = cast[ImageProcessedVisitor](value)
converter jAsImageProcessorInputCompositeInterface*(value: SpriteSplitterImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newSpriteSplitterImageJPanel*(imageProcessorInput: ImageProcessorInput): SpriteSplitterImageJPanel
proc initSpriteSplitterImageJPanel*(this: SpriteSplitterImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: SpriteSplitterImageJPanel)
method initComponents*(this: SpriteSplitterImageJPanel)
method writeOverOriginalJCheckBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method generateJButtonActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method spriteTypeJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method totalAnimationsJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method totalFramesJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method widthReductionTextFieldActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method increaseWidthTextFieldActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: SpriteSplitterImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: SpriteSplitterImageJPanel, imageProcessorInput: ImageProcessorInput)
method visit*(this: SpriteSplitterImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32)

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/image/SpriteSplitterUtil as SpriteSplitterUtilModule
export SpriteSplitterUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule


# Java field initializers run after the base initializer
proc initFieldsSpriteSplitterImageJPanel(this: SpriteSplitterImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initSpriteSplitterImageJPanel*(this: SpriteSplitterImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsSpriteSplitterImageJPanel()
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput

proc newSpriteSplitterImageJPanel*(imageProcessorInput: ImageProcessorInput): SpriteSplitterImageJPanel =
    result = jnewNamed(SpriteSplitterImageJPanel(), "org.allbinary.image.gui.SpriteSplitterImageJPanel")
    initSpriteSplitterImageJPanel(result, imageProcessorInput)

method process*(this: SpriteSplitterImageJPanel) =
        newSpriteSplitterImageJPanel_Anon_process_1(this).start()

method initComponents*(this: SpriteSplitterImageJPanel) =
        this.writeOverOriginalJCheckBox = newJCheckBox()
        this.widthReductionTextField = newJTextField()
        this.jLabel5 = newJLabel()
        this.jPanel1 = newSpriteSplitterImageJPanel_Anon_initComponents_1(this)
        this.jLabel4 = newJLabel()
        this.jLabel6 = newJLabel()
        this.heightReductionTextField = newJTextField()
        this.generateJButton = newJButton()
        this.jPanel2 = newJPanel()
        this.jLabel1 = newJLabel()
        this.totalFramesJComboBox = newJComboBox()
        let size: int32 = 70
        let animationStringArray2: JArray[string] = newJArray[system.string](size -% 1, "")
        block:
            var index: int32 = 1
            while index < size:
                defer: index = index +% 1
                animationStringArray2[index -% 1] = jstr(index)
        this.totalFramesJComboBox.setModel(newDefaultComboBoxModel(animationStringArray2))
        this.jLabel2 = newJLabel()
        this.totalAnimationsJComboBox = newJComboBox()
        let animationStringArray: JArray[string] = newJArray[system.string](size -% 1, "")
        block:
            var index: int32 = 1
            while index < size:
                defer: index = index +% 1
                animationStringArray[index -% 1] = jstr(index)
        this.totalAnimationsJComboBox.setModel(newDefaultComboBoxModel(animationStringArray))
        this.jLabel3 = newJLabel()
        this.spriteTypeJComboBox = newJComboBox()
        this.spriteTypeJComboBox.setModel(newDefaultComboBoxModel(newJArrayFrom[string]([SpriteSplitterUtil.getInstance().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_SPRITE])))
        this.jLabel7 = newJLabel()
        this.increaseWidthTextField = newJTextField()
        this.jLabel8 = newJLabel()
        this.increaseHeightTextField = newJTextField()
        this.writeOverOriginalJCheckBox.setText("Write Over Original")
        this.writeOverOriginalJCheckBox.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_2(this))
        this.widthReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.widthReductionTextField.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_3(this))
        this.jLabel5.setText("Less Width:")
        this.jLabel4.setText("Results:")
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 0, Short.MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 184, Short.MAX_VALUE)))
        this.jLabel6.setText("Less Height:")
        this.heightReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.generateJButton.setText("Generate")
        this.generateJButton.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_4(this))
        this.jLabel1.setText("Row Total:")
        this.totalFramesJComboBox.setSelectedIndex(1)
        this.totalFramesJComboBox.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_5(this))
        this.jLabel2.setText("Column Total :")
        this.totalAnimationsJComboBox.setSelectedIndex(3)
        this.totalAnimationsJComboBox.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_6(this))
        this.jLabel3.setText("Type:")
        this.spriteTypeJComboBox.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_7(this))
        var jPanel2Layout: GroupLayout = newGroupLayout(this.jPanel2)
        this.jPanel2.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel3).addComponent(this.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
        this.jLabel7.setText("More Width:")
        this.increaseWidthTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.increaseWidthTextField.addActionListener(newSpriteSplitterImageJPanel_Anon_initComponents_8(this))
        this.jLabel8.setText("More Height:")
        this.increaseHeightTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, 415, Short.MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.generateJButton)).addGroup(layout.createSequentialGroup().addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel8).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE))).addGap(0, 0, Short.MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.writeOverOriginalJCheckBox).addComponent(this.generateJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))

method writeOverOriginalJCheckBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        discard

method generateJButtonActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        this.process()

method spriteTypeJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        let spriteSplitterUtil: SpriteSplitterUtil = SpriteSplitterUtil.getInstance()
        this.jLabel1.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex()])
        this.jLabel2.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex() +% 1])

method totalAnimationsJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        discard

method totalFramesJComboBoxActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        discard

method widthReductionTextFieldActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        discard

method increaseWidthTextFieldActionPerformed*(this: SpriteSplitterImageJPanel, evt: ActionEvent) =
        discard

method getImageProcessorInput*(this: SpriteSplitterImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: SpriteSplitterImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

method visit*(this: SpriteSplitterImageJPanel, generatedBufferedImage: BufferedImage, name: string, index: int32) =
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

when declared(newSpriteSplitterImageJPanelHook1):
    newSpriteSplitterImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newSpriteSplitterImageJPanel(imageProcessorInput)

