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
# package org.allbinary.data.tree.dom.document

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule

type
    DomDocumentQueueInterface* = ref object of JObject

proc newDomDocumentQueueInterface*(): DomDocumentQueueInterface = DomDocumentQueueInterface()



method offer*(this: DomDocumentQueueInterface, domDocumentMappingInterface: DomDocumentMappingInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "offer")

method remove*(this: DomDocumentQueueInterface): DomDocumentMappingInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "remove")

