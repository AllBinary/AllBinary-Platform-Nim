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
# package org.allbinary.graphics.paint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/init/InitInterface as InitInterfaceModule
export InitInterfaceModule
import org/allbinary/init/UpdateInterface as UpdateInterfaceModule
export UpdateInterfaceModule
import org/allbinary/graphics/paint/PaintableInterface as PaintableInterfaceModule
export PaintableInterfaceModule

type
    InitUpdatePaintableInterface* = ref object of InitInterface

converter jAsUpdateInterface*(value: InitUpdatePaintableInterface): UpdateInterface = cast[UpdateInterface](value)
converter jAsPaintableInterface*(value: InitUpdatePaintableInterface): PaintableInterface = cast[PaintableInterface](value)
proc newInitUpdatePaintableInterface*(): InitUpdatePaintableInterface = InitUpdatePaintableInterface()



