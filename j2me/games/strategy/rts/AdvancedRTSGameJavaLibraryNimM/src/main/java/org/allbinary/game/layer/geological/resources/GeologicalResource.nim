#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

type
    GeologicalResource* = ref object of JObject
        total*: int32
        initTotal*: int32

proc newGeologicalResource*(initTotal: int32): GeologicalResource
proc initGeologicalResource*(this: GeologicalResource, initTotal: int32)
method init*(this: GeologicalResource) {.base.}
method add*(this: GeologicalResource, value: int32) {.base.}
method remove*(this: GeologicalResource, value: int32) {.base.}
method getTotal*(this: GeologicalResource): int32 {.base, discardable.}
method setTotal*(this: GeologicalResource, total: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsGeologicalResource(this: GeologicalResource) =
    this.total = 0
    
    discard

proc initGeologicalResource*(this: GeologicalResource, initTotal: int32) =
        this.initFieldsGeologicalResource()
        this.initTotal = initTotal
        this.init()

proc newGeologicalResource*(initTotal: int32): GeologicalResource =
    result = jnewNamed(GeologicalResource(), "org.allbinary.game.layer.geological.resources.GeologicalResource")
    initGeologicalResource(result, initTotal)

method init*(this: GeologicalResource) {.base.} =
        this.setTotal(this.initTotal)

method add*(this: GeologicalResource, value: int32) {.base.} =
        let max: int32 = Integer.MAX_VALUE
        if this.getTotal() +% value > max:
            this.setTotal(max)
            discard
        else:
            this.setTotal(this.getTotal() +% value)

method remove*(this: GeologicalResource, value: int32) {.base.} =
        if this.getTotal() -% value < 0:
            this.setTotal(0)
            discard
        else:
            this.setTotal(this.getTotal() -% value)

method getTotal*(this: GeologicalResource): int32 {.base, discardable.} =
        return this.total

method setTotal*(this: GeologicalResource, total: int32) {.base.} =
        this.total = total

