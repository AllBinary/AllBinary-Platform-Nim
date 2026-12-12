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
# package views.business.context.modules.storefront.customizer.bodies.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/GenericBodyValidation as GenericBodyValidationModule
export GenericBodyValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    GenericBodyCustomizerView* = ref object of HttpStoreComponentView
        logUtilOfGenericBodyCustomizerView*: LogUtil
        body*: GenericBodyValidation

converter jAsDomNodeInterface*(value: GenericBodyCustomizerView): DomNodeInterface = cast[DomNodeInterface](value)
proc newGenericBodyCustomizerView*(transformInfoInterface: TransformInfoInterface): GenericBodyCustomizerView
proc initGenericBodyCustomizerView*(this: GenericBodyCustomizerView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: GenericBodyCustomizerView) {.base.}
method toXmlNode*(this: GenericBodyCustomizerView, document: Document): Node {.base, discardable.}
method view*(this: GenericBodyCustomizerView): string {.discardable.}

var GenericBodyCustomizerView_NAMEValue: string
var GenericBodyCustomizerView_NAMESet = false
var GenericBodyCustomizerView_NAMEFailed = false
proc NAME*(t: typedesc[GenericBodyCustomizerView]): string =
    if not GenericBodyCustomizerView_NAMESet:
        GenericBodyCustomizerView_NAMESet = true
        try:
            GenericBodyCustomizerView_NAMEValue = "None"
        except JException:
            GenericBodyCustomizerView_NAMEFailed = true
            raise
    elif GenericBodyCustomizerView_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericBodyCustomizerView")
    GenericBodyCustomizerView_NAMEValue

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
proc initFieldsGenericBodyCustomizerView(this: GenericBodyCustomizerView) =
    this.logUtilOfGenericBodyCustomizerView = LogUtil.getInstance()
    
    discard

proc initGenericBodyCustomizerView*(this: GenericBodyCustomizerView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsGenericBodyCustomizerView()

proc newGenericBodyCustomizerView*(transformInfoInterface: TransformInfoInterface): GenericBodyCustomizerView =
    result = jnewNamed(GenericBodyCustomizerView(), "views.business.context.modules.storefront.customizer.bodies.generic.GenericBodyCustomizerView")
    initGenericBodyCustomizerView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: GenericBodyCustomizerView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.body)))
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method toXmlNode*(this: GenericBodyCustomizerView, document: Document): Node {.base, discardable.} =
        var pageName: string = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getWeblisketSession().getStoreName())
        if StringValidationUtil.getInstance().isEmpty(pageName):
            pageName = GenericBodyCustomizerView.NAME
        return ModDomHelper.createNameValueNodes(document, PageData.getInstance().NAME, pageName)

method view*(this: GenericBodyCustomizerView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newStoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success)
            return StringEscapeUtils.unescapeHtml3(jresult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfGenericBodyCustomizerView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newGenericBodyCustomizerViewHook1):
    newGenericBodyCustomizerViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newGenericBodyCustomizerView(transformInfoInterface)

