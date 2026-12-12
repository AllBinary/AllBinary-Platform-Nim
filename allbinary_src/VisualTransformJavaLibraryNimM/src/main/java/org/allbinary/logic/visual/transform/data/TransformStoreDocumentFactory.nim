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
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule

type
    TransformStoreDocumentFactory* = ref object of JObject

proc newTransformStoreDocumentFactory*(): TransformStoreDocumentFactory
proc initTransformStoreDocumentFactory*(this: TransformStoreDocumentFactory)
proc getInstance*(t: typedesc[TransformStoreDocumentFactory], pageContext: PageContext, weblisketSession: WeblisketSession): TransformDocumentInterface {.discardable.}
proc getInstance*(t: typedesc[TransformStoreDocumentFactory], searchRequest: SearchRequest): TransformDocumentInterface {.discardable.}

import org/allbinary/logic/visual/transform/data/TransformStoreDocument as TransformStoreDocumentModule
export TransformStoreDocumentModule


proc initTransformStoreDocumentFactory*(this: TransformStoreDocumentFactory) =
        discard
        discard

proc newTransformStoreDocumentFactory*(): TransformStoreDocumentFactory =
    result = jnewNamed(TransformStoreDocumentFactory(), "org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory")
    initTransformStoreDocumentFactory(result)

proc getInstance*(t: typedesc[TransformStoreDocumentFactory], pageContext: PageContext, weblisketSession: WeblisketSession): TransformDocumentInterface {.discardable.} =
        return TransformDocumentInterface(JObject(newTransformStoreDocument(pageContext, weblisketSession)))

proc getInstance*(t: typedesc[TransformStoreDocumentFactory], searchRequest: SearchRequest): TransformDocumentInterface {.discardable.} =
        return TransformDocumentInterface(JObject(newTransformStoreDocument(searchRequest)))

when defined(jStaticCheck):
    proc jStaticCheckTransformStoreDocumentFactory() {.used.} =
        discard TransformStoreDocumentFactory.getInstance(default(PageContext), default(WeblisketSession))
        discard TransformStoreDocumentFactory.getInstance(default(SearchRequest))


