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
# package views.business.context.modules.storefront.customizer.includes.meta

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/includes/meta/MetasValidation as MetasValidationModule
export MetasValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    MetaView* = ref object of HttpStoreComponentView
        logUtilOfMetaView*: LogUtil
        metasValidation*: MetasValidation

converter jAsDomNodeInterface*(value: MetaView): DomNodeInterface = cast[DomNodeInterface](value)
proc newMetaView*(transformInfoInterface: TransformInfoInterface): MetaView
proc initMetaView*(this: MetaView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: MetaView) {.base.}
method toXmlNode*(this: MetaView, document: Document): Node {.base, discardable.}
method view*(this: MetaView): string {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsMetaView(this: MetaView) =
    this.logUtilOfMetaView = LogUtil.getInstance()
    
    discard

proc initMetaView*(this: MetaView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsMetaView()
        this.metasValidation = newMetasValidation(this.getWeblisketSession().getStoreName())

proc newMetaView*(transformInfoInterface: TransformInfoInterface): MetaView =
    result = jnewNamed(MetaView(), "views.business.context.modules.storefront.customizer.includes.meta.MetaView")
    initMetaView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: MetaView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.metasValidation)))

method toXmlNode*(this: MetaView, document: Document): Node {.base, discardable.} =
        try:
            return this.metasValidation.toXmlNode(document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfMetaView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method view*(this: MetaView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfMetaView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newMetaViewHook1):
    newMetaViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newMetaView(transformInfoInterface)

