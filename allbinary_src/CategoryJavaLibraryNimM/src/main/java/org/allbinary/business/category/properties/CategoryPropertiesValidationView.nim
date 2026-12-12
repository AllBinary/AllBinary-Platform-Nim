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
# package org.allbinary.business.category.properties

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/properties/CategoryPropertiesView as CategoryPropertiesViewModule
export CategoryPropertiesViewModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule

type
    CategoryPropertiesValidationView* = ref object of CategoryPropertiesView
        logUtil*: LogUtil

converter jAsValidationInterface*(value: CategoryPropertiesValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newCategoryPropertiesValidationView*(categoryPropertiesInterface: CategoryPropertiesInterface): CategoryPropertiesValidationView
proc initCategoryPropertiesValidationView*(this: CategoryPropertiesValidationView, categoryPropertiesInterface: CategoryPropertiesInterface)
method isValid*(this: CategoryPropertiesValidationView): bool {.base, discardable.}
method validationInfo*(this: CategoryPropertiesValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: CategoryPropertiesValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: CategoryPropertiesValidationView, document: Document): Node {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryPropertiesValidationView(this: CategoryPropertiesValidationView) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initCategoryPropertiesValidationView*(this: CategoryPropertiesValidationView, categoryPropertiesInterface: CategoryPropertiesInterface) =
        initCategoryPropertiesView(this, categoryPropertiesInterface)
        this.initFieldsCategoryPropertiesValidationView()

proc newCategoryPropertiesValidationView*(categoryPropertiesInterface: CategoryPropertiesInterface): CategoryPropertiesValidationView =
    result = jnewNamed(CategoryPropertiesValidationView(), "org.allbinary.business.category.properties.CategoryPropertiesValidationView")
    initCategoryPropertiesValidationView(result, categoryPropertiesInterface)

method isValid*(this: CategoryPropertiesValidationView): bool {.base, discardable.} =
        return this.categoryPropertiesInterface.isValid()

method validationInfo*(this: CategoryPropertiesValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.categoryPropertiesInterface.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation info error", this, "validationInfo()", e)
            return "Error Validating Data"

method toValidationInfoDoc*(this: CategoryPropertiesValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: CategoryPropertiesValidationView, document: Document): Node {.base, discardable.} =
        return nil

when declared(newCategoryPropertiesValidationViewHook1):
    newCategoryPropertiesValidationViewHook1 = proc (categoryPropertiesInterface: CategoryPropertiesInterface): CategoryPropertiesView = newCategoryPropertiesValidationView(categoryPropertiesInterface)

