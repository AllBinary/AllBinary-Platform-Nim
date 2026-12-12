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
# package org.allbinary.business.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    NewUserFactory* = ref object of JObject

proc newNewUserFactory*(): NewUserFactory
proc initNewUserFactory*(this: NewUserFactory)
proc getInstance*(t: typedesc[NewUserFactory]): UserInterface {.discardable.}
proc getInstance*(t: typedesc[NewUserFactory], transformInfoInterface: TransformInfoInterface): UserInterface {.discardable.}
proc getInstance*(t: typedesc[NewUserFactory], httpServletRequest: HttpServletRequest, propertiesHashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/business/user/CreateUserFactory as CreateUserFactoryModule
export CreateUserFactoryModule


proc initNewUserFactory*(this: NewUserFactory) =
        discard
        discard

proc newNewUserFactory*(): NewUserFactory =
    result = jnewNamed(NewUserFactory(), "org.allbinary.business.user.NewUserFactory")
    initNewUserFactory(result)

proc getInstance*(t: typedesc[NewUserFactory]): UserInterface {.discardable.} =
        return newUser()

proc getInstance*(t: typedesc[NewUserFactory], transformInfoInterface: TransformInfoInterface): UserInterface {.discardable.} =
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
        var httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(httpTransformInfoInterface.getPageContext().getRequest()))
        var hashMap: HashMap = newRequestParams(httpServletRequest).toHashMap()
        var role: string = jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(UserRoleData.NAME.toString()))
        hashMap.put(UserRoleData.NAME.toString(), role)
        return CreateUserFactory.getInstance(hashMap)

proc getInstance*(t: typedesc[NewUserFactory], httpServletRequest: HttpServletRequest, propertiesHashMap: HashMap): UserInterface {.discardable.} =
        if (not jIsNil(propertiesHashMap)):
            var requestHashMap: HashMap = newRequestParams(httpServletRequest).toHashMap()
            var roleString: string = jCastString(propertiesHashMap.get(UserRoleData.NAME.toString()))
            requestHashMap.put(UserRoleData.NAME.toString(), roleString)
            return CreateUserFactory.getInstance(requestHashMap)
        else:
            raise newJException("Exception", "Null HashMap")

when defined(jStaticCheck):
    proc jStaticCheckNewUserFactory() {.used.} =
        discard NewUserFactory.getInstance()
        discard NewUserFactory.getInstance(default(TransformInfoInterface))
        discard NewUserFactory.getInstance(default(HttpServletRequest), default(HashMap))


