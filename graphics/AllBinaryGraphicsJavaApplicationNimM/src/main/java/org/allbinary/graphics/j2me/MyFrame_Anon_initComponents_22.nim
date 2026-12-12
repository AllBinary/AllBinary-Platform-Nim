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
# package org.allbinary.graphics.j2me

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule

type
    MyFrame_Anon_initComponents_22* = ref object of MouseAdapter
        jouter*: MyFrame

proc newMyFrame_Anon_initComponents_22*(jouter: MyFrame): MyFrame_Anon_initComponents_22
proc initMyFrame_Anon_initComponents_22*(this: MyFrame_Anon_initComponents_22, jouter: MyFrame)
method mousePressed*(this: MyFrame_Anon_initComponents_22, evt: MouseEvent)

import org/allbinary/graphics/j2me/MyFrame as MyFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsMyFrame_Anon_initComponents_22(this: MyFrame_Anon_initComponents_22) =
    
    discard

proc initMyFrame_Anon_initComponents_22*(this: MyFrame_Anon_initComponents_22, jouter: MyFrame) =
        when declared(initMouseAdapter): initMouseAdapter(this)
        this.initFieldsMyFrame_Anon_initComponents_22()
        this.jouter = jouter

proc newMyFrame_Anon_initComponents_22*(jouter: MyFrame): MyFrame_Anon_initComponents_22 =
    result = jnewNamed(MyFrame_Anon_initComponents_22(), "org.allbinary.graphics.j2me.MyFrame_Anon_initComponents_22")
    initMyFrame_Anon_initComponents_22(result, jouter)

method mousePressed*(this: MyFrame_Anon_initComponents_22, evt: MouseEvent) =
        this.jouter.autoRotateGenerationJMenuItemMousePressed(evt)

when declared(newMyFrame_Anon_initComponents_22Hook1):
    newMyFrame_Anon_initComponents_22Hook1 = proc (jouter: MyFrame): MouseAdapter = newMyFrame_Anon_initComponents_22(jouter)

