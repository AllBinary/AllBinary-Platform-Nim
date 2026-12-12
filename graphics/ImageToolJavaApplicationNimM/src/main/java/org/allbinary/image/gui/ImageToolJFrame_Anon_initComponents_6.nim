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
    ImageToolJFrame_Anon_initComponents_6* = ref object of ActionListener
        jouter*: ImageToolJFrame

proc newImageToolJFrame_Anon_initComponents_6*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_6
proc initImageToolJFrame_Anon_initComponents_6*(this: ImageToolJFrame_Anon_initComponents_6, jouter: ImageToolJFrame)
method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_6, evt: ActionEvent)

import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageToolJFrame_Anon_initComponents_6(this: ImageToolJFrame_Anon_initComponents_6) =
    
    discard

proc initImageToolJFrame_Anon_initComponents_6*(this: ImageToolJFrame_Anon_initComponents_6, jouter: ImageToolJFrame) =
        this.initFieldsImageToolJFrame_Anon_initComponents_6()
        this.jouter = jouter

proc newImageToolJFrame_Anon_initComponents_6*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_6 =
    result = jnewNamed(ImageToolJFrame_Anon_initComponents_6(), "org.allbinary.image.gui.ImageToolJFrame_Anon_initComponents_6")
    initImageToolJFrame_Anon_initComponents_6(result, jouter)

method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_6, evt: ActionEvent) =
        this.jouter.generateMirrorSpriteMenuItemActionPerformed(evt)

