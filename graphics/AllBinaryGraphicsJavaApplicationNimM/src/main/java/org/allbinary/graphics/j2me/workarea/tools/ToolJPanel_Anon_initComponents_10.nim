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
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel as ToolJPanelModule
export ToolJPanelModule

type
    ToolJPanel_Anon_initComponents_10* = ref object of MouseAdapter
        jouter*: ToolJPanel

proc newToolJPanel_Anon_initComponents_10*(jouter: ToolJPanel): ToolJPanel_Anon_initComponents_10
proc initToolJPanel_Anon_initComponents_10*(this: ToolJPanel_Anon_initComponents_10, jouter: ToolJPanel)
method mousePressed*(this: ToolJPanel_Anon_initComponents_10, evt: MouseEvent)

import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel as ToolJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsToolJPanel_Anon_initComponents_10(this: ToolJPanel_Anon_initComponents_10) =
    
    discard

proc initToolJPanel_Anon_initComponents_10*(this: ToolJPanel_Anon_initComponents_10, jouter: ToolJPanel) =
        when declared(initMouseAdapter): initMouseAdapter(this)
        this.initFieldsToolJPanel_Anon_initComponents_10()
        this.jouter = jouter

proc newToolJPanel_Anon_initComponents_10*(jouter: ToolJPanel): ToolJPanel_Anon_initComponents_10 =
    result = jnewNamed(ToolJPanel_Anon_initComponents_10(), "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_Anon_initComponents_10")
    initToolJPanel_Anon_initComponents_10(result, jouter)

method mousePressed*(this: ToolJPanel_Anon_initComponents_10, evt: MouseEvent) =
        this.jouter.fillRoundRectJButtonMousePressed(evt)

when declared(newToolJPanel_Anon_initComponents_10Hook1):
    newToolJPanel_Anon_initComponents_10Hook1 = proc (jouter: ToolJPanel): MouseAdapter = newToolJPanel_Anon_initComponents_10(jouter)

