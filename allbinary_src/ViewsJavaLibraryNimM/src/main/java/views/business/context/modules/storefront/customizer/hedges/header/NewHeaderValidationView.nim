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
# package views.business.context.modules.storefront.customizer.hedges.header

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
import views/business/context/modules/storefront/customizer/hedges/header/TopBarView as TopBarViewModule
export TopBarViewModule

type
    NewHeaderValidationView* = ref object of TopBarView
        logUtilOfNewHeaderValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: NewHeaderValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewHeaderValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewHeaderValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewHeaderValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewHeaderValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newNewHeaderValidationView*(transformInfoInterface: TransformInfoInterface): NewHeaderValidationView
proc initNewHeaderValidationView*(this: NewHeaderValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: NewHeaderValidationView): Document {.discardable.}
method isValid*(this: NewHeaderValidationView): bool {.base, discardable.}
method validationInfo*(this: NewHeaderValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewHeaderValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewHeaderValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: NewHeaderValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/hedges/heading/HeadingValidation as HeadingValidationModule
export HeadingValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsNewHeaderValidationView(this: NewHeaderValidationView) =
    this.logUtilOfNewHeaderValidationView = LogUtil.getInstance()
    discard

proc initNewHeaderValidationView*(this: NewHeaderValidationView, transformInfoInterface: TransformInfoInterface) =
        initTopBarView(this, transformInfoInterface)
        this.initFieldsNewHeaderValidationView()
        this.heading = newHeadingValidation()

proc newNewHeaderValidationView*(transformInfoInterface: TransformInfoInterface): NewHeaderValidationView =
    result = jnewNamed(NewHeaderValidationView(), "views.business.context.modules.storefront.customizer.hedges.header.NewHeaderValidationView")
    initNewHeaderValidationView(result, transformInfoInterface)

method toXmlDoc*(this: NewHeaderValidationView): Document {.discardable.} =
        return nil

method isValid*(this: NewHeaderValidationView): bool {.base, discardable.} =
        try:
            CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this)))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewHeaderValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: NewHeaderValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.heading.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewHeaderValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: NewHeaderValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewHeaderValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: NewHeaderValidationView): TransformInfoInterface {.discardable.} =
        return procCall(TopBarView(this).getTransformInfoInterface())

when declared(newNewHeaderValidationViewHook1):
    newNewHeaderValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TopBarView = newNewHeaderValidationView(transformInfoInterface)

