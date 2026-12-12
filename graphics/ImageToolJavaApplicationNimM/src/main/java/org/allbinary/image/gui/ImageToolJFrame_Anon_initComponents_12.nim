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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameModule
export ImageToolJFrameModule

type
    ImageToolJFrame_Anon_initComponents_12* = ref object of ActionListener
        jouter*: ImageToolJFrame

proc newImageToolJFrame_Anon_initComponents_12*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_12
proc initImageToolJFrame_Anon_initComponents_12*(this: ImageToolJFrame_Anon_initComponents_12, jouter: ImageToolJFrame)
method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_12, evt: ActionEvent)

import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageToolJFrame_Anon_initComponents_12(this: ImageToolJFrame_Anon_initComponents_12) =
    
    discard

proc initImageToolJFrame_Anon_initComponents_12*(this: ImageToolJFrame_Anon_initComponents_12, jouter: ImageToolJFrame) =
        this.initFieldsImageToolJFrame_Anon_initComponents_12()
        this.jouter = jouter

proc newImageToolJFrame_Anon_initComponents_12*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_12 =
    result = jnewNamed(ImageToolJFrame_Anon_initComponents_12(), "org.allbinary.image.gui.ImageToolJFrame_Anon_initComponents_12")
    initImageToolJFrame_Anon_initComponents_12(result, jouter)

method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_12, evt: ActionEvent) =
        this.jouter.scaleImagesJMenuItemActionPerformed(evt)

