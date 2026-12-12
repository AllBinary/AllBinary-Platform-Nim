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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/admin/workflow/WorkFlowsView as WorkFlowsViewModule
export WorkFlowsViewModule

type
    WorkflowsValidationView* = ref object of WorkFlowsView
        logUtilOfWorkflowsValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: WorkflowsValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: WorkflowsValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: WorkflowsValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: WorkflowsValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: WorkflowsValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newWorkflowsValidationView*(transformInfoInterface: TransformInfoInterface): WorkflowsValidationView
proc initWorkflowsValidationView*(this: WorkflowsValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: WorkflowsValidationView): bool {.base, discardable.}
method validationInfo*(this: WorkflowsValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: WorkflowsValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: WorkflowsValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: WorkflowsValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkflowsValidationView(this: WorkflowsValidationView) =
    this.logUtilOfWorkflowsValidationView = LogUtil.getInstance()
    discard

proc initWorkflowsValidationView*(this: WorkflowsValidationView, transformInfoInterface: TransformInfoInterface) =
        initWorkFlowsView(this, transformInfoInterface)
        this.initFieldsWorkflowsValidationView()

proc newWorkflowsValidationView*(transformInfoInterface: TransformInfoInterface): WorkflowsValidationView =
    result = jnewNamed(WorkflowsValidationView(), "views.admin.workflow.WorkflowsValidationView")
    initWorkflowsValidationView(result, transformInfoInterface)

method isValid*(this: WorkflowsValidationView): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfWorkflowsValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: WorkflowsValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Please Contact Administrator")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfWorkflowsValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: WorkflowsValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: WorkflowsValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: WorkflowsValidationView): TransformInfoInterface {.discardable.} =
        return procCall(WorkFlowsView(this).getTransformInfoInterface())

when declared(newWorkflowsValidationViewHook1):
    newWorkflowsValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): WorkFlowsView = newWorkflowsValidationView(transformInfoInterface)

