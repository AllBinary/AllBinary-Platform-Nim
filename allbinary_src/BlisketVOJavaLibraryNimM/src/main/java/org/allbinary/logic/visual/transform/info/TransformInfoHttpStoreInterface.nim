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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule

type
    TransformInfoHttpStoreInterface* = ref object of TransformInfoHttpInterface

proc newTransformInfoHttpStoreInterface*(): TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface()



method setStoreName*(this: TransformInfoHttpStoreInterface, value: string) =
        raise newJException("AbstractMethodError", "setStoreName")

method getStoreName*(this: TransformInfoHttpStoreInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

