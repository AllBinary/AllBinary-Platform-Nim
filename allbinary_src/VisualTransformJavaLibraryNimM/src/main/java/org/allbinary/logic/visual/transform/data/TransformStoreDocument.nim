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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/visual/transform/data/TransformHttpRequestDocument as TransformHttpRequestDocumentModule
export TransformHttpRequestDocumentModule

type
    TransformStoreDocument* = ref object of TransformHttpRequestDocument
        logUtilOfTransformStoreDocument*: LogUtil

proc newTransformStoreDocument*(pageContext: PageContext, weblisketSession: WeblisketSession): TransformStoreDocument
proc newTransformStoreDocument*(searchRequest: SearchRequest): TransformStoreDocument
proc initTransformStoreDocument*(this: TransformStoreDocument, pageContext: PageContext, weblisketSession: WeblisketSession)
proc initTransformStoreDocument*(this: TransformStoreDocument, searchRequest: SearchRequest)

import org/allbinary/business/context/modules/storefront/StoreFrontViewFactory as StoreFrontViewFactoryModule
export StoreFrontViewFactoryModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformStoreDocument(this: TransformStoreDocument) =
    this.logUtilOfTransformStoreDocument = LogUtil.getInstance()
    discard

proc initTransformStoreDocument*(this: TransformStoreDocument, pageContext: PageContext, weblisketSession: WeblisketSession) =
        initTransformHttpRequestDocument(this, pageContext, weblisketSession)
        this.initFieldsTransformStoreDocument()
        try:
            var storeName: string = weblisketSession.getStoreName()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfTransformStoreDocument.putF(jstr("Using Session StoreName: ") & jstr(storeName), this, this.commonStrings.CONSTRUCTOR)
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(storeName).toXmlNode(this.getDoc()))
            this.getBaseNode().appendChild(newRequestParams(HttpServletRequest(JObject(pageContext.getRequest()))).toXmlNode(this.getDoc()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTransformStoreDocument.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newTransformStoreDocument*(pageContext: PageContext, weblisketSession: WeblisketSession): TransformStoreDocument =
    result = jnewNamed(TransformStoreDocument(), "org.allbinary.logic.visual.transform.data.TransformStoreDocument")
    initTransformStoreDocument(result, pageContext, weblisketSession)

proc initTransformStoreDocument*(this: TransformStoreDocument, searchRequest: SearchRequest) =
        initTransformHttpRequestDocument(this, searchRequest)
        this.initFieldsTransformStoreDocument()
        try:
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(searchRequest.getStoreFront().getName()).toXmlNode(this.getDoc()))
            this.getBaseNode().appendChild(searchRequest.getParams().getParamsNode(this.getDoc()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTransformStoreDocument.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newTransformStoreDocument*(searchRequest: SearchRequest): TransformStoreDocument =
    result = jnewNamed(TransformStoreDocument(), "org.allbinary.logic.visual.transform.data.TransformStoreDocument")
    initTransformStoreDocument(result, searchRequest)

when declared(newTransformStoreDocumentHook2):
    newTransformStoreDocumentHook2 = proc (pageContext: PageContext, weblisketSession: WeblisketSession): TransformHttpRequestDocument = newTransformStoreDocument(pageContext, weblisketSession)

when declared(newTransformStoreDocumentHook1):
    newTransformStoreDocumentHook1 = proc (searchRequest: SearchRequest): TransformHttpRequestDocument = newTransformStoreDocument(searchRequest)

