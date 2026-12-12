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
    BasicComponentView* = ref object of TransformInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        transformDocumentInterface*: TransformDocumentInterface
        transformInfoInterface*: TransformInfoInterface
        NO_TYPE*: int32

proc newBasicComponentView*(transformInfoInterface: TransformInfoInterface): BasicComponentView
proc initBasicComponentView*(this: BasicComponentView, transformInfoInterface: TransformInfoInterface)
method getTypeId*(this: BasicComponentView): int32 {.discardable.}
method getTransformDocumentInterface*(this: BasicComponentView): TransformDocumentInterface {.discardable.}
method setTransformDocumentInterface*(this: BasicComponentView, transformDocumentInterface: TransformDocumentInterface)
method getTransformInfoInterface*(this: BasicComponentView): TransformInfoInterface {.base, discardable.}
method setTransformInfoInterface*(this: BasicComponentView, transformInfoInterface: TransformInfoInterface) {.base.}
method toXmlDoc*(this: BasicComponentView): Document {.discardable.}
method getDoc*(this: BasicComponentView): Document {.base, discardable.}
method view*(this: BasicComponentView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/BasicTransformer as BasicTransformerModule
export BasicTransformerModule
import org/allbinary/logic/visual/transform/data/TransformDocumentFactory as TransformDocumentFactoryModule
export TransformDocumentFactoryModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicComponentView(this: BasicComponentView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    this.NO_TYPE = 0
    discard

proc initBasicComponentView*(this: BasicComponentView, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsBasicComponentView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)
        this.setTransformInfoInterface(transformInfoInterface)
        this.setTransformDocumentInterface(TransformDocumentFactory.getInstance())

proc newBasicComponentView*(transformInfoInterface: TransformInfoInterface): BasicComponentView =
    result = jnewNamed(BasicComponentView(), "views.BasicComponentView")
    initBasicComponentView(result, transformInfoInterface)

method getTypeId*(this: BasicComponentView): int32 {.discardable.} =
        return this.NO_TYPE

method getTransformDocumentInterface*(this: BasicComponentView): TransformDocumentInterface {.discardable.} =
        return this.transformDocumentInterface

method setTransformDocumentInterface*(this: BasicComponentView, transformDocumentInterface: TransformDocumentInterface) =
        this.transformDocumentInterface = transformDocumentInterface

method getTransformInfoInterface*(this: BasicComponentView): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method setTransformInfoInterface*(this: BasicComponentView, transformInfoInterface: TransformInfoInterface) {.base.} =
        this.transformInfoInterface = transformInfoInterface

method toXmlDoc*(this: BasicComponentView): Document {.discardable.} =
        return this.transformDocumentInterface.getDoc()

method getDoc*(this: BasicComponentView): Document {.base, discardable.} =
        var document: Document = this.getTransformInfoInterface().getDataDocument()
        var dataNode: Node = this.getTransformDocumentInterface().getDoc().importNode(document.getFirstChild(), true)
        if (not jIsNil(dataNode)):
            this.getTransformDocumentInterface().getBaseNode().appendChild(dataNode)
        return this.getTransformDocumentInterface().getDoc()

method view*(this: BasicComponentView): string {.discardable.} =
        try:
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newBasicTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

