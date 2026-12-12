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
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/customizer/includes/style/css/CssCustomizerView as CssCustomizerViewModule
export CssCustomizerViewModule

type
    InsertCssValidationView* = ref object of CssCustomizerView
        logUtilOfInsertCssValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: InsertCssValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertCssValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertCssValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertCssValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertCssValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertCssValidationView*(transformInfoInterface: TransformInfoInterface): InsertCssValidationView
proc initInsertCssValidationView*(this: InsertCssValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertCssValidationView): Document {.discardable.}
method isValid*(this: InsertCssValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertCssValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertCssValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertCssValidationView, document: Document): Node {.base, discardable.}
method view*(this: InsertCssValidationView): string {.discardable.}
method getTransformInfoInterface*(this: InsertCssValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParams as NameSpaceRequestParamsModule
export NameSpaceRequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation as CssStyleValidationModule
export CssStyleValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil as StoreCustomizerComponentUtilModule
export StoreCustomizerComponentUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertCssValidationView(this: InsertCssValidationView) =
    this.logUtilOfInsertCssValidationView = LogUtil.getInstance()
    discard

proc initInsertCssValidationView*(this: InsertCssValidationView, transformInfoInterface: TransformInfoInterface) =
        initCssCustomizerView(this, transformInfoInterface)
        this.initFieldsInsertCssValidationView()
        var requestHashMap: HashMap = newNameSpaceRequestParams(this.getPageContext()).toHashMap()
        this.styleValidationInterface = newCssStyleValidation(requestHashMap)

proc newInsertCssValidationView*(transformInfoInterface: TransformInfoInterface): InsertCssValidationView =
    result = jnewNamed(InsertCssValidationView(), "views.business.context.modules.storefront.customizer.includes.style.css.template.retail.InsertCssValidationView")
    initInsertCssValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertCssValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertCssValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertCssValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID)
            if isValid == true:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.styleValidationInterface)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertCssValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertCssValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertCssValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertCssValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertCssValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: InsertCssValidationView): string {.discardable.} =
        try:
            return StoreCustomizerComponentUtil.getInstance().generate(this.abeClientInformation, this.getTransformInfoInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfInsertCssValidationView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getTransformInfoInterface*(this: InsertCssValidationView): TransformInfoInterface {.discardable.} =
        return procCall(CssCustomizerView(this).getTransformInfoInterface())

when declared(newInsertCssValidationViewHook1):
    newInsertCssValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): CssCustomizerView = newInsertCssValidationView(transformInfoInterface)

