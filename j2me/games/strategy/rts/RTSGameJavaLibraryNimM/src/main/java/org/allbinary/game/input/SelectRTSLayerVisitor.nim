#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/visitor/Visitor as VisitorModule
export VisitorModule

type
    SelectRTSLayerVisitor* = ref object of Visitor

proc newSelectRTSLayerVisitor*(): SelectRTSLayerVisitor
proc initSelectRTSLayerVisitor*(this: SelectRTSLayerVisitor)



proc initSelectRTSLayerVisitor*(this: SelectRTSLayerVisitor) =
        initVisitor(this)
        discard
        discard

proc newSelectRTSLayerVisitor*(): SelectRTSLayerVisitor =
    result = jnewNamed(SelectRTSLayerVisitor(), "org.allbinary.game.input.SelectRTSLayerVisitor")
    initSelectRTSLayerVisitor(result)

when declared(newSelectRTSLayerVisitorHook0):
    newSelectRTSLayerVisitorHook0 = proc (): Visitor = newSelectRTSLayerVisitor()

