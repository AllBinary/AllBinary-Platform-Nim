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
# package views

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite as TransformInfoHttpCompositeModule
export TransformInfoHttpCompositeModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    HttpComponentView* = ref object of TransformInfoHttpComposite
        logUtilOfHttpComponentView*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        domNodeInterfaceVector*: BasicArrayList
        transformDocumentInterface*: TransformDocumentInterface
        NO_TYPE*: int32

converter jAsTransformInterface*(value: HttpComponentView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: HttpComponentView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: HttpComponentView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newHttpComponentView*(transformInfoInterface: TransformInfoInterface): HttpComponentView
proc initHttpComponentView*(this: HttpComponentView, transformInfoInterface: TransformInfoInterface)
method getTypeId*(this: HttpComponentView): int32 {.base, discardable.}
method getTransformDocumentInterface*(this: HttpComponentView): TransformDocumentInterface {.base, discardable.}
method setTransformDocumentInterface*(this: HttpComponentView, transformDocumentInterface: TransformDocumentInterface) {.base.}
method addDomNodeInterface*(this: HttpComponentView, domNodeInterface: DomNodeInterface) {.base.}
method toXmlDoc*(this: HttpComponentView): Document {.base, discardable.}
method getDoc*(this: HttpComponentView): Document {.base, discardable.}
method view*(this: HttpComponentView): string {.base, discardable.}
method getTransformInfoInterface*(this: HttpComponentView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/BasicTransformer as BasicTransformerModule
export BasicTransformerModule
import org/allbinary/logic/visual/transform/data/TransformHttpRequestDocumentFactory as TransformHttpRequestDocumentFactoryModule
export TransformHttpRequestDocumentFactoryModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsHttpComponentView(this: HttpComponentView) =
    this.logUtilOfHttpComponentView = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    this.NO_TYPE = 0
    discard

proc initHttpComponentView*(this: HttpComponentView, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoHttpComposite(this, transformInfoInterface)
        this.initFieldsHttpComponentView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfHttpComponentView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)
        this.domNodeInterfaceVector = newBasicArrayListD()
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()))

proc newHttpComponentView*(transformInfoInterface: TransformInfoInterface): HttpComponentView =
    result = jnewNamed(HttpComponentView(), "views.HttpComponentView")
    initHttpComponentView(result, transformInfoInterface)

method getTypeId*(this: HttpComponentView): int32 {.base, discardable.} =
        return this.NO_TYPE

method getTransformDocumentInterface*(this: HttpComponentView): TransformDocumentInterface {.base, discardable.} =
        return this.transformDocumentInterface

method setTransformDocumentInterface*(this: HttpComponentView, transformDocumentInterface: TransformDocumentInterface) {.base.} =
        this.transformDocumentInterface = transformDocumentInterface

method addDomNodeInterface*(this: HttpComponentView, domNodeInterface: DomNodeInterface) {.base.} =
        this.domNodeInterfaceVector.add(domNodeInterface)

method toXmlDoc*(this: HttpComponentView): Document {.base, discardable.} =
        try:
            let size: int32 = this.domNodeInterfaceVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.domNodeInterfaceVector.get(index)))
                    this.transformDocumentInterface.getBaseNode().appendChild(domNodeInterface.toXmlNode(this.transformDocumentInterface.getDoc()))
            return this.getTransformDocumentInterface().getDoc()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfHttpComponentView.put(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e)
            raise e

method getDoc*(this: HttpComponentView): Document {.base, discardable.} =
        var document: Document = this.getTransformInfoInterface().getDataDocument()
        var node: Node = DomNodeHelper.getFirstChildElement(document)
        if (not jIsNil(node)):
            var dataNode: Node = this.getTransformDocumentInterface().getDoc().importNode(node, true)
            if (not jIsNil(dataNode)):
                this.getTransformDocumentInterface().getBaseNode().appendChild(dataNode)
        return this.getTransformDocumentInterface().getDoc()

method view*(this: HttpComponentView): string {.base, discardable.} =
        try:
            this.toXmlDoc()
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newBasicTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfHttpComponentView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getTransformInfoInterface*(this: HttpComponentView): TransformInfoInterface {.discardable.} =
        return procCall(TransformInfoHttpComposite(this).getTransformInfoInterface())

when declared(newHttpComponentViewHook1):
    newHttpComponentViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TransformInfoHttpComposite = newHttpComponentView(transformInfoInterface)

