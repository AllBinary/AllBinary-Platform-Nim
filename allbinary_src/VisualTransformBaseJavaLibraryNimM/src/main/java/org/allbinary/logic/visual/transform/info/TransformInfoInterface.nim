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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    TransformInfoInterface* = ref object of TableMappingInterface

proc newTransformInfoInterface*(): TransformInfoInterface = TransformInfoInterface()



method log*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "log")

method override*(this: TransformInfoInterface, hashMap: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "override")

method getName*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method setStoreName*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreName")

method getStoreName*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

method getObjectFile*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getObjectFile")

method getObject*(this: TransformInfoInterface): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "getObject")

method getTemplateFilePath*(this: TransformInfoInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTemplateFilePath")

method getTemplateFile*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTemplateFile")

method getTemplate*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTemplate")

method getDataFilePath*(this: TransformInfoInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDataFilePath")

method getDataFile*(this: TransformInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDataFile")

method getDataDocument*(this: TransformInfoInterface): Document {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDataDocument")

method setName*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setObjectFile*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setObjectFile")

method setObject*(this: TransformInfoInterface, anyType: JObject) {.base.} =
        raise newJException("AbstractMethodError", "setObject")

method setObjectConfigInterface*(this: TransformInfoInterface, transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface) {.base.} =
        raise newJException("AbstractMethodError", "setObjectConfigInterface")

method getObjectConfigInterface*(this: TransformInfoInterface): TransformInfoObjectConfigInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getObjectConfigInterface")

method setTemplateFile*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTemplateFile")

method setTemplate*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTemplate")

method setDataFile*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setDataFile")

method setData*(this: TransformInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setData")

method setChild*(this: TransformInfoInterface) {.base.} =
        raise newJException("AbstractMethodError", "setChild")

method isChild*(this: TransformInfoInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isChild")

