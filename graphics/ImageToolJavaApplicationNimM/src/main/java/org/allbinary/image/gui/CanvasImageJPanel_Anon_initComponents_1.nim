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
import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelModule
export CanvasImageJPanelModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    CanvasImageJPanel_Anon_initComponents_1* = ref object of JPanel
        jouter*: CanvasImageJPanel

proc newCanvasImageJPanel_Anon_initComponents_1*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_initComponents_1
proc initCanvasImageJPanel_Anon_initComponents_1*(this: CanvasImageJPanel_Anon_initComponents_1, jouter: CanvasImageJPanel)
method paint*(this: CanvasImageJPanel_Anon_initComponents_1, graphics: Graphics)

import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsCanvasImageJPanel_Anon_initComponents_1(this: CanvasImageJPanel_Anon_initComponents_1) =
    
    discard

proc initCanvasImageJPanel_Anon_initComponents_1*(this: CanvasImageJPanel_Anon_initComponents_1, jouter: CanvasImageJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsCanvasImageJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newCanvasImageJPanel_Anon_initComponents_1*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_initComponents_1 =
    result = jnewNamed(CanvasImageJPanel_Anon_initComponents_1(), "org.allbinary.image.gui.CanvasImageJPanel_Anon_initComponents_1")
    initCanvasImageJPanel_Anon_initComponents_1(result, jouter)

method paint*(this: CanvasImageJPanel_Anon_initComponents_1, graphics: Graphics) =
        if (not jIsNil(this.jouter.jresult)):
            graphics.drawImage(this.jouter.jresult, 0, 0, this.jouter.jresult.getWidth(nil), this.jouter.jresult.getHeight(nil), nil)

when declared(newCanvasImageJPanel_Anon_initComponents_1Hook1):
    newCanvasImageJPanel_Anon_initComponents_1Hook1 = proc (jouter: CanvasImageJPanel): JPanel = newCanvasImageJPanel_Anon_initComponents_1(jouter)

