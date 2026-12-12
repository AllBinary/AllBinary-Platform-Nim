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
# package taghelpers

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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import taghelpers/ViewHelper as ViewHelperModule
export ViewHelperModule

type
    ValidationViewHelper* = ref object of ViewHelper
        logUtilOfValidationViewHelper*: LogUtil
        viewInterface*: ValidationComponentInterface

converter jAsValidationComponentInterface*(value: ValidationViewHelper): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: ValidationViewHelper): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: ValidationViewHelper): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: ValidationViewHelper): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: ValidationViewHelper): ValidationInterface = cast[ValidationInterface](value)
proc newValidationViewHelper*(hashMap: HashMap, pageContext: PageContext): ValidationViewHelper
proc initValidationViewHelper*(this: ValidationViewHelper, hashMap: HashMap, pageContext: PageContext)
method isValid*(this: ValidationViewHelper): bool {.base, discardable.}
method validationInfo*(this: ValidationViewHelper): string {.base, discardable.}
method toValidationInfoDoc*(this: ValidationViewHelper): Document {.base, discardable.}
method toValidationInfoNode*(this: ValidationViewHelper, document: Document): Node {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsValidationViewHelper(this: ValidationViewHelper) =
    this.logUtilOfValidationViewHelper = LogUtil.getInstance()
    
    discard

proc initValidationViewHelper*(this: ValidationViewHelper, hashMap: HashMap, pageContext: PageContext) =
        initViewHelper(this, hashMap, pageContext)
        this.initFieldsValidationViewHelper()
        this.viewInterface = ValidationComponentInterface(JObject(this.getViewObject()))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
            this.logUtilOfValidationViewHelper.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newValidationViewHelper*(hashMap: HashMap, pageContext: PageContext): ValidationViewHelper =
    result = jnewNamed(ValidationViewHelper(), "taghelpers.ValidationViewHelper")
    initValidationViewHelper(result, hashMap, pageContext)

method isValid*(this: ValidationViewHelper): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtilOfValidationViewHelper.putF("Started", this, this.commonStrings.IS_VALID)
            return this.viewInterface.isValid()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationViewHelper.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: ValidationViewHelper): string {.base, discardable.} =
        try:
            return this.viewInterface.validationInfo()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationViewHelper.put(this.commonStrings.EXCEPTION, this, "validationInfo()", e)
            return "Unknown Validation Error"

method toValidationInfoDoc*(this: ValidationViewHelper): Document {.base, discardable.} =
        try:
            return this.viewInterface.toValidationInfoDoc()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationViewHelper.put(this.commonStrings.EXCEPTION, this, "toValidationInfoDoc()", e)
            return nil

method toValidationInfoNode*(this: ValidationViewHelper, document: Document): Node {.base, discardable.} =
        try:
            return this.viewInterface.toValidationInfoNode(document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationViewHelper.put(this.commonStrings.EXCEPTION, this, "toValidationInfoNode()", e)
            return nil

when declared(newValidationViewHelperHook2):
    newValidationViewHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ViewHelper = newValidationViewHelper(hashMap, pageContext)

