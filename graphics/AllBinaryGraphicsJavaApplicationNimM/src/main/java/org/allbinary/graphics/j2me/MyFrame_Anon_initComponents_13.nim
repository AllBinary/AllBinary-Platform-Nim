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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule

type
    MyFrame_Anon_initComponents_13* = ref object of ActionListener
        jouter*: MyFrame

proc newMyFrame_Anon_initComponents_13*(jouter: MyFrame): MyFrame_Anon_initComponents_13
proc initMyFrame_Anon_initComponents_13*(this: MyFrame_Anon_initComponents_13, jouter: MyFrame)
method actionPerformed*(this: MyFrame_Anon_initComponents_13, evt: ActionEvent)

import org/allbinary/graphics/j2me/MyFrame as MyFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsMyFrame_Anon_initComponents_13(this: MyFrame_Anon_initComponents_13) =
    
    discard

proc initMyFrame_Anon_initComponents_13*(this: MyFrame_Anon_initComponents_13, jouter: MyFrame) =
        this.initFieldsMyFrame_Anon_initComponents_13()
        this.jouter = jouter

proc newMyFrame_Anon_initComponents_13*(jouter: MyFrame): MyFrame_Anon_initComponents_13 =
    result = jnewNamed(MyFrame_Anon_initComponents_13(), "org.allbinary.graphics.j2me.MyFrame_Anon_initComponents_13")
    initMyFrame_Anon_initComponents_13(result, jouter)

method actionPerformed*(this: MyFrame_Anon_initComponents_13, evt: ActionEvent) =
        this.jouter.exportJMenuItem1ActionPerformed(evt)

