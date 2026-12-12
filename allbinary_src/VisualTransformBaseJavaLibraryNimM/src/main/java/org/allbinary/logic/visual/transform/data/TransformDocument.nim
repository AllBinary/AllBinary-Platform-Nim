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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule

type
    TransformDocument* = ref object of TransformDocumentInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        baseNode*: Node
        document*: Document

proc newTransformDocument*(): TransformDocument
proc initTransformDocument*(this: TransformDocument)
method getBaseNode*(this: TransformDocument): Node {.discardable.}
method getDoc*(this: TransformDocument): Document {.discardable.}
method log*(this: TransformDocument): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformDocument(this: TransformDocument) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initTransformDocument*(this: TransformDocument) =
        this.initFieldsTransformDocument()
        try:
            this.document = DomDocumentHelper.create()
            var allbinaryNode: Node = this.document.createElement("allbinary")
            this.baseNode = allbinaryNode
            this.document.appendChild(this.baseNode)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newTransformDocument*(): TransformDocument =
    result = jnewNamed(TransformDocument(), "org.allbinary.logic.visual.transform.data.TransformDocument")
    initTransformDocument(result)

method getBaseNode*(this: TransformDocument): Node {.discardable.} =
        return this.baseNode

method getDoc*(this: TransformDocument): Document {.discardable.} =
        return this.document

method log*(this: TransformDocument): string {.base, discardable.} =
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

