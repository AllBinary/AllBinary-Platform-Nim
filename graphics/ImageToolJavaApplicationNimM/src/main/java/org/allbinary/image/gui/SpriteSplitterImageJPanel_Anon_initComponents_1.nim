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
import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelModule
export SpriteSplitterImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    SpriteSplitterImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: SpriteSplitterImageJPanel

proc newSpriteSplitterImageJPanel_Anon_initComponents_1*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_initComponents_1
proc initSpriteSplitterImageJPanel_Anon_initComponents_1*(this: SpriteSplitterImageJPanel_Anon_initComponents_1, jouter: SpriteSplitterImageJPanel)
method paint*(this: SpriteSplitterImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsSpriteSplitterImageJPanel_Anon_initComponents_1(this: SpriteSplitterImageJPanel_Anon_initComponents_1) =
    
    discard

proc initSpriteSplitterImageJPanel_Anon_initComponents_1*(this: SpriteSplitterImageJPanel_Anon_initComponents_1, jouter: SpriteSplitterImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsSpriteSplitterImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newSpriteSplitterImageJPanel_Anon_initComponents_1*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(SpriteSplitterImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.SpriteSplitterImageJPanel_Anon_initComponents_1")
    initSpriteSplitterImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: SpriteSplitterImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newSpriteSplitterImageJPanel_Anon_initComponents_1Hook1):
    newSpriteSplitterImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: SpriteSplitterImageJPanel): JPanel = newSpriteSplitterImageJPanel_Anon_initComponents_1(jouter)

