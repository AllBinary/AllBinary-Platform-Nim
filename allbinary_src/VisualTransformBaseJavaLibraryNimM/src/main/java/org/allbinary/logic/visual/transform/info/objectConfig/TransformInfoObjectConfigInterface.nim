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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoObjectConfigInterface* = ref object of DomDocumentMappingInterface

proc newTransformInfoObjectConfigInterface*(): TransformInfoObjectConfigInterface = TransformInfoObjectConfigInterface()



method containsView*(this: TransformInfoObjectConfigInterface, transformInfoInterface: TransformInfoInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "containsView")

method getName*(this: TransformInfoObjectConfigInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getTransformsGroup*(this: TransformInfoObjectConfigInterface, group: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTransformsGroup")

method getTransforms*(this: TransformInfoObjectConfigInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTransforms")

method getParentTransforms*(this: TransformInfoObjectConfigInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getParentTransforms")

method getGroupTransforms*(this: TransformInfoObjectConfigInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGroupTransforms")

method getOutputTypeName*(this: TransformInfoObjectConfigInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOutputTypeName")

method setOutputTypeName*(this: TransformInfoObjectConfigInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setOutputTypeName")

method getInputOutputTypeName*(this: TransformInfoObjectConfigInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInputOutputTypeName")

method getInputOutputTypeFile*(this: TransformInfoObjectConfigInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInputOutputTypeFile")

method getImportUriPath*(this: TransformInfoObjectConfigInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getImportUriPath")

method toString*(this: TransformInfoObjectConfigInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

