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
# package views.admin.storefront.statistics

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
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
import views/admin/storefront/statistics/StoreFrontStatisticsComponent as StoreFrontStatisticsComponentModule
export StoreFrontStatisticsComponentModule

#extends StoreFrontComponent
type
    ValidationStoreFrontStatisticsView* = ref object of StoreFrontStatisticsComponent
        logUtilOfValidationStoreFrontStatisticsView*: LogUtil
        newStoreFrontInterfaceOfValidationStoreFrontStatisticsView*: StoreFrontInterface

converter jAsValidationComponentInterface*(value: ValidationStoreFrontStatisticsView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: ValidationStoreFrontStatisticsView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: ValidationStoreFrontStatisticsView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: ValidationStoreFrontStatisticsView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: ValidationStoreFrontStatisticsView): ValidationInterface = cast[ValidationInterface](value)
proc newValidationStoreFrontStatisticsView*(transformInfoInterface: TransformInfoInterface): ValidationStoreFrontStatisticsView
proc initValidationStoreFrontStatisticsView*(this: ValidationStoreFrontStatisticsView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: ValidationStoreFrontStatisticsView): bool {.base, discardable.}
method validationInfo*(this: ValidationStoreFrontStatisticsView): string {.base, discardable.}
method toValidationInfoDoc*(this: ValidationStoreFrontStatisticsView): Document {.base, discardable.}
method toValidationInfoNode*(this: ValidationStoreFrontStatisticsView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: ValidationStoreFrontStatisticsView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsValidationStoreFrontStatisticsView(this: ValidationStoreFrontStatisticsView) =
    this.logUtilOfValidationStoreFrontStatisticsView = LogUtil.getInstance()
    
    discard

proc initValidationStoreFrontStatisticsView*(this: ValidationStoreFrontStatisticsView, transformInfoInterface: TransformInfoInterface) =
        initStoreFrontStatisticsComponent(this, transformInfoInterface)
        this.initFieldsValidationStoreFrontStatisticsView()

proc newValidationStoreFrontStatisticsView*(transformInfoInterface: TransformInfoInterface): ValidationStoreFrontStatisticsView =
    result = jnewNamed(ValidationStoreFrontStatisticsView(), "views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
    initValidationStoreFrontStatisticsView(result, transformInfoInterface)

method isValid*(this: ValidationStoreFrontStatisticsView): bool {.base, discardable.} =
        try:
            var valid: bool = true
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfValidationStoreFrontStatisticsView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: ValidationStoreFrontStatisticsView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Never")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfValidationStoreFrontStatisticsView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: ValidationStoreFrontStatisticsView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ValidationStoreFrontStatisticsView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: ValidationStoreFrontStatisticsView): TransformInfoInterface {.discardable.} =
        return procCall(StoreFrontStatisticsComponent(this).getTransformInfoInterface())

when declared(newValidationStoreFrontStatisticsViewHook1):
    newValidationStoreFrontStatisticsViewHook1 = proc (transformInfoInterface: TransformInfoInterface): StoreFrontStatisticsComponent = newValidationStoreFrontStatisticsView(transformInfoInterface)

