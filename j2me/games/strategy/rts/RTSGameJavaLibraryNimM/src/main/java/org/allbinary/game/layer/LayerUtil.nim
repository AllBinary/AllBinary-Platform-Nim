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
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    LayerUtil* = ref object of JObject

proc newLayerUtil*(): LayerUtil
proc toString*(t: typedesc[LayerUtil], hashtable: ABHashtable, x: int32, y: int32, z: int32): string {.discardable.}

var LayerUtil_HASHTABLEValue: string
var LayerUtil_HASHTABLESet = false
var LayerUtil_HASHTABLEFailed = false
proc HASHTABLE*(t: typedesc[LayerUtil]): string =
    if not LayerUtil_HASHTABLESet:
        LayerUtil_HASHTABLESet = true
        try:
            LayerUtil_HASHTABLEValue = "Hashtable: "
        except JException:
            LayerUtil_HASHTABLEFailed = true
            raise
    elif LayerUtil_HASHTABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LayerUtil")
    LayerUtil_HASHTABLEValue

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule


proc initLayerUtil*(this: LayerUtil) =
    discard

proc newLayerUtil*(): LayerUtil =
    result = jnewNamed(LayerUtil(), "org.allbinary.game.layer.LayerUtil")
    initLayerUtil(result)

proc toString*(t: typedesc[LayerUtil], hashtable: ABHashtable, x: int32, y: int32, z: int32): string {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let positionStrings: PositionStrings = PositionStrings.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(LayerUtil.HASHTABLE)
        stringBuffer.append(StringUtil.getInstance().toString(hashtable))
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.X_LABEL)
        stringBuffer.appendint(x)
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.Y_LABEL)
        stringBuffer.appendint(y)
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.Z_LABEL)
        stringBuffer.appendint(z)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckLayerUtil() {.used.} =
        discard LayerUtil.toString(default(ABHashtable), default(int32), default(int32), default(int32))


