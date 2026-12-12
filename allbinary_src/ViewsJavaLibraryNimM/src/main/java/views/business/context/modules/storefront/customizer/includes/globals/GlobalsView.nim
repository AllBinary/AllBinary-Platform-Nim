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
# package views.business.context.modules.storefront.customizer.includes.globals

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/includes/globals/GlobalsValidation as GlobalsValidationModule
export GlobalsValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    GlobalsView* = ref object of HttpStoreComponentView
        logUtilOfGlobalsView*: LogUtil
        globalsValidation*: GlobalsValidation

converter jAsDomNodeInterface*(value: GlobalsView): DomNodeInterface = cast[DomNodeInterface](value)
proc newGlobalsView*(transformInfoInterface: TransformInfoInterface): GlobalsView
proc initGlobalsView*(this: GlobalsView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: GlobalsView) {.base.}
method toXmlNode*(this: GlobalsView, document: Document): Node {.base, discardable.}
method view*(this: GlobalsView): string {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsGlobalsView(this: GlobalsView) =
    this.logUtilOfGlobalsView = LogUtil.getInstance()
    
    discard

proc initGlobalsView*(this: GlobalsView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsGlobalsView()
        this.globalsValidation = newGlobalsValidation(this.getWeblisketSession().getStoreName())

proc newGlobalsView*(transformInfoInterface: TransformInfoInterface): GlobalsView =
    result = jnewNamed(GlobalsView(), "views.business.context.modules.storefront.customizer.includes.globals.GlobalsView")
    initGlobalsView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: GlobalsView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.globalsValidation)))

method toXmlNode*(this: GlobalsView, document: Document): Node {.base, discardable.} =
        try:
            return this.globalsValidation.toXmlNode(document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfGlobalsView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method view*(this: GlobalsView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfGlobalsView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newGlobalsViewHook1):
    newGlobalsViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newGlobalsView(transformInfoInterface)

