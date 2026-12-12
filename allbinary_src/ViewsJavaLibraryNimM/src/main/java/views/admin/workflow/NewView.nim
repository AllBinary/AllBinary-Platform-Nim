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
# package views.admin.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/admin/workflow/WorkFlowView as WorkFlowViewModule
export WorkFlowViewModule

type
    NewView* = ref object of WorkFlowView
        logUtilOfNewView*: LogUtil
        abeClientInformationOfNewView*: AbeClientInformationInterface

converter jAsValidationComponentInterface*(value: NewView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewView): ValidationInterface = cast[ValidationInterface](value)
proc newNewView*(transformInfoInterface: TransformInfoInterface): NewView
proc initNewView*(this: NewView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: NewView): bool {.base, discardable.}
method validationInfo*(this: NewView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: NewView): TransformInfoInterface {.discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/logic/control/workflow/NewWorkFlowFactory as NewWorkFlowFactoryModule
export NewWorkFlowFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsNewView(this: NewView) =
    this.logUtilOfNewView = LogUtil.getInstance()
    this.abeClientInformationOfNewView = ServiceClientInformationInterfaceFactory.getInstance()
    discard

proc initNewView*(this: NewView, transformInfoInterface: TransformInfoInterface) =
        initWorkFlowView(this, transformInfoInterface)
        this.initFieldsNewView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        this.workFlowInterface = NewWorkFlowFactory.getInstance().getInstance(this.abeClientInformationOfNewView, jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(DynamicObjectData.NAME)))

proc newNewView*(transformInfoInterface: TransformInfoInterface): NewView =
    result = jnewNamed(NewView(), "views.admin.workflow.NewView")
    initNewView(result, transformInfoInterface)

method isValid*(this: NewView): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: NewView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Please Contact Administrator")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: NewView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: NewView): TransformInfoInterface {.discardable.} =
        return procCall(WorkFlowView(this).getTransformInfoInterface())

when declared(newNewViewHook1):
    newNewViewHook1 = proc (transformInfoInterface: TransformInfoInterface): WorkFlowView = newNewView(transformInfoInterface)

