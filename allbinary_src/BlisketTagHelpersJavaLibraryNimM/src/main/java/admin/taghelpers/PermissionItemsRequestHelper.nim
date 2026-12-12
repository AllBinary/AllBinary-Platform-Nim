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
    PermissionItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        enabled*: string
        number*: string
        who*: string
        what*: string
        `type`*: string
        remoteAddr*: string
        startTime*: string
        endTime*: string
        price*: string
        timeEntered*: string
        lastModified*: string

proc newPermissionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): PermissionItemsRequestHelper
proc initPermissionItemsRequestHelper*(this: PermissionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: PermissionItemsRequestHelper) {.base.}
method getHashMap*(this: PermissionItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: PermissionItemsRequestHelper): string {.discardable.}
method delete*(this: PermissionItemsRequestHelper): string {.discardable.}
method update*(this: PermissionItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/permission/PermissionItemData as PermissionItemDataModule
export PermissionItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/permissions/PermissionItemsEntityFactory as PermissionItemsEntityFactoryModule
export PermissionItemsEntityFactoryModule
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
proc initFieldsPermissionItemsRequestHelper(this: PermissionItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.enabled = ""
    this.number = ""
    this.who = ""
    this.what = ""
    this.`type` = ""
    this.remoteAddr = ""
    this.startTime = ""
    this.endTime = ""
    this.price = ""
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initPermissionItemsRequestHelper*(this: PermissionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsPermissionItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newPermissionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): PermissionItemsRequestHelper =
    result = jnewNamed(PermissionItemsRequestHelper(), "admin.taghelpers.PermissionItemsRequestHelper")
    initPermissionItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: PermissionItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.number = this.request.getParameter(this.basicItemData.NUMBER)
        this.enabled = this.request.getParameter(EntryData.getInstance().ENABLE)
        this.who = this.request.getParameter(PermissionItemData.WHO)
        this.what = this.request.getParameter(PermissionItemData.WHAT)
        this.`type` = this.request.getParameter(PermissionItemData.TYPE)
        this.remoteAddr = this.request.getParameter(PermissionItemData.REMOTE_ADDR)
        this.startTime = this.request.getParameter(PermissionItemData.START_TIME)
        this.endTime = this.request.getParameter(PermissionItemData.END_TIME)
        this.price = this.request.getParameter(this.basicItemData.PRICE)
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: PermissionItemsRequestHelper): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(this.basicItemData.NUMBER, this.number)
        values.put(EntryData.getInstance().ENABLE, this.enabled)
        values.put(PermissionItemData.WHO, this.who)
        values.put(PermissionItemData.WHAT, this.what)
        values.put(PermissionItemData.TYPE, this.`type`)
        values.put(PermissionItemData.REMOTE_ADDR, this.remoteAddr)
        values.put(PermissionItemData.START_TIME, this.startTime)
        values.put(PermissionItemData.END_TIME, this.endTime)
        values.put(this.basicItemData.PRICE, this.price)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: PermissionItemsRequestHelper): string {.discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            values.add(this.number)
            values.add(this.enabled)
            values.add(this.who)
            values.add(this.what)
            values.add(this.`type`)
            values.add(this.remoteAddr)
            values.add(this.startTime)
            values.add(this.endTime)
            values.add(this.price)
            values.add(time)
            values.add(time)
            PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance().insert(values)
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

method delete*(this: PermissionItemsRequestHelper): string {.discardable.} =
        try:
            PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance().delete(this.id)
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

method update*(this: PermissionItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Pricing Successful"
            var values: HashMap = this.getHashMap()
            PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newPermissionItemsRequestHelperHook2):
    newPermissionItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newPermissionItemsRequestHelper(hashMap, pageContext)

