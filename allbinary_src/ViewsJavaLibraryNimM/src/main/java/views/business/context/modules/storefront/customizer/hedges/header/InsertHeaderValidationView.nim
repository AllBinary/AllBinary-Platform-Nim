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
import java/util/HashMap as HashMapModule
export HashMapModule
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
    InsertHeaderValidationView* = ref object of TopBarView
        logUtilOfInsertHeaderValidationView*: LogUtil
        LOGOPATH*: string

converter jAsValidationComponentInterface*(value: InsertHeaderValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertHeaderValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertHeaderValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertHeaderValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertHeaderValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertHeaderValidationView*(transformInfoInterface: TransformInfoInterface): InsertHeaderValidationView
proc initInsertHeaderValidationView*(this: InsertHeaderValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertHeaderValidationView): Document {.discardable.}
method isValid*(this: InsertHeaderValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertHeaderValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertHeaderValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertHeaderValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: InsertHeaderValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/request/MultipartRequestParams as MultipartRequestParamsModule
export MultipartRequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/hedges/heading/HeadingValidation as HeadingValidationModule
export HeadingValidationModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoData as LogoDataModule
export LogoDataModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertHeaderValidationView(this: InsertHeaderValidationView) =
    this.logUtilOfInsertHeaderValidationView = LogUtil.getInstance()
    this.LOGOPATH = "logo/"
    discard

proc initInsertHeaderValidationView*(this: InsertHeaderValidationView, transformInfoInterface: TransformInfoInterface) =
        initTopBarView(this, transformInfoInterface)
        this.initFieldsInsertHeaderValidationView()
        var multipartRequestHashMap: HashMap = newMultipartRequestParams(this.getPageContext()).toHashMap()
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
        var fullPath: string = jstr(jstr(URLGLOBALS.getWebappPath()) & jstr(storeFrontInterface.getCurrentHostNamePath())) & jstr(this.LOGOPATH)
        multipartRequestHashMap.put(LogoData.getInstance().IMAGEPATH, fullPath)
        this.heading = newHeadingValidation(multipartRequestHashMap)

proc newInsertHeaderValidationView*(transformInfoInterface: TransformInfoInterface): InsertHeaderValidationView =
    result = jnewNamed(InsertHeaderValidationView(), "views.business.context.modules.storefront.customizer.hedges.header.InsertHeaderValidationView")
    initInsertHeaderValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertHeaderValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertHeaderValidationView): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertHeaderValidationView.putF("topbarValidation", this, this.commonStrings.IS_VALID)
            var isValid: bool = jUnboxBoolean(this.heading.isValid())
            if isValid == true:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertHeaderValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertHeaderValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.heading.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertHeaderValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertHeaderValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertHeaderValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: InsertHeaderValidationView): TransformInfoInterface {.discardable.} =
        return procCall(TopBarView(this).getTransformInfoInterface())

when declared(newInsertHeaderValidationViewHook1):
    newInsertHeaderValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TopBarView = newInsertHeaderValidationView(transformInfoInterface)

