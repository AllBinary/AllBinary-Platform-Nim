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
# package views.business.context.modules.storefront.customizer.includes.meta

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
import views/business/context/modules/storefront/customizer/includes/meta/MetaView as MetaViewModule
export MetaViewModule

type
    InsertMetaValidationView* = ref object of MetaView
        logUtilOfInsertMetaValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: InsertMetaValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertMetaValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertMetaValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertMetaValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertMetaValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertMetaValidationView*(transformInfoInterface: TransformInfoInterface): InsertMetaValidationView
proc initInsertMetaValidationView*(this: InsertMetaValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertMetaValidationView): Document {.discardable.}
method isValid*(this: InsertMetaValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertMetaValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertMetaValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertMetaValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: InsertMetaValidationView): TransformInfoInterface {.discardable.}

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
proc initFieldsInsertMetaValidationView(this: InsertMetaValidationView) =
    this.logUtilOfInsertMetaValidationView = LogUtil.getInstance()
    discard

proc initInsertMetaValidationView*(this: InsertMetaValidationView, transformInfoInterface: TransformInfoInterface) =
        initMetaView(this, transformInfoInterface)
        this.initFieldsInsertMetaValidationView()

proc newInsertMetaValidationView*(transformInfoInterface: TransformInfoInterface): InsertMetaValidationView =
    result = jnewNamed(InsertMetaValidationView(), "views.business.context.modules.storefront.customizer.includes.meta.InsertMetaValidationView")
    initInsertMetaValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertMetaValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertMetaValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertMetaValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertMetaValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertMetaValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertMetaValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertMetaValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: InsertMetaValidationView): TransformInfoInterface {.discardable.} =
        return procCall(MetaView(this).getTransformInfoInterface())

when declared(newInsertMetaValidationViewHook1):
    newInsertMetaValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): MetaView = newInsertMetaValidationView(transformInfoInterface)

