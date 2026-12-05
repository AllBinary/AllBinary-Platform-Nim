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
# package org.allbinary.logic.visual.transform.data

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    TransformDocumentInterface* = ref object of JObject

proc newTransformDocumentInterface*(): TransformDocumentInterface = TransformDocumentInterface()



method getBaseNode*(this: TransformDocumentInterface): Node {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBaseNode")

method getDoc*(this: TransformDocumentInterface): Document {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDoc")

