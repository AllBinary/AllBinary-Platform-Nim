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
import java/lang/Boolean as BooleanModule
export BooleanModule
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
import views/business/context/modules/storefront/customizer/includes/globals/GlobalsView as GlobalsViewModule
export GlobalsViewModule

type
    InsertGlobalsValidationView* = ref object of GlobalsView
        logUtilOfInsertGlobalsValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: InsertGlobalsValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertGlobalsValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertGlobalsValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertGlobalsValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertGlobalsValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertGlobalsValidationView*(transformInfoInterface: TransformInfoInterface): InsertGlobalsValidationView
proc initInsertGlobalsValidationView*(this: InsertGlobalsValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertGlobalsValidationView): Document {.discardable.}
method isValid*(this: InsertGlobalsValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertGlobalsValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertGlobalsValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertGlobalsValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: InsertGlobalsValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertGlobalsValidationView(this: InsertGlobalsValidationView) =
    this.logUtilOfInsertGlobalsValidationView = LogUtil.getInstance()
    discard

proc initInsertGlobalsValidationView*(this: InsertGlobalsValidationView, transformInfoInterface: TransformInfoInterface) =
        initGlobalsView(this, transformInfoInterface)
        this.initFieldsInsertGlobalsValidationView()

proc newInsertGlobalsValidationView*(transformInfoInterface: TransformInfoInterface): InsertGlobalsValidationView =
    result = jnewNamed(InsertGlobalsValidationView(), "views.business.context.modules.storefront.customizer.includes.globals.InsertGlobalsValidationView")
    initInsertGlobalsValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertGlobalsValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertGlobalsValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertGlobalsValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertGlobalsValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertGlobalsValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertGlobalsValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertGlobalsValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: InsertGlobalsValidationView): TransformInfoInterface {.discardable.} =
        return procCall(GlobalsView(this).getTransformInfoInterface())

when declared(newInsertGlobalsValidationViewHook1):
    newInsertGlobalsValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): GlobalsView = newInsertGlobalsValidationView(transformInfoInterface)

