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
    MyFrame_Anon_initComponents_7* = ref object of MouseAdapter
        jouter*: MyFrame

proc newMyFrame_Anon_initComponents_7*(jouter: MyFrame): MyFrame_Anon_initComponents_7
proc initMyFrame_Anon_initComponents_7*(this: MyFrame_Anon_initComponents_7, jouter: MyFrame)
method mousePressed*(this: MyFrame_Anon_initComponents_7, evt: MouseEvent)

import org/allbinary/graphics/j2me/MyFrame as MyFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsMyFrame_Anon_initComponents_7(this: MyFrame_Anon_initComponents_7) =
    
    discard

proc initMyFrame_Anon_initComponents_7*(this: MyFrame_Anon_initComponents_7, jouter: MyFrame) =
        when declared(initMouseAdapter): initMouseAdapter(this)
        this.initFieldsMyFrame_Anon_initComponents_7()
        this.jouter = jouter

proc newMyFrame_Anon_initComponents_7*(jouter: MyFrame): MyFrame_Anon_initComponents_7 =
    result = jnewNamed(MyFrame_Anon_initComponents_7(), "org.allbinary.graphics.j2me.MyFrame_Anon_initComponents_7")
    initMyFrame_Anon_initComponents_7(result, jouter)

method mousePressed*(this: MyFrame_Anon_initComponents_7, evt: MouseEvent) =
        this.jouter.stopJjButtonMousePressed(evt)

when declared(newMyFrame_Anon_initComponents_7Hook1):
    newMyFrame_Anon_initComponents_7Hook1 = proc (jouter: MyFrame): MouseAdapter = newMyFrame_Anon_initComponents_7(jouter)

