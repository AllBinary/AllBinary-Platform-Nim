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
# package views.business.context.modules.storefront.customizer.bodies.generic.title

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/title/TitleBodyValidation as TitleBodyValidationModule
export TitleBodyValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    TitleBodyCustomizerView* = ref object of HttpStoreComponentView
        logUtilOfTitleBodyCustomizerView*: LogUtil
        titleBody*: TitleBodyValidation

converter jAsDomNodeInterface*(value: TitleBodyCustomizerView): DomNodeInterface = cast[DomNodeInterface](value)
proc newTitleBodyCustomizerView*(transformInfoInterface: TransformInfoInterface): TitleBodyCustomizerView
proc initTitleBodyCustomizerView*(this: TitleBodyCustomizerView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: TitleBodyCustomizerView) {.base.}
method toXmlNode*(this: TitleBodyCustomizerView, document: Document): Node {.base, discardable.}
method view*(this: TitleBodyCustomizerView): string {.discardable.}

var TitleBodyCustomizerView_NAMEValue: string
var TitleBodyCustomizerView_NAMESet = false
var TitleBodyCustomizerView_NAMEFailed = false
proc NAME*(t: typedesc[TitleBodyCustomizerView]): string =
    if not TitleBodyCustomizerView_NAMESet:
        TitleBodyCustomizerView_NAMESet = true
        try:
            TitleBodyCustomizerView_NAMEValue = "None"
        except JException:
            TitleBodyCustomizerView_NAMEFailed = true
            raise
    elif TitleBodyCustomizerView_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TitleBodyCustomizerView")
    TitleBodyCustomizerView_NAMEValue

import org/allbinary/business/page/PageData as PageDataModule
export PageDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/StoreTransformer as StoreTransformerModule
export StoreTransformerModule
import org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil as TransformTemplateCustomizerUtilModule
export TransformTemplateCustomizerUtilModule
import org/apache/commons/lang3/StringEscapeUtils as StringEscapeUtilsModule
export StringEscapeUtilsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTitleBodyCustomizerView(this: TitleBodyCustomizerView) =
    this.logUtilOfTitleBodyCustomizerView = LogUtil.getInstance()
    
    discard

proc initTitleBodyCustomizerView*(this: TitleBodyCustomizerView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsTitleBodyCustomizerView()

proc newTitleBodyCustomizerView*(transformInfoInterface: TransformInfoInterface): TitleBodyCustomizerView =
    result = jnewNamed(TitleBodyCustomizerView(), "views.business.context.modules.storefront.customizer.bodies.generic.title.TitleBodyCustomizerView")
    initTitleBodyCustomizerView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: TitleBodyCustomizerView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.titleBody)))
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method toXmlNode*(this: TitleBodyCustomizerView, document: Document): Node {.base, discardable.} =
        var pageName: string = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getWeblisketSession().getStoreName())
        if StringValidationUtil.getInstance().isEmpty(pageName):
            pageName = TitleBodyCustomizerView.NAME
        return ModDomHelper.createNameValueNodes(document, PageData.getInstance().NAME, pageName)

method view*(this: TitleBodyCustomizerView): string {.discardable.} =
        try:
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newStoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return StringEscapeUtils.unescapeHtml3(jresult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfTitleBodyCustomizerView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newTitleBodyCustomizerViewHook1):
    newTitleBodyCustomizerViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newTitleBodyCustomizerView(transformInfoInterface)

