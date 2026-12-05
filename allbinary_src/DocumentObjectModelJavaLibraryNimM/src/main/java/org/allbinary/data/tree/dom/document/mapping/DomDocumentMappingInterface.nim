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
# package org.allbinary.data.tree.dom.document.mapping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    DomDocumentMappingInterface* = ref object of JObject

proc newDomDocumentMappingInterface*(): DomDocumentMappingInterface = DomDocumentMappingInterface()



method toXmlDoc*(this: DomDocumentMappingInterface): Document {.base, discardable.} =
        raise newJException("AbstractMethodError", "toXmlDoc")

