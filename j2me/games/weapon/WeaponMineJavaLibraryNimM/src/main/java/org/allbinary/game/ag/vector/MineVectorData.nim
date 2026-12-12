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
# package org.allbinary.game.ag.vector

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MineVectorData* = ref object of JObject

proc newMineVectorData*(): MineVectorData
proc initMineVectorData*(this: MineVectorData)


var MineVectorData_pointsValue: JArray[JArray[JArray[int32]]]
var MineVectorData_pointsSet = false
var MineVectorData_pointsFailed = false
proc points*(t: typedesc[MineVectorData]): JArray[JArray[JArray[int32]]] =
    if not MineVectorData_pointsSet:
        MineVectorData_pointsSet = true
        try:
            MineVectorData_pointsValue = newJArrayFrom[JArray[JArray[int32]]]([newJArrayFrom[JArray[int32]]([newJArrayFromInts[int32]([10, 5]), newJArrayFromInts[int32]([2, 6]), newJArrayFromInts[int32]([1000, 1000]), newJArrayFromInts[int32]([2, 2]), newJArrayFromInts[int32]([10, 9]), newJArrayFromInts[int32]([1000, 1000]), newJArrayFromInts[int32]([10, 2]), newJArrayFromInts[int32]([2, 9]), newJArrayFromInts[int32]([1000, 1000]), newJArrayFromInts[int32]([2, 5]), newJArrayFromInts[int32]([10, 6]), newJArrayFromInts[int32]([1000, 1000]), newJArrayFromInts[int32]([7, 9]), newJArrayFromInts[int32]([5, 2]), newJArrayFromInts[int32]([1000, 1000]), newJArrayFromInts[int32]([7, 2]), newJArrayFromInts[int32]([5, 9]), newJArrayFromInts[int32]([1000, 1000])])])
        except JException:
            MineVectorData_pointsFailed = true
            raise
    elif MineVectorData_pointsFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MineVectorData")
    MineVectorData_pointsValue
proc `points=`*(t: typedesc[MineVectorData], value: JArray[JArray[JArray[int32]]]) =
    MineVectorData_pointsSet = true
    MineVectorData_pointsValue = value


proc initMineVectorData*(this: MineVectorData) =
        discard
        discard

proc newMineVectorData*(): MineVectorData =
    result = jnewNamed(MineVectorData(), "org.allbinary.game.ag.vector.MineVectorData")
    initMineVectorData(result)

when defined(jStaticCheck):
    proc jStaticCheckMineVectorData() {.used.} =
        discard MineVectorData.points


when defined(jClinits):
    proc jclinitMineVectorData*() =
        discard MineVectorData.points


