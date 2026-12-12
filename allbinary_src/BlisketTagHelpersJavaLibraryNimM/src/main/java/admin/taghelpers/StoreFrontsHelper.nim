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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    StoreFrontsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion
        commonPhoneStrings*: CommonPhoneStrings

proc newStoreFrontsHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontsHelper
proc initStoreFrontsHelper*(this: StoreFrontsHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: StoreFrontsHelper): string {.discardable.}
method create*(this: StoreFrontsHelper): string {.discardable.}
method restore*(this: StoreFrontsHelper): string {.discardable.}
method backup*(this: StoreFrontsHelper): string {.discardable.}
method generateSelect*(this: StoreFrontsHelper): string {.base, discardable.}

var StoreFrontsHelper_CLASSValue: string
var StoreFrontsHelper_CLASSSet = false
var StoreFrontsHelper_CLASSFailed = false
proc CLASS*(t: typedesc[StoreFrontsHelper]): string =
    if not StoreFrontsHelper_CLASSSet:
        StoreFrontsHelper_CLASSSet = true
        try:
            StoreFrontsHelper_CLASSValue = "class"
        except JException:
            StoreFrontsHelper_CLASSFailed = true
            raise
    elif StoreFrontsHelper_CLASSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsHelper")
    StoreFrontsHelper_CLASSValue

var StoreFrontsHelper_TEXTValue: string
var StoreFrontsHelper_TEXTSet = false
var StoreFrontsHelper_TEXTFailed = false
proc TEXT*(t: typedesc[StoreFrontsHelper]): string =
    if not StoreFrontsHelper_TEXTSet:
        StoreFrontsHelper_TEXTSet = true
        try:
            StoreFrontsHelper_TEXTValue = "text"
        except JException:
            StoreFrontsHelper_TEXTFailed = true
            raise
    elif StoreFrontsHelper_TEXTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsHelper")
    StoreFrontsHelper_TEXTValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/dhtml/html/select/HtmlSelect as HtmlSelectModule
export HtmlSelectModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontsHelper(this: StoreFrontsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    this.commonPhoneStrings = CommonPhoneStrings.getInstance()
    discard

proc initStoreFrontsHelper*(this: StoreFrontsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsStoreFrontsHelper()
        this.portion = newPortion(hashMap)

proc newStoreFrontsHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontsHelper =
    result = jnewNamed(StoreFrontsHelper(), "admin.taghelpers.StoreFrontsHelper")
    initStoreFrontsHelper(result, hashMap, pageContext)

method drop*(this: StoreFrontsHelper): string {.discardable.} =
        try:
            var success: string = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: StoreFrontsHelper): string {.discardable.} =
        try:
            var success: string = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create new storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: StoreFrontsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: StoreFrontsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

method generateSelect*(this: StoreFrontsHelper): string {.base, discardable.} =
        try:
            var success: string = CommonSeps.getInstance().SPACE
            var storeNamesVector: BasicArrayList = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().getStoreFrontNames()
            var storeSelect: HtmlSelect = newHtmlSelect(StringUtil.getInstance().EMPTY_STRING, this.commonPhoneStrings.ONE, StoreFrontData.getInstance().SELECTSTORENAME, StringUtil.getInstance().EMPTY_STRING)
            storeSelect.addAttribute(StoreFrontsHelper.CLASS, StoreFrontsHelper.TEXT)
            let size: int32 = storeNamesVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var storeName: string = jCastString(storeNamesVector.get(index))
                    storeSelect.addOption(storeName)
            success = success & jstr(storeSelect)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "generateSelect()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to generate storefronts select"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e)
            return error

when declared(newStoreFrontsHelperHook2):
    newStoreFrontsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newStoreFrontsHelper(hashMap, pageContext)

