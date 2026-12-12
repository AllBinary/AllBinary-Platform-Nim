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
# package tags.admin

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    UserNameOrderHistoryTag* = ref object of StoreValidationTransformTag
        status*: string

proc newUserNameOrderHistoryTag*(): UserNameOrderHistoryTag
proc initUserNameOrderHistoryTag*(this: UserNameOrderHistoryTag)
method setStatus*(this: UserNameOrderHistoryTag, value: string)
method doStartTag*(this: UserNameOrderHistoryTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


# Java field initializers run after the base initializer
proc initFieldsUserNameOrderHistoryTag(this: UserNameOrderHistoryTag) =
    this.status = ""
    discard

proc initUserNameOrderHistoryTag*(this: UserNameOrderHistoryTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsUserNameOrderHistoryTag()

proc newUserNameOrderHistoryTag*(): UserNameOrderHistoryTag =
    result = jnewNamed(UserNameOrderHistoryTag(), "tags.admin.UserNameOrderHistoryTag")
    initUserNameOrderHistoryTag(result)

method setStatus*(this: UserNameOrderHistoryTag, value: string) =
        this.status = value

method doStartTag*(this: UserNameOrderHistoryTag): int32 {.discardable.} =
        try:
            this.setName("Range Order History View")
            this.setObjectFile("views.admin.orderhistory.UserNameOrderHistoryView")
            if (not jIsNil(this.getCommand())):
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

when declared(newUserNameOrderHistoryTagHook0):
    newUserNameOrderHistoryTagHook0 = proc (): StoreValidationTransformTag = newUserNameOrderHistoryTag()

