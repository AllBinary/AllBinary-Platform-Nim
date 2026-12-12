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
    AddValidationView* = ref object of WorkFlowView
        logUtilOfAddValidationView*: LogUtil
        abeClientInformationOfAddValidationView*: AbeClientInformationInterface

converter jAsValidationComponentInterface*(value: AddValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newAddValidationView*(transformInfoInterface: TransformInfoInterface): AddValidationView
proc initAddValidationView*(this: AddValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddValidationView): bool {.base, discardable.}
method validationInfo*(this: AddValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: AddValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: AddValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/control/workflow/NewWorkFlowFactory as NewWorkFlowFactoryModule
export NewWorkFlowFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAddValidationView(this: AddValidationView) =
    this.logUtilOfAddValidationView = LogUtil.getInstance()
    this.abeClientInformationOfAddValidationView = ServiceClientInformationInterfaceFactory.getInstance()
    discard

proc initAddValidationView*(this: AddValidationView, transformInfoInterface: TransformInfoInterface) =
        initWorkFlowView(this, transformInfoInterface)
        this.initFieldsAddValidationView()
        this.workFlowInterface = NewWorkFlowFactory.getInstance().getInstance(this.abeClientInformationOfAddValidationView, this.getPropertiesHashMap(), this.getPageContext())

proc newAddValidationView*(transformInfoInterface: TransformInfoInterface): AddValidationView =
    result = jnewNamed(AddValidationView(), "views.admin.workflow.AddValidationView")
    initAddValidationView(result, transformInfoInterface)

method isValid*(this: AddValidationView): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: AddValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (not jIsNil(WorkFlowEntityFactory.getInstance().create2().get(this.workFlowInterface.getName(), this.getTransformInfoInterface().getStoreName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddValidationView.putF("Workflow already exist", this, "validationInfo()")
                stringBuffer.append("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: AddValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: AddValidationView): TransformInfoInterface {.discardable.} =
        return procCall(WorkFlowView(this).getTransformInfoInterface())

when declared(newAddValidationViewHook1):
    newAddValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): WorkFlowView = newAddValidationView(transformInfoInterface)

