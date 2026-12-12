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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    ImageJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        canvasStrings*: CanvasStrings
        isDrawn*: bool
        bufferedImage*: BufferedImage

proc newImageJPanel*(bufferedImage: BufferedImage): ImageJPanel
proc initImageJPanel*(this: ImageJPanel, bufferedImage: BufferedImage)
method paint*(this: ImageJPanel, graphics: Graphics)
method initComponents*(this: ImageJPanel)



# Java field initializers run after the base initializer
proc initFieldsImageJPanel(this: ImageJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.canvasStrings = CanvasStrings.getInstance()
    this.isDrawn = false
    
    discard

proc initImageJPanel*(this: ImageJPanel, bufferedImage: BufferedImage) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsImageJPanel()
        this.initComponents()
        this.bufferedImage = bufferedImage
        this.setSize(this.bufferedImage.getWidth(nil), this.bufferedImage.getHeight(nil))

proc newImageJPanel*(bufferedImage: BufferedImage): ImageJPanel =
    result = jnewNamed(ImageJPanel(), "org.allbinary.image.gui.ImageJPanel")
    initImageJPanel(result, bufferedImage)

method paint*(this: ImageJPanel, graphics: Graphics) =
        if (not this.isDrawn):
            this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.PAINT)
            graphics.drawImage(this.bufferedImage, 0, 0, this.bufferedImage.getWidth(nil), this.bufferedImage.getHeight(nil), nil)
            this.isDrawn = true

method initComponents*(this: ImageJPanel) =
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 400, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 300, Short.MAX_VALUE))

when declared(newImageJPanelHook1):
    newImageJPanelHook1 = proc (bufferedImage: BufferedImage): JPanel = newImageJPanel(bufferedImage)

