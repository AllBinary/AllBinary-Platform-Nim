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
    UserTag* = ref object of StoreValidationTransformTag
        role*: string

proc newUserTag*(): UserTag
proc initUserTag*(this: UserTag)
method setRole*(this: UserTag, value: string)
method doStartTag*(this: UserTag): int32 {.discardable.}

import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


# Java field initializers run after the base initializer
proc initFieldsUserTag(this: UserTag) =
    this.role = ""
    discard

proc initUserTag*(this: UserTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsUserTag()
        discard

proc newUserTag*(): UserTag =
    result = jnewNamed(UserTag(), "tags.generic.user.UserTag")
    initUserTag(result)

method setRole*(this: UserTag, value: string) =
        this.role = value
        this.getPropertiesHashMap().put(UserRoleData.NAME, this.role)

method doStartTag*(this: UserTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(jstr(GLOBALS2.EDIT) & jstr(GLOBALS2.EDIT)) == 0:
                    this.setName("Edit Session Validation User View - i.e. User Profile Edit")
                    this.setObjectFile("views.generic.user.EditValidationView")
                if this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("New User View")
                    this.setObjectFile("views.generic.user.NewUserView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Add Validation User View")
                    this.setObjectFile("views.generic.user.AddValidationUserView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Validation User View")
                    this.setObjectFile("views.generic.user.ViewValidationUserView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Validation User View")
                    this.setObjectFile("views.generic.user.EditValidationUserView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                    this.setName("Update Validation User View")
                    this.setObjectFile("views.generic.user.UpdateValidationUserView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Delete Validation User View")
                    this.setObjectFile("views.generic.user.DeleteValidationUserView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.BACKUP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(GLOBALS2.RESTORE) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.DROP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.CREATE) == 0:
                    raise newJException("Exception", "View not implemented")
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newUserTagHook0):
    newUserTagHook0 = proc (): StoreValidationTransformTag = newUserTag()

