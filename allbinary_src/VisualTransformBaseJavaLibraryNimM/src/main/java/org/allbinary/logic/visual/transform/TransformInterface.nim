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
# package org.allbinary.logic.visual.transform

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface as CompositeTransformInfoInterfaceModule
export CompositeTransformInfoInterfaceModule

type
    TransformInterface* = ref object of DomDocumentMappingInterface

converter jAsCompositeTransformInfoInterface*(value: TransformInterface): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newTransformInterface*(): TransformInterface = TransformInterface()



method getTypeId*(this: TransformInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTypeId")

method setTransformDocumentInterface*(this: TransformInterface, viewDocumentInterface: TransformDocumentInterface) {.base.} =
        raise newJException("AbstractMethodError", "setTransformDocumentInterface")

method getTransformDocumentInterface*(this: TransformInterface): TransformDocumentInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTransformDocumentInterface")

method view*(this: TransformInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "view")

