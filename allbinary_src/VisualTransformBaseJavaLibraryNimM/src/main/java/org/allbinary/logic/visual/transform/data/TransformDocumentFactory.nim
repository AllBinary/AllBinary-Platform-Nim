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
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule

type
    TransformDocumentFactory* = ref object of JObject

proc newTransformDocumentFactory*(): TransformDocumentFactory
proc initTransformDocumentFactory*(this: TransformDocumentFactory)
proc getInstance*(t: typedesc[TransformDocumentFactory]): TransformDocumentInterface {.discardable.}

import org/allbinary/logic/visual/transform/data/TransformDocument as TransformDocumentModule
export TransformDocumentModule


proc initTransformDocumentFactory*(this: TransformDocumentFactory) =
        discard
        discard

proc newTransformDocumentFactory*(): TransformDocumentFactory =
    result = jnewNamed(TransformDocumentFactory(), "org.allbinary.logic.visual.transform.data.TransformDocumentFactory")
    initTransformDocumentFactory(result)

proc getInstance*(t: typedesc[TransformDocumentFactory]): TransformDocumentInterface {.discardable.} =
        return TransformDocumentInterface(JObject(newTransformDocument()))

when defined(jStaticCheck):
    proc jStaticCheckTransformDocumentFactory() {.used.} =
        discard TransformDocumentFactory.getInstance()


