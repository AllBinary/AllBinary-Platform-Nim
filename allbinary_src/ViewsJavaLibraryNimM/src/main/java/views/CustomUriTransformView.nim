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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    CustomUriTransformView* = ref object of TransformInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        transformInfoInterface*: TransformInfoInterface
        transformDocumentInterface*: TransformDocumentInterface
        NO_TYPE*: int32

proc newCustomUriTransformView*(transformInfoInterface: TransformInfoInterface): CustomUriTransformView
proc initCustomUriTransformView*(this: CustomUriTransformView, transformInfoInterface: TransformInfoInterface)
method getTypeId*(this: CustomUriTransformView): int32 {.discardable.}
method getTransformInfoInterface*(this: CustomUriTransformView): TransformInfoInterface {.base, discardable.}
method setTransformInfoInterface*(this: CustomUriTransformView, transformInfoInterface: TransformInfoInterface) {.base.}
method getTransformDocumentInterface*(this: CustomUriTransformView): TransformDocumentInterface {.discardable.}
method setTransformDocumentInterface*(this: CustomUriTransformView, transformDocumentInterface: TransformDocumentInterface)
method toXmlDoc*(this: CustomUriTransformView): Document {.discardable.}
method getDoc*(this: CustomUriTransformView): Document {.base, discardable.}
method view*(this: CustomUriTransformView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/TransformInfoCustomUriTransformer as TransformInfoCustomUriTransformerModule
export TransformInfoCustomUriTransformerModule
import org/allbinary/logic/visual/transform/data/TransformDocumentFactory as TransformDocumentFactoryModule
export TransformDocumentFactoryModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomUriTransformView(this: CustomUriTransformView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    this.NO_TYPE = 0
    discard

proc initCustomUriTransformView*(this: CustomUriTransformView, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsCustomUriTransformView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)
        this.setTransformInfoInterface(transformInfoInterface)
        this.setTransformDocumentInterface(TransformDocumentFactory.getInstance())

proc newCustomUriTransformView*(transformInfoInterface: TransformInfoInterface): CustomUriTransformView =
    result = jnewNamed(CustomUriTransformView(), "views.CustomUriTransformView")
    initCustomUriTransformView(result, transformInfoInterface)

method getTypeId*(this: CustomUriTransformView): int32 {.discardable.} =
        return this.NO_TYPE

method getTransformInfoInterface*(this: CustomUriTransformView): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method setTransformInfoInterface*(this: CustomUriTransformView, transformInfoInterface: TransformInfoInterface) {.base.} =
        this.transformInfoInterface = transformInfoInterface

method getTransformDocumentInterface*(this: CustomUriTransformView): TransformDocumentInterface {.discardable.} =
        return this.transformDocumentInterface

method setTransformDocumentInterface*(this: CustomUriTransformView, transformDocumentInterface: TransformDocumentInterface) =
        this.transformDocumentInterface = transformDocumentInterface

method toXmlDoc*(this: CustomUriTransformView): Document {.discardable.} =
        return this.transformDocumentInterface.getDoc()

method getDoc*(this: CustomUriTransformView): Document {.base, discardable.} =
        var document: Document = this.getTransformInfoInterface().getDataDocument()
        var dataNode: Node = this.getTransformDocumentInterface().getDoc().importNode(document.getFirstChild(), true)
        if (not jIsNil(dataNode)):
            this.getTransformDocumentInterface().getBaseNode().appendChild(dataNode)
        return this.getTransformDocumentInterface().getDoc()

method view*(this: CustomUriTransformView): string {.discardable.} =
        try:
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newTransformInfoCustomUriTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

