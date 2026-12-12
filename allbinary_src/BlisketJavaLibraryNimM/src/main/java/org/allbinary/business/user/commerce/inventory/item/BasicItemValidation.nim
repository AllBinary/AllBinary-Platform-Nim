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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/Validation as ValidationModule
export ValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule

type
    BasicItemValidation* = ref object of Validation
        logUtil*: LogUtil
        MAXWEIGHT*: int32
        MAXPRICE*: int32
        itemInterface*: ItemInterface

proc newBasicItemValidation*(itemInterface: ItemInterface): BasicItemValidation
proc initBasicItemValidation*(this: BasicItemValidation, itemInterface: ItemInterface)
method isValid*(this: BasicItemValidation): bool {.discardable.}
method validationInfo*(this: BasicItemValidation): string {.discardable.}
method toValidationInfoDoc*(this: BasicItemValidation): Document {.discardable.}
method toValidationInfoNode*(this: BasicItemValidation, document: Document): Node {.discardable.}

import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicItemValidation(this: BasicItemValidation) =
    this.logUtil = LogUtil.getInstance()
    this.MAXWEIGHT = 14
    this.MAXPRICE = 14
    
    discard

proc initBasicItemValidation*(this: BasicItemValidation, itemInterface: ItemInterface) =
        initValidation(this)
        this.initFieldsBasicItemValidation()
        this.itemInterface = itemInterface

proc newBasicItemValidation*(itemInterface: ItemInterface): BasicItemValidation =
    result = jnewNamed(BasicItemValidation(), "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation")
    initBasicItemValidation(result, itemInterface)

method isValid*(this: BasicItemValidation): bool {.discardable.} =
        try:
            if (jIsNil(this.itemInterface.getId())) or this.itemInterface.getId().length() < 1 or this.itemInterface.getId().length() > AbSqlData.MAXNUM:
                return false
            var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if (not jIsNil(this.itemInterface.getId())) and (not stringValidationUtil.isNumber(this.itemInterface.getId())):
                return false
            if (jIsNil(this.itemInterface.getNumber())) or this.itemInterface.getNumber().length() < 1 or this.itemInterface.getNumber().length() > AbSqlData.MAXNUM:
                return false
            if (not jIsNil(this.itemInterface.getNumber())) and (not stringValidationUtil.isNumber(this.itemInterface.getNumber())):
                return false
            if (jIsNil(this.itemInterface.getInBaskets())) or this.itemInterface.getInBaskets().length() < 1 or this.itemInterface.getInBaskets().length() > AbSqlData.MAXNUM:
                return false
            if (not jIsNil(this.itemInterface.getInBaskets())) and (not stringValidationUtil.isNumber(this.itemInterface.getInBaskets())):
                return false
            if (jIsNil(this.itemInterface.getWeight())) or this.itemInterface.getWeight().length() < 1 or this.itemInterface.getWeight().length() > this.MAXWEIGHT:
                return false
            if (not jIsNil(this.itemInterface.getWeight())) and (not stringValidationUtil.isNumber(this.itemInterface.getWeight())):
                return false
            if (jIsNil(this.itemInterface.getEnabled())) or this.itemInterface.getEnabled().length() < 1 or this.itemInterface.getEnabled().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getNewOrUsed())) or this.itemInterface.getNewOrUsed().length() < 1 or this.itemInterface.getNewOrUsed().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getSummary())) or this.itemInterface.getSummary().length() < 1 or this.itemInterface.getSummary().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getDescription())) or this.itemInterface.getDescription().length() < 1 or this.itemInterface.getDescription().length() > AbSqlData.MAXBLOB:
                return false
            if (jIsNil(this.itemInterface.getKeywords())) or this.itemInterface.getKeywords().length() < 1 or this.itemInterface.getKeywords().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getCategory())) or this.itemInterface.getCategory().length() < 1 or this.itemInterface.getCategory().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getType())) or this.itemInterface.getType().length() < 1 or this.itemInterface.getType().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.itemInterface.getPrice())) or (not this.itemInterface.getPrice().isValid()):
                return false
            if (jIsNil(this.itemInterface.getCustoms())) or this.itemInterface.getCustoms().length() < 1 or this.itemInterface.getCustoms().length() > AbSqlData.MAXNUM:
                return false
            if (jIsNil(this.itemInterface.getDownloads())) or this.itemInterface.getDownloads().length() < 1 or this.itemInterface.getDownloads().length() > AbSqlData.MAXNUM:
                return false
            if (jIsNil(this.itemInterface.getGroups())) or this.itemInterface.getGroups().length() < 1 or this.itemInterface.getGroups().length() > AbSqlData.MAXNUM:
                return false
            if (jIsNil(this.itemInterface.getOptions())) or this.itemInterface.getOptions().length() < 1 or this.itemInterface.getOptions().length() > AbSqlData.MAXNUM:
                return false
            if (jIsNil(this.itemInterface.getPermissions())) or this.itemInterface.getPermissions().length() < 1 or this.itemInterface.getPermissions().length() > AbSqlData.MAXNUM:
                return false
            if (jIsNil(this.itemInterface.getSpecials())) or this.itemInterface.getSpecials().length() < 1 or this.itemInterface.getSpecials().length() > AbSqlData.MAXNUM:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: BasicItemValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.itemInterface.getId())) or this.itemInterface.getId().length() < 1 or this.itemInterface.getId().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Id is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if (not jIsNil(this.itemInterface.getId())) and (not stringValidationUtil.isNumber(this.itemInterface.getId())):
                stringBuffer.append("Id is invalid. Must be > 0.<br />")
            if (jIsNil(this.itemInterface.getNumber())) or this.itemInterface.getNumber().length() < 1 or this.itemInterface.getNumber().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Number of items is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (not jIsNil(this.itemInterface.getNumber())) and (not stringValidationUtil.isNumber(this.itemInterface.getNumber())):
                stringBuffer.append("Number of items value is not a valid number.<br />")
            if (jIsNil(this.itemInterface.getInBaskets())) or this.itemInterface.getInBaskets().length() < 1 or this.itemInterface.getInBaskets().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Number in baskets is invalid. Must be < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (not jIsNil(this.itemInterface.getInBaskets())) and (not stringValidationUtil.isNumber(this.itemInterface.getInBaskets())):
                stringBuffer.append("In Baskets value is not a valid number.<br />")
            if (jIsNil(this.itemInterface.getWeight())) or this.itemInterface.getWeight().length() < 1 or this.itemInterface.getWeight().length() > this.MAXWEIGHT:
                stringBuffer.append(jstr(jstr("Weight value is invalid. Must be < ") & jstr(this.MAXWEIGHT)) & jstr(" and > 0 digits.<br />"))
            if (not jIsNil(this.itemInterface.getWeight())) and (not stringValidationUtil.isNumber(this.itemInterface.getWeight())):
                stringBuffer.append("Weight value is not a valid number.<br />")
            if (jIsNil(this.itemInterface.getEnabled())) or this.itemInterface.getEnabled().length() < 1 or this.itemInterface.getEnabled().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("For Sale value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getNewOrUsed())) or this.itemInterface.getNewOrUsed().length() < 1 or this.itemInterface.getNewOrUsed().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("New Or Used value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getSummary())) or this.itemInterface.getSummary().length() < 1 or this.itemInterface.getSummary().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("Summary value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getDescription())) or this.itemInterface.getDescription().length() < 1 or this.itemInterface.getDescription().length() > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Description value is invalid. Must be < ") & jstr(AbSqlData.MAXBLOB)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getKeywords())) or this.itemInterface.getKeywords().length() < 1 or this.itemInterface.getKeywords().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("Keywords value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getCategory())) or this.itemInterface.getCategory().length() < 1 or this.itemInterface.getCategory().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("Category value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getType())) or this.itemInterface.getType().length() < 1 or this.itemInterface.getType().length() > AbSqlData.MAXSTRING:
                stringBuffer.append(jstr(jstr("Type value is invalid. Must be < ") & jstr(AbSqlData.MAXSTRING)) & jstr(" and > 0 characters long.<br />"))
            if (jIsNil(this.itemInterface.getPrice())) or (not this.itemInterface.getPrice().isValid()):
                stringBuffer.append(jstr(jstr("Price value is invalid. Must be < ") & jstr(this.MAXPRICE)) & jstr(" and > 0 in length.<br />"))
            if (jIsNil(this.itemInterface.getCustoms())) or this.itemInterface.getCustoms().length() < 1 or this.itemInterface.getCustoms().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Custom items value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (jIsNil(this.itemInterface.getDownloads())) or this.itemInterface.getDownloads().length() < 1 or this.itemInterface.getDownloads().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Downloadable item value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (jIsNil(this.itemInterface.getGroups())) or this.itemInterface.getGroups().length() < 1 or this.itemInterface.getGroups().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Group item value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (jIsNil(this.itemInterface.getOptions())) or this.itemInterface.getOptions().length() < 1 or this.itemInterface.getOptions().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Option item value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (jIsNil(this.itemInterface.getPermissions())) or this.itemInterface.getPermissions().length() < 1 or this.itemInterface.getPermissions().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Permission item value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            if (jIsNil(this.itemInterface.getSpecials())) or this.itemInterface.getSpecials().length() < 1 or this.itemInterface.getSpecials().length() > AbSqlData.MAXNUM:
                stringBuffer.append(jstr(jstr("Special item value is invalid. Must be number < ") & jstr(AbSqlData.MAXNUM)) & jstr(" and > 0 digits.<br />"))
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: BasicItemValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: BasicItemValidation, document: Document): Node {.discardable.} =
        return nil

when declared(newBasicItemValidationHook1):
    newBasicItemValidationHook1 = proc (itemInterface: ItemInterface): Validation = newBasicItemValidation(itemInterface)

