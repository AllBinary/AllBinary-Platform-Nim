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
# package views.business.context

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
    HttpContextView* = ref object of HttpComponentView
        logUtilOfHttpContextView*: LogUtil
        commonStringsOfHttpContextView*: CommonStrings

proc newHttpContextView*(transformInfoInterface: TransformInfoInterface): HttpContextView
proc initHttpContextView*(this: HttpContextView, transformInfoInterface: TransformInfoInterface)
method view*(this: HttpContextView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/visual/transform/ContextTransformer as ContextTransformerModule
export ContextTransformerModule
import org/allbinary/logic/visual/transform/data/TransformHttpRequestDocumentFactory as TransformHttpRequestDocumentFactoryModule
export TransformHttpRequestDocumentFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsHttpContextView(this: HttpContextView) =
    this.logUtilOfHttpContextView = LogUtil.getInstance()
    this.commonStringsOfHttpContextView = CommonStrings.getInstance()
    discard

proc initHttpContextView*(this: HttpContextView, transformInfoInterface: TransformInfoInterface) =
        initHttpComponentView(this, transformInfoInterface)
        this.initFieldsHttpContextView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfHttpContextView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStringsOfHttpContextView.CONSTRUCTOR)
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()))

proc newHttpContextView*(transformInfoInterface: TransformInfoInterface): HttpContextView =
    result = jnewNamed(HttpContextView(), "views.business.context.HttpContextView")
    initHttpContextView(result, transformInfoInterface)

method view*(this: HttpContextView): string {.discardable.} =
        try:
            this.toXmlDoc()
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newContextTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfHttpContextView.put(this.commonStringsOfHttpContextView.EXCEPTION, this, "view", e)
            raise e

when declared(newHttpContextViewHook1):
    newHttpContextViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpComponentView = newHttpContextView(transformInfoInterface)

