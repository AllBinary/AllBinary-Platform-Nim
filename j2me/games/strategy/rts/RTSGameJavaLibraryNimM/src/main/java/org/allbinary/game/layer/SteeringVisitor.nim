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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/util/visitor/Visitor as VisitorModule
export VisitorModule

type
    SteeringVisitor* = ref object of Visitor
        list*: BasicArrayList

proc newSteeringVisitor*(): SteeringVisitor
method getList*(this: SteeringVisitor): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsSteeringVisitor(this: SteeringVisitor) =
    this.list = newBasicArrayListD()
    discard

proc initSteeringVisitor*(this: SteeringVisitor) =
    initVisitor(this)
    this.initFieldsSteeringVisitor()

proc newSteeringVisitor*(): SteeringVisitor =
    result = jnewNamed(SteeringVisitor(), "org.allbinary.game.layer.SteeringVisitor")
    initSteeringVisitor(result)

method getList*(this: SteeringVisitor): BasicArrayList {.base, discardable.} =
        return this.list

when declared(newSteeringVisitorHook0):
    newSteeringVisitorHook0 = proc (): Visitor = newSteeringVisitor()

