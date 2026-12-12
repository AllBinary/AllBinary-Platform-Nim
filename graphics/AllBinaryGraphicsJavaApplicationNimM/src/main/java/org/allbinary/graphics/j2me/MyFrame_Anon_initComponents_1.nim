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
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule

type
    MyFrame_Anon_initComponents_1* = ref object of WindowAdapter
        jouter*: MyFrame

proc newMyFrame_Anon_initComponents_1*(jouter: MyFrame): MyFrame_Anon_initComponents_1
proc initMyFrame_Anon_initComponents_1*(this: MyFrame_Anon_initComponents_1, jouter: MyFrame)
method windowClosing*(this: MyFrame_Anon_initComponents_1, evt: WindowEvent)

import org/allbinary/graphics/j2me/MyFrame as MyFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsMyFrame_Anon_initComponents_1(this: MyFrame_Anon_initComponents_1) =
    
    discard

proc initMyFrame_Anon_initComponents_1*(this: MyFrame_Anon_initComponents_1, jouter: MyFrame) =
        when declared(initWindowAdapter): initWindowAdapter(this)
        this.initFieldsMyFrame_Anon_initComponents_1()
        this.jouter = jouter

proc newMyFrame_Anon_initComponents_1*(jouter: MyFrame): MyFrame_Anon_initComponents_1 =
    result = jnewNamed(MyFrame_Anon_initComponents_1(), "org.allbinary.graphics.j2me.MyFrame_Anon_initComponents_1")
    initMyFrame_Anon_initComponents_1(result, jouter)

method windowClosing*(this: MyFrame_Anon_initComponents_1, evt: WindowEvent) =
        this.jouter.exitForm(evt)

when declared(newMyFrame_Anon_initComponents_1Hook1):
    newMyFrame_Anon_initComponents_1Hook1 = proc (jouter: MyFrame): WindowAdapter = newMyFrame_Anon_initComponents_1(jouter)

