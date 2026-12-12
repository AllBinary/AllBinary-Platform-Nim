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
import java/awt/event/KeyAdapter as KeyAdapterModule
export KeyAdapterModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelModule
export ImageUnifierJPanelModule

type
    ImageUnifierJPanel_Anon_initComponents_7* = ref object of KeyAdapter
        jouter*: ImageUnifierJPanel

proc newImageUnifierJPanel_Anon_initComponents_7*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_7
proc initImageUnifierJPanel_Anon_initComponents_7*(this: ImageUnifierJPanel_Anon_initComponents_7, jouter: ImageUnifierJPanel)
method keyPressed*(this: ImageUnifierJPanel_Anon_initComponents_7, evt: KeyEvent)
method keyTyped*(this: ImageUnifierJPanel_Anon_initComponents_7, evt: KeyEvent)

import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageUnifierJPanel_Anon_initComponents_7(this: ImageUnifierJPanel_Anon_initComponents_7) =
    
    discard

proc initImageUnifierJPanel_Anon_initComponents_7*(this: ImageUnifierJPanel_Anon_initComponents_7, jouter: ImageUnifierJPanel) =
        when declared(initKeyAdapter): initKeyAdapter(this)
        this.initFieldsImageUnifierJPanel_Anon_initComponents_7()
        this.jouter = jouter

proc newImageUnifierJPanel_Anon_initComponents_7*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_7 =
    result = jnewNamed(ImageUnifierJPanel_Anon_initComponents_7(), "org.allbinary.image.gui.ImageUnifierJPanel_Anon_initComponents_7")
    initImageUnifierJPanel_Anon_initComponents_7(result, jouter)

method keyPressed*(this: ImageUnifierJPanel_Anon_initComponents_7, evt: KeyEvent) =
        this.jouter.columnsJTextFieldKeyPressed(evt)

method keyTyped*(this: ImageUnifierJPanel_Anon_initComponents_7, evt: KeyEvent) =
        this.jouter.columnsJTextFieldKeyTyped(evt)

when declared(newImageUnifierJPanel_Anon_initComponents_7Hook1):
    newImageUnifierJPanel_Anon_initComponents_7Hook1 = proc (jouter: ImageUnifierJPanel): KeyAdapter = newImageUnifierJPanel_Anon_initComponents_7(jouter)

