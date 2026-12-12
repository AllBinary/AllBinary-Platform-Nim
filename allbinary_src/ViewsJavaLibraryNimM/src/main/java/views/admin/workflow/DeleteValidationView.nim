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
import views/admin/workflow/WorkFlowView as WorkFlowViewModule
export WorkFlowViewModule

type
    DeleteValidationView* = ref object of WorkFlowView
        logUtilOfDeleteValidationView*: LogUtil
        workFlowName*: string

converter jAsValidationComponentInterface*(value: DeleteValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DeleteValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DeleteValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DeleteValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DeleteValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newDeleteValidationView*(transformInfoInterface: TransformInfoInterface): DeleteValidationView
proc initDeleteValidationView*(this: DeleteValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: DeleteValidationView): bool {.base, discardable.}
method validationInfo*(this: DeleteValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: DeleteValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: DeleteValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: DeleteValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDeleteValidationView(this: DeleteValidationView) =
    this.logUtilOfDeleteValidationView = LogUtil.getInstance()
    
    discard

proc initDeleteValidationView*(this: DeleteValidationView, transformInfoInterface: TransformInfoInterface) =
        initWorkFlowView(this, transformInfoInterface)
        this.initFieldsDeleteValidationView()
        this.workFlowName = this.getPageContext().getRequest().getParameter(WorkFlowData.getInstance().NAME)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfDeleteValidationView.putF(jstr("Name: ") & jstr(this.workFlowName), this, this.commonStrings.CONSTRUCTOR)

proc newDeleteValidationView*(transformInfoInterface: TransformInfoInterface): DeleteValidationView =
    result = jnewNamed(DeleteValidationView(), "views.admin.workflow.DeleteValidationView")
    initDeleteValidationView(result, transformInfoInterface)

method isValid*(this: DeleteValidationView): bool {.base, discardable.} =
        try:
            if (jIsNil(this.workFlowName)):
                return false
            if (jIsNil(WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getWeblisketSession().getStoreName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDeleteValidationView.putF("WorkFlow does not exist.", this, this.commonStrings.IS_VALID)
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDeleteValidationView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: DeleteValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.workFlowName)):
                stringBuffer.append("WorkFlow name is invalid<br />")
            if (jIsNil(WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getWeblisketSession().getStoreName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDeleteValidationView.putF("WorkFlow does not exist.", this, "validationInfo()")
                stringBuffer.append("WorkFlow does not exist<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDeleteValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: DeleteValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DeleteValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: DeleteValidationView): TransformInfoInterface {.discardable.} =
        return procCall(WorkFlowView(this).getTransformInfoInterface())

when declared(newDeleteValidationViewHook1):
    newDeleteValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): WorkFlowView = newDeleteValidationView(transformInfoInterface)

