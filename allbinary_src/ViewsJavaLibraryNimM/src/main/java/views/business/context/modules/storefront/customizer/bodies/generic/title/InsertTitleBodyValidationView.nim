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
import views/business/context/modules/storefront/customizer/bodies/generic/title/TitleBodyCustomizerView as TitleBodyCustomizerViewModule
export TitleBodyCustomizerViewModule

type
    InsertTitleBodyValidationView* = ref object of TitleBodyCustomizerView
        logUtilOfInsertTitleBodyValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: InsertTitleBodyValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertTitleBodyValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertTitleBodyValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertTitleBodyValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertTitleBodyValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertTitleBodyValidationView*(transformInfoInterface: TransformInfoInterface): InsertTitleBodyValidationView
proc initInsertTitleBodyValidationView*(this: InsertTitleBodyValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertTitleBodyValidationView): Document {.discardable.}
method isValid*(this: InsertTitleBodyValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertTitleBodyValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertTitleBodyValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertTitleBodyValidationView, document: Document): Node {.base, discardable.}
method view*(this: InsertTitleBodyValidationView): string {.discardable.}
method getTransformInfoInterface*(this: InsertTitleBodyValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/title/TitleBodyValidation as TitleBodyValidationModule
export TitleBodyValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil as StoreCustomizerComponentUtilModule
export StoreCustomizerComponentUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertTitleBodyValidationView(this: InsertTitleBodyValidationView) =
    this.logUtilOfInsertTitleBodyValidationView = LogUtil.getInstance()
    discard

proc initInsertTitleBodyValidationView*(this: InsertTitleBodyValidationView, transformInfoInterface: TransformInfoInterface) =
        initTitleBodyCustomizerView(this, transformInfoInterface)
        this.initFieldsInsertTitleBodyValidationView()
        var requestHashMap: HashMap = newRequestParams(this.getPageContext()).toHashMap()
        this.titleBody = newTitleBodyValidation(requestHashMap)

proc newInsertTitleBodyValidationView*(transformInfoInterface: TransformInfoInterface): InsertTitleBodyValidationView =
    result = jnewNamed(InsertTitleBodyValidationView(), "views.business.context.modules.storefront.customizer.bodies.generic.title.InsertTitleBodyValidationView")
    initInsertTitleBodyValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertTitleBodyValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertTitleBodyValidationView): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertTitleBodyValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID)
            var isValid: bool = jUnboxBoolean(this.titleBody.isValid())
            if isValid == true:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.titleBody)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertTitleBodyValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertTitleBodyValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.titleBody.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertTitleBodyValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertTitleBodyValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertTitleBodyValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: InsertTitleBodyValidationView): string {.discardable.} =
        try:
            return StoreCustomizerComponentUtil.getInstance().generate(this.abeClientInformation, this.getTransformInfoInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfInsertTitleBodyValidationView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getTransformInfoInterface*(this: InsertTitleBodyValidationView): TransformInfoInterface {.discardable.} =
        return procCall(TitleBodyCustomizerView(this).getTransformInfoInterface())

when declared(newInsertTitleBodyValidationViewHook1):
    newInsertTitleBodyValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TitleBodyCustomizerView = newInsertTitleBodyValidationView(transformInfoInterface)

