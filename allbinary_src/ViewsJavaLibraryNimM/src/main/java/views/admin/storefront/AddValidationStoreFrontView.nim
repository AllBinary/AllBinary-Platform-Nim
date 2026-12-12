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
# package views.admin.storefront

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
import views/business/context/HttpContextView as HttpContextViewModule
export HttpContextViewModule

type
    AddValidationStoreFrontView* = ref object of HttpContextView
        logUtilOfAddValidationStoreFrontView*: LogUtil
        newStoreFrontInterface*: StoreFrontInterface

converter jAsValidationComponentInterface*(value: AddValidationStoreFrontView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddValidationStoreFrontView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddValidationStoreFrontView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddValidationStoreFrontView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddValidationStoreFrontView): ValidationInterface = cast[ValidationInterface](value)
proc newAddValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): AddValidationStoreFrontView
proc initAddValidationStoreFrontView*(this: AddValidationStoreFrontView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddValidationStoreFrontView): bool {.base, discardable.}
method getStoreViewsPath*(this: AddValidationStoreFrontView): string {.base, discardable.}
method validationInfo*(this: AddValidationStoreFrontView): string {.base, discardable.}
method toValidationInfoDoc*(this: AddValidationStoreFrontView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddValidationStoreFrontView, document: Document): Node {.base, discardable.}
method view*(this: AddValidationStoreFrontView): string {.discardable.}
method getTransformInfoInterface*(this: AddValidationStoreFrontView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/ValidationOnlyTempUtil as ValidationOnlyTempUtilModule
export ValidationOnlyTempUtilModule


# Java field initializers run after the base initializer
proc initFieldsAddValidationStoreFrontView(this: AddValidationStoreFrontView) =
    this.logUtilOfAddValidationStoreFrontView = LogUtil.getInstance()
    
    discard

proc initAddValidationStoreFrontView*(this: AddValidationStoreFrontView, transformInfoInterface: TransformInfoInterface) =
        initHttpContextView(this, transformInfoInterface)
        this.initFieldsAddValidationStoreFrontView()
        this.newStoreFrontInterface = StoreFrontInterface(JObject(newStoreFront(HttpServletRequest(JObject(this.getPageContext().getRequest())))))
        if (jIsNil(this.newStoreFrontInterface.getName())):
            this.newStoreFrontInterface.setName(this.getWeblisketSession().getStoreName())

proc newAddValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): AddValidationStoreFrontView =
    result = jnewNamed(AddValidationStoreFrontView(), "views.admin.storefront.AddValidationStoreFrontView")
    initAddValidationStoreFrontView(result, transformInfoInterface)

method isValid*(this: AddValidationStoreFrontView): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if this.newStoreFrontInterface.isValid() == false:
                valid = false
            if (not jIsNil(StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()))):
                valid = false
            if AbFile.createAbFileFromAbPath(newAbPath(this.getStoreViewsPath(), StringUtil.getInstance().EMPTY_STRING)).isFile():
                valid = false
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationStoreFrontView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method getStoreViewsPath*(this: AddValidationStoreFrontView): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(this.newStoreFrontInterface.getName())
        return stringBuffer.toString()

method validationInfo*(this: AddValidationStoreFrontView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if this.newStoreFrontInterface.isValid() == false:
                stringBuffer.append(this.newStoreFrontInterface.validationInfo())
            if (not jIsNil(StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()))):
                stringBuffer.append("Store name already used<br/>")
            if AbFile.createAbFileFromAbPath(newAbPath(this.getStoreViewsPath(), StringUtil.getInstance().EMPTY_STRING)).isFile():
                stringBuffer.append("Store name clashes with template name<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationStoreFrontView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: AddValidationStoreFrontView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddValidationStoreFrontView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: AddValidationStoreFrontView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: AddValidationStoreFrontView): TransformInfoInterface {.discardable.} =
        return procCall(HttpContextView(this).getTransformInfoInterface())

when declared(newAddValidationStoreFrontViewHook1):
    newAddValidationStoreFrontViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpContextView = newAddValidationStoreFrontView(transformInfoInterface)

