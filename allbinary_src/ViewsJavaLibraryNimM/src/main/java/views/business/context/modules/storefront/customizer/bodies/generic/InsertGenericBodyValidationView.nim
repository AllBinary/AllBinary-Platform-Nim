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
import views/business/context/modules/storefront/customizer/bodies/generic/GenericBodyCustomizerView as GenericBodyCustomizerViewModule
export GenericBodyCustomizerViewModule

type
    InsertGenericBodyValidationView* = ref object of GenericBodyCustomizerView
        logUtilOfInsertGenericBodyValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: InsertGenericBodyValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertGenericBodyValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertGenericBodyValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertGenericBodyValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertGenericBodyValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertGenericBodyValidationView*(transformInfoInterface: TransformInfoInterface): InsertGenericBodyValidationView
proc initInsertGenericBodyValidationView*(this: InsertGenericBodyValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertGenericBodyValidationView): Document {.discardable.}
method isValid*(this: InsertGenericBodyValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertGenericBodyValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertGenericBodyValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertGenericBodyValidationView, document: Document): Node {.base, discardable.}
method view*(this: InsertGenericBodyValidationView): string {.discardable.}
method getTransformInfoInterface*(this: InsertGenericBodyValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/GenericBodyValidation as GenericBodyValidationModule
export GenericBodyValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil as StoreCustomizerComponentUtilModule
export StoreCustomizerComponentUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertGenericBodyValidationView(this: InsertGenericBodyValidationView) =
    this.logUtilOfInsertGenericBodyValidationView = LogUtil.getInstance()
    discard

proc initInsertGenericBodyValidationView*(this: InsertGenericBodyValidationView, transformInfoInterface: TransformInfoInterface) =
        initGenericBodyCustomizerView(this, transformInfoInterface)
        this.initFieldsInsertGenericBodyValidationView()
        var requestHashMap: HashMap = newRequestParams(this.getPageContext()).toHashMap()
        this.body = newGenericBodyValidation(requestHashMap)

proc newInsertGenericBodyValidationView*(transformInfoInterface: TransformInfoInterface): InsertGenericBodyValidationView =
    result = jnewNamed(InsertGenericBodyValidationView(), "views.business.context.modules.storefront.customizer.bodies.generic.InsertGenericBodyValidationView")
    initInsertGenericBodyValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertGenericBodyValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertGenericBodyValidationView): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertGenericBodyValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID)
            var isValid: bool = jUnboxBoolean(this.body.isValid())
            if isValid == true:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.body)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertGenericBodyValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertGenericBodyValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.body.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertGenericBodyValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertGenericBodyValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertGenericBodyValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: InsertGenericBodyValidationView): string {.discardable.} =
        try:
            return StoreCustomizerComponentUtil.getInstance().generate(this.abeClientInformation, this.getTransformInfoInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfInsertGenericBodyValidationView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getTransformInfoInterface*(this: InsertGenericBodyValidationView): TransformInfoInterface {.discardable.} =
        return procCall(GenericBodyCustomizerView(this).getTransformInfoInterface())

when declared(newInsertGenericBodyValidationViewHook1):
    newInsertGenericBodyValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): GenericBodyCustomizerView = newInsertGenericBodyValidationView(transformInfoInterface)

