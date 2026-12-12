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
import org/allbinary/image/gui/MirrorImageJPanel_Anon_process_1 as MirrorImageJPanel_Anon_process_1Module
export MirrorImageJPanel_Anon_process_1Module
import org/allbinary/image/gui/MirrorImageJPanel_Anon_initComponents_1 as MirrorImageJPanel_Anon_initComponents_1Module
export MirrorImageJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/MirrorImageJPanel_Anon_initComponents_2 as MirrorImageJPanel_Anon_initComponents_2Module
export MirrorImageJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/MirrorImageJPanel_Anon_initComponents_3 as MirrorImageJPanel_Anon_initComponents_3Module
export MirrorImageJPanel_Anon_initComponents_3Module

type
    MirrorImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageStrings*: ImageStrings
        imageProcessorInput*: ImageProcessorInput
        jresult*: BufferedImage
        buttonGroup*: ButtonGroup
        generateJButton*: JButton
        horizontalJCheckBox*: JCheckBox
        jLabel2*: JLabel
        jLayeredPane1*: JLayeredPane
        jPanel1*: JPanel
        jPanel2*: JPanel
        jPanel3*: JPanel
        renameJRadioButton*: JRadioButton
        verticleJCheckBox*: JCheckBox
        writeOverOriginalJRadioButton*: JRadioButton

converter jAsImageProcessorInputCompositeInterface*(value: MirrorImageJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newMirrorImageJPanel*(imageProcessorInput: ImageProcessorInput): MirrorImageJPanel
proc initMirrorImageJPanel*(this: MirrorImageJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: MirrorImageJPanel)
method initComponents*(this: MirrorImageJPanel)
method generateJButtonActionPerformed*(this: MirrorImageJPanel, evt: ActionEvent)
method renameJRadioButtonActionPerformed*(this: MirrorImageJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: MirrorImageJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: MirrorImageJPanel, imageProcessorInput: ImageProcessorInput)

import org/allbinary/media/image/MirrorImageUtil as MirrorImageUtilModule
export MirrorImageUtilModule
import org/jdesktop/layout/GroupLayout as GroupLayoutQualifiedModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule


# Java field initializers run after the base initializer
proc initFieldsMirrorImageJPanel(this: MirrorImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initMirrorImageJPanel*(this: MirrorImageJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsMirrorImageJPanel()
        this.logUtil.putF("Starting", this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput

proc newMirrorImageJPanel*(imageProcessorInput: ImageProcessorInput): MirrorImageJPanel =
    result = jnewNamed(MirrorImageJPanel(), "org.allbinary.image.gui.MirrorImageJPanel")
    initMirrorImageJPanel(result, imageProcessorInput)

method process*(this: MirrorImageJPanel) =
        newMirrorImageJPanel_Anon_process_1(this).start()

method initComponents*(this: MirrorImageJPanel) =
        this.jLayeredPane1 = newJLayeredPane()
        this.buttonGroup = newButtonGroup()
        this.jPanel1 = newMirrorImageJPanel_Anon_initComponents_1(this)
        this.jPanel2 = newJPanel()
        this.horizontalJCheckBox = newJCheckBox()
        this.verticleJCheckBox = newJCheckBox()
        this.generateJButton = newJButton()
        this.renameJRadioButton = newJRadioButton()
        this.writeOverOriginalJRadioButton = newJRadioButton()
        this.jPanel3 = newJPanel()
        this.jLabel2 = newJLabel()
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 522, Short.MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 230, Short.MAX_VALUE))
        this.horizontalJCheckBox.setSelected(true)
        this.horizontalJCheckBox.setText("Horizontal")
        this.horizontalJCheckBox.setEnabled(false)
        this.verticleJCheckBox.setText("Verticle")
        this.verticleJCheckBox.setEnabled(false)
        this.generateJButton.setText("Generate")
        this.generateJButton.addActionListener(newMirrorImageJPanel_Anon_initComponents_2(this))
        this.renameJRadioButton.setText("Save As filename_mirror")
        this.renameJRadioButton.addActionListener(newMirrorImageJPanel_Anon_initComponents_3(this))
        this.writeOverOriginalJRadioButton.setText("Write Over Original")
        var jPanel2Layout: GroupLayout = newGroupLayout(this.jPanel2)
        this.jPanel2.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(this.verticleJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.horizontalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJRadioButton).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.renameJRadioButton).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).add(37, 37, 37)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.horizontalJCheckBox).add(this.verticleJCheckBox).add(this.writeOverOriginalJRadioButton).add(this.renameJRadioButton).add(this.generateJButton)).addContainerGap()))
        this.jLabel2.setText("Results:")
        var jPanel3Layout: GroupLayout = newGroupLayout(this.jPanel3)
        this.jPanel3.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(433, Short.MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))

method generateJButtonActionPerformed*(this: MirrorImageJPanel, evt: ActionEvent) =
        this.process()

method renameJRadioButtonActionPerformed*(this: MirrorImageJPanel, evt: ActionEvent) =
        discard

method getImageProcessorInput*(this: MirrorImageJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: MirrorImageJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

when declared(newMirrorImageJPanelHook1):
    newMirrorImageJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newMirrorImageJPanel(imageProcessorInput)

