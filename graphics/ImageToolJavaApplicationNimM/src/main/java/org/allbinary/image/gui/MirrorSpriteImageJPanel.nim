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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessorInputCompositeInterface as ImageProcessorInputCompositeInterfaceModule
export ImageProcessorInputCompositeInterfaceModule
import org/allbinary/media/image/ImageStrings as ImageStringsModule
export ImageStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/MirrorSpriteImageJPanel_Anon_process_1 as MirrorSpriteImageJPanel_Anon_process_1Module
export MirrorSpriteImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/MirrorSpriteImageJPanel_Anon_initComponents_1 as MirrorSpriteImageJPanel_Anon_initComponents_1Module
export MirrorSpriteImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/MirrorSpriteImageJPanel_Anon_initComponents_2 as MirrorSpriteImageJPanel_Anon_initComponents_2Module
export MirrorSpriteImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/MirrorSpriteImageJPanel_Anon_initComponents_3 as MirrorSpriteImageJPanel_Anon_initComponents_3Module
export MirrorSpriteImageJPanel_Anon_initComponents_3Module

type
    MirrorSpriteImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageStrings*: ImageStrings
        imageProcessorInput*: ImageProcessorInput
        jresult*: BufferedImage
        generateJButton*: JButton
        horizontalJCheckBox*: JCheckBox
        imageHeightIsFrameSizeJCheckBox*: JCheckBox
        jLabel2*: JLabel
        jLayeredPane1*: JLayeredPane
        jPanel1*: JPanel
        jPanel2*: JPanel
        jPanel3*: JPanel
        verticleJCheckBox*: JCheckBox
        writeOverOriginalJCheckBox*: JCheckBox

converter jAsImageProcessorInputCompositeInterface*(value: MirrorSpriteImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newMirrorSpriteImageJPanel*(imageProcessorInput: ImageProcessorInput): MirrorSpriteImageJPanel
proc initMirrorSpriteImageJPanel*(this: MirrorSpriteImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: MirrorSpriteImageJPanel)
method initComponents*(this: MirrorSpriteImageJPanel)
method generateJButtonActionPerformed*(this: MirrorSpriteImageJPanel, evt: ActionEvent)
method imageHeightIsFrameSizeJCheckBoxActionPerformed*(this: MirrorSpriteImageJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: MirrorSpriteImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: MirrorSpriteImageJPanel, imageProcessorInput: ImageProcessorInput)

import org/allbinary/media/image/BufferedImageUtil2 as BufferedImageUtil2Module
export BufferedImageUtil2Module
import org/allbinary/media/image/MirrorImageUtil as MirrorImageUtilModule
export MirrorImageUtilModule
import org/jdesktop/layout/GroupLayout as GroupLayoutQualifiedModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule


# Java field initializers run after the base initializer
proc initFieldsMirrorSpriteImageJPanel(this: MirrorSpriteImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initMirrorSpriteImageJPanel*(this: MirrorSpriteImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsMirrorSpriteImageJPanel()
        this.logUtil.putF("Starting", this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput

proc newMirrorSpriteImageJPanel*(imageProcessorInput: ImageProcessorInput): MirrorSpriteImageJPanel =
    result = jnewNamed(MirrorSpriteImageJPanel(), "org.allbinary.image.gui.MirrorSpriteImageJPanel")
    initMirrorSpriteImageJPanel(result, imageProcessorInput)

method process*(this: MirrorSpriteImageJPanel) =
        newMirrorSpriteImageJPanel_Anon_process_1(this).start()

method initComponents*(this: MirrorSpriteImageJPanel) =
        this.jLayeredPane1 = newJLayeredPane()
        this.jPanel1 = newMirrorSpriteImageJPanel_Anon_initComponents_1(this)
        this.jPanel2 = newJPanel()
        this.imageHeightIsFrameSizeJCheckBox = newJCheckBox()
        this.horizontalJCheckBox = newJCheckBox()
        this.verticleJCheckBox = newJCheckBox()
        this.writeOverOriginalJCheckBox = newJCheckBox()
        this.generateJButton = newJButton()
        this.jPanel3 = newJPanel()
        this.jLabel2 = newJLabel()
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 507, Short.MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 230, Short.MAX_VALUE))
        this.imageHeightIsFrameSizeJCheckBox.setSelected(true)
        this.imageHeightIsFrameSizeJCheckBox.setText("Image Height Is Frame Size")
        this.imageHeightIsFrameSizeJCheckBox.setEnabled(false)
        this.imageHeightIsFrameSizeJCheckBox.addActionListener(newMirrorSpriteImageJPanel_Anon_initComponents_2(this))
        this.horizontalJCheckBox.setSelected(true)
        this.horizontalJCheckBox.setText("Horizontal")
        this.horizontalJCheckBox.setEnabled(false)
        this.verticleJCheckBox.setText("Verticle")
        this.verticleJCheckBox.setEnabled(false)
        this.writeOverOriginalJCheckBox.setText("Write Over Original")
        this.generateJButton.setText("Generate")
        this.generateJButton.addActionListener(newMirrorSpriteImageJPanel_Anon_initComponents_3(this))
        var jPanel2Layout: GroupLayout = newGroupLayout(this.jPanel2)
        this.jPanel2.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(this.verticleJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.horizontalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.imageHeightIsFrameSizeJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.imageHeightIsFrameSizeJCheckBox, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(this.horizontalJCheckBox).add(this.verticleJCheckBox).add(this.writeOverOriginalJCheckBox).add(this.generateJButton, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)).addContainerGap()))
        this.jLabel2.setText("Results:")
        var jPanel3Layout: GroupLayout = newGroupLayout(this.jPanel3)
        this.jPanel3.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(448, Short.MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))

method generateJButtonActionPerformed*(this: MirrorSpriteImageJPanel, evt: ActionEvent) =
        this.process()

method imageHeightIsFrameSizeJCheckBoxActionPerformed*(this: MirrorSpriteImageJPanel, evt: ActionEvent) =
        discard

method getImageProcessorInput*(this: MirrorSpriteImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: MirrorSpriteImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

when declared(newMirrorSpriteImageJPanelHook1):
    newMirrorSpriteImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newMirrorSpriteImageJPanel(imageProcessorInput)

