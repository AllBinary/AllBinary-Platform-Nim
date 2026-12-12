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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule

type
    TransformHttpRequestDocument* = ref object of TransformDocumentInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        baseNode*: Node
        document*: Document

proc newTransformHttpRequestDocument*(pageContext: PageContext, weblisketSession: WeblisketSession): TransformHttpRequestDocument
proc newTransformHttpRequestDocument*(searchRequest: SearchRequest): TransformHttpRequestDocument
proc initTransformHttpRequestDocument*(this: TransformHttpRequestDocument, pageContext: PageContext, weblisketSession: WeblisketSession)
proc initTransformHttpRequestDocument*(this: TransformHttpRequestDocument, searchRequest: SearchRequest)
method getBaseNode*(this: TransformHttpRequestDocument): Node {.discardable.}
method getDoc*(this: TransformHttpRequestDocument): Document {.discardable.}
method log*(this: TransformHttpRequestDocument): string {.base, discardable.}

var TransformHttpRequestDocument_languageValue: string
var TransformHttpRequestDocument_languageSet = false
var TransformHttpRequestDocument_languageFailed = false
proc language*(t: typedesc[TransformHttpRequestDocument]): string =
    if not TransformHttpRequestDocument_languageSet:
        TransformHttpRequestDocument_languageSet = true
        try:
            TransformHttpRequestDocument_languageValue = "en"
        except JException:
            TransformHttpRequestDocument_languageFailed = true
            raise
    elif TransformHttpRequestDocument_languageFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformHttpRequestDocument")
    TransformHttpRequestDocument_languageValue

var TransformHttpRequestDocument_localValue: string
var TransformHttpRequestDocument_localSet = false
var TransformHttpRequestDocument_localFailed = false
proc local*(t: typedesc[TransformHttpRequestDocument]): string =
    if not TransformHttpRequestDocument_localSet:
        TransformHttpRequestDocument_localSet = true
        try:
            TransformHttpRequestDocument_localValue = "US"
        except JException:
            TransformHttpRequestDocument_localFailed = true
            raise
    elif TransformHttpRequestDocument_localFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformHttpRequestDocument")
    TransformHttpRequestDocument_localValue

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/communication/http/AcceptableResponseGenerator as AcceptableResponseGeneratorModule
export AcceptableResponseGeneratorModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformHttpRequestDocument(this: TransformHttpRequestDocument) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initTransformHttpRequestDocument*(this: TransformHttpRequestDocument, pageContext: PageContext, weblisketSession: WeblisketSession) =
        this.initFieldsTransformHttpRequestDocument()
        try:
            var contentType: string = AcceptableResponseGenerator.getInstance().get(HttpServletRequest(JObject(pageContext.getRequest())))
            this.document = DomDocumentHelper.create()
            var contentTypeNode: Node = this.document.createElement(contentType)
            var languageTypeNode: Node = this.document.createElement(TransformHttpRequestDocument.language)
            var localTypeNode: Node = this.document.createElement(TransformHttpRequestDocument.local)
            this.baseNode = localTypeNode
            languageTypeNode.appendChild(localTypeNode)
            contentTypeNode.appendChild(languageTypeNode)
            this.document.appendChild(contentTypeNode)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newTransformHttpRequestDocument*(pageContext: PageContext, weblisketSession: WeblisketSession): TransformHttpRequestDocument =
    result = jnewNamed(TransformHttpRequestDocument(), "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument")
    initTransformHttpRequestDocument(result, pageContext, weblisketSession)

proc initTransformHttpRequestDocument*(this: TransformHttpRequestDocument, searchRequest: SearchRequest) =
        this.initFieldsTransformHttpRequestDocument()
        try:
            var contentType: string = searchRequest.getContentType()
            this.document = DomDocumentHelper.create()
            var contentTypeNode: Node = this.document.createElement(contentType)
            var languageTypeNode: Node = this.document.createElement(TransformHttpRequestDocument.language)
            var localTypeNode: Node = this.document.createElement(TransformHttpRequestDocument.local)
            this.baseNode = localTypeNode
            languageTypeNode.appendChild(localTypeNode)
            contentTypeNode.appendChild(languageTypeNode)
            this.document.appendChild(contentTypeNode)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newTransformHttpRequestDocument*(searchRequest: SearchRequest): TransformHttpRequestDocument =
    result = jnewNamed(TransformHttpRequestDocument(), "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument")
    initTransformHttpRequestDocument(result, searchRequest)

method getBaseNode*(this: TransformHttpRequestDocument): Node {.discardable.} =
        return this.baseNode

method getDoc*(this: TransformHttpRequestDocument): Document {.discardable.} =
        return this.document

method log*(this: TransformHttpRequestDocument): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        if (not jIsNil(this.baseNode)):
            stringBuffer.append("BaseNode: ")
            stringBuffer.append(this.baseNode.getNodeName())
            discard
        else:
            stringBuffer.append("Log-Error: BaseNode is Null")
        stringBuffer.append("\nDocument: ")
        stringBuffer.append(XmlDocumentHelper.toString(this.document))
        return stringBuffer.toString()

