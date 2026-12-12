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
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule

type
    TransformHttpRequestDocumentFactory* = ref object of JObject

proc newTransformHttpRequestDocumentFactory*(): TransformHttpRequestDocumentFactory
proc initTransformHttpRequestDocumentFactory*(this: TransformHttpRequestDocumentFactory)
proc getInstance*(t: typedesc[TransformHttpRequestDocumentFactory], pageContext: PageContext, weblisketSession: WeblisketSession): TransformDocumentInterface {.discardable.}

import org/allbinary/logic/visual/transform/data/TransformHttpRequestDocument as TransformHttpRequestDocumentModule
export TransformHttpRequestDocumentModule


proc initTransformHttpRequestDocumentFactory*(this: TransformHttpRequestDocumentFactory) =
        discard
        discard

proc newTransformHttpRequestDocumentFactory*(): TransformHttpRequestDocumentFactory =
    result = jnewNamed(TransformHttpRequestDocumentFactory(), "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory")
    initTransformHttpRequestDocumentFactory(result)

proc getInstance*(t: typedesc[TransformHttpRequestDocumentFactory], pageContext: PageContext, weblisketSession: WeblisketSession): TransformDocumentInterface {.discardable.} =
        return TransformDocumentInterface(JObject(newTransformHttpRequestDocument(pageContext, weblisketSession)))

when defined(jStaticCheck):
    proc jStaticCheckTransformHttpRequestDocumentFactory() {.used.} =
        discard TransformHttpRequestDocumentFactory.getInstance(default(PageContext), default(WeblisketSession))


