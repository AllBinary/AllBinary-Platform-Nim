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
import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule

type
    MyFrame_Anon_initComponents_8* = ref object of ChangeListener
        jouter*: MyFrame

proc newMyFrame_Anon_initComponents_8*(jouter: MyFrame): MyFrame_Anon_initComponents_8
proc initMyFrame_Anon_initComponents_8*(this: MyFrame_Anon_initComponents_8, jouter: MyFrame)
method stateChanged*(this: MyFrame_Anon_initComponents_8, evt: ChangeEvent)

import org/allbinary/graphics/j2me/MyFrame as MyFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsMyFrame_Anon_initComponents_8(this: MyFrame_Anon_initComponents_8) =
    
    discard

proc initMyFrame_Anon_initComponents_8*(this: MyFrame_Anon_initComponents_8, jouter: MyFrame) =
        this.initFieldsMyFrame_Anon_initComponents_8()
        this.jouter = jouter

proc newMyFrame_Anon_initComponents_8*(jouter: MyFrame): MyFrame_Anon_initComponents_8 =
    result = jnewNamed(MyFrame_Anon_initComponents_8(), "org.allbinary.graphics.j2me.MyFrame_Anon_initComponents_8")
    initMyFrame_Anon_initComponents_8(result, jouter)

method stateChanged*(this: MyFrame_Anon_initComponents_8, evt: ChangeEvent) =
        this.jouter.jTabbedPaneStateChanged(evt)

