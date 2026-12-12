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
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    CustomItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        className*: string
        packageName*: string
        timeEntered*: string
        lastModified*: string

proc newCustomItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): CustomItemsRequestHelper
proc initCustomItemsRequestHelper*(this: CustomItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: CustomItemsRequestHelper) {.base.}
method getHashMap*(this: CustomItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: CustomItemsRequestHelper): string {.discardable.}
method delete*(this: CustomItemsRequestHelper): string {.discardable.}
method update*(this: CustomItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/custom/CustomItemData as CustomItemDataModule
export CustomItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/customs/CustomItemsEntityFactory as CustomItemsEntityFactoryModule
export CustomItemsEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomItemsRequestHelper(this: CustomItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.className = ""
    this.packageName = ""
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initCustomItemsRequestHelper*(this: CustomItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsCustomItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newCustomItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): CustomItemsRequestHelper =
    result = jnewNamed(CustomItemsRequestHelper(), "admin.taghelpers.CustomItemsRequestHelper")
    initCustomItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: CustomItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.className = this.request.getParameter(DynamicObjectData.NAME)
        this.packageName = this.request.getParameter(CustomItemData.PACKAGE)
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: CustomItemsRequestHelper): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(DynamicObjectData.NAME, this.className)
        values.put(CustomItemData.PACKAGE, this.packageName)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: CustomItemsRequestHelper): string {.discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            values.add(this.className)
            values.add(this.packageName)
            values.add(time)
            values.add(time)
            CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance().insert(values)
            var success: string = jstr(jstr("Successfully inserted ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to insert ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e)
            return error

method delete*(this: CustomItemsRequestHelper): string {.discardable.} =
        try:
            CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance().delete(this.id)
            var success: string = "Successfully deleted"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: CustomItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Pricing Successful"
            var values: HashMap = this.getHashMap()
            CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newCustomItemsRequestHelperHook2):
    newCustomItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newCustomItemsRequestHelper(hashMap, pageContext)

