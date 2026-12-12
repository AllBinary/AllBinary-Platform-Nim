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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    UserTag* = ref object of TableTag
        role*: string
        enable*: string

proc newUserTag*(): UserTag
proc initUserTag*(this: UserTag)
method setRole*(this: UserTag, value: string)
method setEnable*(this: UserTag, value: string)
method doStartTag*(this: UserTag): int32 {.discardable.}

import admin/taghelpers/UserHelperFactory as UserHelperFactoryModule
export UserHelperFactoryModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule


# Java field initializers run after the base initializer
proc initFieldsUserTag(this: UserTag) =
    this.role = ""
    this.enable = ""
    discard

proc initUserTag*(this: UserTag) =
        initTableTag(this)
        this.initFieldsUserTag()
        this.setTagHelperFactory(newUserHelperFactory())
        this.setTagRequestHelperFactory(newUserHelperFactory())

proc newUserTag*(): UserTag =
    result = jnewNamed(UserTag(), "admin.tags.UserTag")
    initUserTag(result)

method setRole*(this: UserTag, value: string) =
        this.role = value
        this.getPropertiesHashMap().put(UserRoleData.NAME, this.role)

method setEnable*(this: UserTag, value: string) =
        this.enable = value
        this.getPropertiesHashMap().put(EntryData.getInstance().ENABLE, this.enable)

method doStartTag*(this: UserTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return TableTag.SKIP_BODY

when declared(newUserTagHook0):
    newUserTagHook0 = proc (): TableTag = newUserTag()

