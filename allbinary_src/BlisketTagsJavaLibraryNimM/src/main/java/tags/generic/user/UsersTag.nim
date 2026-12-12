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
# package tags.generic.user

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    UsersTag* = ref object of StoreValidationTransformTag
        role*: string

proc newUsersTag*(): UsersTag
proc initUsersTag*(this: UsersTag)
method setRole*(this: UsersTag, value: string)
method doStartTag*(this: UsersTag): int32 {.discardable.}

import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


# Java field initializers run after the base initializer
proc initFieldsUsersTag(this: UsersTag) =
    this.role = ""
    discard

proc initUsersTag*(this: UsersTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsUsersTag()
        discard

proc newUsersTag*(): UsersTag =
    result = jnewNamed(UsersTag(), "tags.generic.user.UsersTag")
    initUsersTag(result)

method setRole*(this: UsersTag, value: string) =
        this.role = value

method doStartTag*(this: UsersTag): int32 {.discardable.} =
        try:
            this.setName("Generic Users View")
            this.setObjectFile("views.generic.user.UsersValidationView")
            if (not jIsNil(this.getCommand())):
                this.getPropertiesHashMap().put(UserRoleData.NAME, this.role)
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newUsersTagHook0):
    newUsersTagHook0 = proc (): StoreValidationTransformTag = newUsersTag()

