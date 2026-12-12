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
# package org.allbinary.media.graphics.geography.map.platform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicPlatormGeographicMapCellType* = ref object of JObject
        types*: JArray[int32]

proc newBasicPlatormGeographicMapCellType*(types: BasicArrayList): BasicPlatormGeographicMapCellType
proc initBasicPlatormGeographicMapCellType*(this: BasicPlatormGeographicMapCellType, types: BasicArrayList)
proc createType*(t: typedesc[BasicPlatormGeographicMapCellType], `type`: int32): BasicPlatormGeographicMapCellType {.discardable.}
method isType*(this: BasicPlatormGeographicMapCellType, `type`: GeographicMapCellType): bool {.base, discardable.}
method hasType*(this: BasicPlatormGeographicMapCellType, `type`: int32): bool {.base, discardable.}

import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule


# Java field initializers run after the base initializer
proc initFieldsBasicPlatormGeographicMapCellType(this: BasicPlatormGeographicMapCellType) =
    
    discard

proc createType*(t: typedesc[BasicPlatormGeographicMapCellType], `type`: int32): BasicPlatormGeographicMapCellType {.discardable.} =
        let types: BasicArrayList = newBasicArrayListS(1)
        types.add(SmallIntegerSingletonFactory.getInstance().getAt(`type`))
        let basicPlatormGeographicMapCellType: BasicPlatormGeographicMapCellType = newBasicPlatormGeographicMapCellType(types)
        return basicPlatormGeographicMapCellType

proc initBasicPlatormGeographicMapCellType*(this: BasicPlatormGeographicMapCellType, types: BasicArrayList) =
        this.initFieldsBasicPlatormGeographicMapCellType()
        let size: int32 = types.size()
        let typeArray: JArray[int32] = newJArray[int32](size, default(int32))
        var typeAsInteger: int32 = 0
        var `type`: int32 = 0
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                typeAsInteger = (jUnboxInteger(types.get(index)))
                `type` = typeAsInteger.intValue()
                discard newGeographicMapCellType(`type`, 0)
                typeArray[index] = `type`
        this.types = typeArray

proc newBasicPlatormGeographicMapCellType*(types: BasicArrayList): BasicPlatormGeographicMapCellType =
    result = jnewNamed(BasicPlatormGeographicMapCellType(), "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType")
    initBasicPlatormGeographicMapCellType(result, types)

method isType*(this: BasicPlatormGeographicMapCellType, `type`: GeographicMapCellType): bool {.base, discardable.} =
        return this.hasType(`type`.getType())

method hasType*(this: BasicPlatormGeographicMapCellType, `type`: int32): bool {.base, discardable.} =
        let size: int32 = this.types.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if this.types[index] == `type`:
                    return true
        return false

when defined(jStaticCheck):
    proc jStaticCheckBasicPlatormGeographicMapCellType() {.used.} =
        discard BasicPlatormGeographicMapCellType.createType(default(int32))


