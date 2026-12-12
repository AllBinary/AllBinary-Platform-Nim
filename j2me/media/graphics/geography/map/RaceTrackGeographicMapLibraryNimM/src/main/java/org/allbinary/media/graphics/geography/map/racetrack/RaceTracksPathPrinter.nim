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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    RaceTracksPathPrinter* = ref object of JObject

proc newRaceTracksPathPrinter*(): RaceTracksPathPrinter
method printPath*(this: RaceTracksPathPrinter, list: BasicArrayList) {.base.}
method printPaths*(this: RaceTracksPathPrinter, list: BasicArrayList) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


proc initRaceTracksPathPrinter*(this: RaceTracksPathPrinter) =
    discard

proc newRaceTracksPathPrinter*(): RaceTracksPathPrinter =
    result = jnewNamed(RaceTracksPathPrinter(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter")
    initRaceTracksPathPrinter(result)

method printPath*(this: RaceTracksPathPrinter, list: BasicArrayList) {.base.} =
        let size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var anyType: JObject = list.get(index)
                PreLogUtil.put(newStringMaker().append("pathList.add(cellPositionFactory.getInstance").append(anyType.toString()).append(");").toString(), this, "printPath")

method printPaths*(this: RaceTracksPathPrinter, list: BasicArrayList) {.base.} =
        let size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                echo jstr(newStringMaker().append(" Path ").appendint(index).append(CommonLabels.getInstance().COLON_SEP).toString())
                this.printPath(BasicArrayList(JObject(list.get(index))))

