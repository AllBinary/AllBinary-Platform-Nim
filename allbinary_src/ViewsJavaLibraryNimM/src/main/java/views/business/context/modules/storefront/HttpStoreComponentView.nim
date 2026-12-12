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
# package views.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import views/HttpComponentView as HttpComponentViewModule
export HttpComponentViewModule

type
    HttpStoreComponentView* = ref object of HttpComponentView
        logUtilOfHttpStoreComponentView*: LogUtil
        commonStringsOfHttpStoreComponentView*: CommonStrings

proc newHttpStoreComponentView*(transformInfoInterface: TransformInfoInterface): HttpStoreComponentView
proc initHttpStoreComponentView*(this: HttpStoreComponentView, transformInfoInterface: TransformInfoInterface)
method view*(this: HttpStoreComponentView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/visual/transform/StoreTransformer as StoreTransformerModule
export StoreTransformerModule
import org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory as TransformStoreDocumentFactoryModule
export TransformStoreDocumentFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsHttpStoreComponentView(this: HttpStoreComponentView) =
    this.logUtilOfHttpStoreComponentView = LogUtil.getInstance()
    this.commonStringsOfHttpStoreComponentView = CommonStrings.getInstance()
    discard

proc initHttpStoreComponentView*(this: HttpStoreComponentView, transformInfoInterface: TransformInfoInterface) =
        initHttpComponentView(this, transformInfoInterface)
        this.initFieldsHttpStoreComponentView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfHttpStoreComponentView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStringsOfHttpStoreComponentView.CONSTRUCTOR)
        this.setTransformDocumentInterface(TransformStoreDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()))

proc newHttpStoreComponentView*(transformInfoInterface: TransformInfoInterface): HttpStoreComponentView =
    result = jnewNamed(HttpStoreComponentView(), "views.business.context.modules.storefront.HttpStoreComponentView")
    initHttpStoreComponentView(result, transformInfoInterface)

method view*(this: HttpStoreComponentView): string {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfHttpStoreComponentView.putF(this.commonStringsOfHttpStoreComponentView.START, this, "view")
            this.toXmlDoc()
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newStoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfHttpStoreComponentView.put(this.commonStringsOfHttpStoreComponentView.EXCEPTION, this, "view", e)
            raise e

when declared(newHttpStoreComponentViewHook1):
    newHttpStoreComponentViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpComponentView = newHttpStoreComponentView(transformInfoInterface)

