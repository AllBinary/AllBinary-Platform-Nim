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
    ImageToolJFrame_Anon_initComponents_10* = ref object of ActionListener
        jouter*: ImageToolJFrame

proc newImageToolJFrame_Anon_initComponents_10*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_10
proc initImageToolJFrame_Anon_initComponents_10*(this: ImageToolJFrame_Anon_initComponents_10, jouter: ImageToolJFrame)
method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_10, evt: ActionEvent)

import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageToolJFrame_Anon_initComponents_10(this: ImageToolJFrame_Anon_initComponents_10) =
    
    discard

proc initImageToolJFrame_Anon_initComponents_10*(this: ImageToolJFrame_Anon_initComponents_10, jouter: ImageToolJFrame) =
        this.initFieldsImageToolJFrame_Anon_initComponents_10()
        this.jouter = jouter

proc newImageToolJFrame_Anon_initComponents_10*(jouter: ImageToolJFrame): ImageToolJFrame_Anon_initComponents_10 =
    result = jnewNamed(ImageToolJFrame_Anon_initComponents_10(), "org.allbinary.image.gui.ImageToolJFrame_Anon_initComponents_10")
    initImageToolJFrame_Anon_initComponents_10(result, jouter)

method actionPerformed*(this: ImageToolJFrame_Anon_initComponents_10, evt: ActionEvent) =
        this.jouter.createStripImageJMenuItemActionPerformed(evt)

