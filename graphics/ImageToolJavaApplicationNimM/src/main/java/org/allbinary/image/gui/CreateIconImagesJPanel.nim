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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/CreateIconImagesJPanel_Anon_process_1 as CreateIconImagesJPanel_Anon_process_1Module
export CreateIconImagesJPanel_Anon_process_1Module
import org/allbinary/image/gui/CreateIconImagesJPanel_Anon_initComponents_1 as CreateIconImagesJPanel_Anon_initComponents_1Module
export CreateIconImagesJPanel_Anon_initComponents_1Module

type
    CreateIconImagesJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageProcessorInput*: ImageProcessorInput
        aboveJButton*: JButton

converter jAsImageProcessorInputCompositeInterface*(value: CreateIconImagesJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newCreateIconImagesJPanel*(imageProcessorInput: ImageProcessorInput): CreateIconImagesJPanel
proc initCreateIconImagesJPanel*(this: CreateIconImagesJPanel, imageProcessorInput: ImageProcessorInput)
method process*(this: CreateIconImagesJPanel)
method getImageProcessorInput*(this: CreateIconImagesJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: CreateIconImagesJPanel, imageProcessorInput: ImageProcessorInput)
method initComponents*(this: CreateIconImagesJPanel)
method aboveJButtonActionPerformed*(this: CreateIconImagesJPanel, evt: ActionEvent)

import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsCreateIconImagesJPanel(this: CreateIconImagesJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initCreateIconImagesJPanel*(this: CreateIconImagesJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsCreateIconImagesJPanel()
        this.initComponents()
        this.imageProcessorInput = imageProcessorInput
        var numberStringArray: JArray[string] = newJArray[system.string](101, "")
        numberStringArray[0] = jstr(-1)
        block:
            var index: int32 = 1
            while index < 100:
                defer: index = index +% 1
                numberStringArray[index] = jstr(index)
        let araster: Raster = this.imageProcessorInput.getBufferedImageArray()[0].getAlphaRaster()
        if (jIsNil(araster)):
            echo jstr("there is no Alpha channel!!!!!!!!!")
            discard
        else:
            echo jstr("Alpha channel found !")

proc newCreateIconImagesJPanel*(imageProcessorInput: ImageProcessorInput): CreateIconImagesJPanel =
    result = jnewNamed(CreateIconImagesJPanel(), "org.allbinary.image.gui.CreateIconImagesJPanel")
    initCreateIconImagesJPanel(result, imageProcessorInput)

method process*(this: CreateIconImagesJPanel) =
        newCreateIconImagesJPanel_Anon_process_1(this).start()

method getImageProcessorInput*(this: CreateIconImagesJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: CreateIconImagesJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput

method initComponents*(this: CreateIconImagesJPanel) =
        this.aboveJButton = newJButton()
        this.aboveJButton.setText("Process")
        this.aboveJButton.addActionListener(newCreateIconImagesJPanel_Anon_initComponents_1(this))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.aboveJButton).addGap(0, 335, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.aboveJButton).addContainerGap(286, Short.MAX_VALUE)))

method aboveJButtonActionPerformed*(this: CreateIconImagesJPanel, evt: ActionEvent) =
        this.process()

when declared(newCreateIconImagesJPanelHook1):
    newCreateIconImagesJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newCreateIconImagesJPanel(imageProcessorInput)

