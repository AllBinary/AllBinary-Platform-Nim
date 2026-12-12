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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase as PathFinderGraphVisitorBaseModule
export PathFinderGraphVisitorBaseModule

type
    PathFinderGraphVisitorFactoryBase* = ref object of JObject

proc newPathFinderGraphVisitorFactoryBase*(): PathFinderGraphVisitorFactoryBase
method getInstance*(this: PathFinderGraphVisitorFactoryBase, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.base, discardable.}



proc initPathFinderGraphVisitorFactoryBase*(this: PathFinderGraphVisitorFactoryBase) =
    discard

proc newPathFinderGraphVisitorFactoryBase*(): PathFinderGraphVisitorFactoryBase =
    result = jnewNamed(PathFinderGraphVisitorFactoryBase(), "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase")
    initPathFinderGraphVisitorFactoryBase(result)

method getInstance*(this: PathFinderGraphVisitorFactoryBase, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.base, discardable.} =
        raise newJException("RuntimeException", "")

