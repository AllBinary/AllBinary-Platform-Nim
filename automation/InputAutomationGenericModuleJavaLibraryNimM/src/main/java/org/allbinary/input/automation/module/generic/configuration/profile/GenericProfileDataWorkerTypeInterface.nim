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
# package org.allbinary.input.automation.module.generic.configuration.profile

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    GenericProfileDataWorkerTypeInterface* = ref object of JObject

proc newGenericProfileDataWorkerTypeInterface*(): GenericProfileDataWorkerTypeInterface = GenericProfileDataWorkerTypeInterface()



method getName*(this: GenericProfileDataWorkerTypeInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method setName*(this: GenericProfileDataWorkerTypeInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method toString*(this: GenericProfileDataWorkerTypeInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

method toXmlNode*(this: GenericProfileDataWorkerTypeInterface, document: Document): Node {.base, discardable.} =
        raise newJException("AbstractMethodError", "toXmlNode")

