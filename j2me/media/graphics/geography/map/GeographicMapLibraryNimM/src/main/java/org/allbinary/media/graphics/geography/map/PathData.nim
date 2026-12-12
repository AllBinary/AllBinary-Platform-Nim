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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PathData* = ref object of JObject
        OFFSET*: int32

proc newPathData*(): PathData
proc getInstance*(t: typedesc[PathData]): PathData {.discardable.}


var PathData_instanceValue: PathData
var PathData_instanceSet = false
var PathData_instanceFailed = false
proc instance*(t: typedesc[PathData]): PathData =
    if not PathData_instanceSet:
        PathData_instanceSet = true
        try:
            PathData_instanceValue = newPathData()
        except JException:
            PathData_instanceFailed = true
            raise
    elif PathData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathData")
    PathData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPathData(this: PathData) =
    this.OFFSET = 400
    discard

proc initPathData*(this: PathData) =
    this.initFieldsPathData()

proc newPathData*(): PathData =
    result = jnewNamed(PathData(), "org.allbinary.media.graphics.geography.map.PathData")
    initPathData(result)

proc getInstance*(t: typedesc[PathData]): PathData {.discardable.} =
        return PathData.instance

when defined(jStaticCheck):
    proc jStaticCheckPathData() {.used.} =
        discard PathData.getInstance()
        discard PathData.instance


when defined(jClinits):
    proc jclinitPathData*() =
        discard PathData.instance


