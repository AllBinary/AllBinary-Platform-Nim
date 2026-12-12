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
# package org.allbinary.business.user.modules.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule

type
    UserConfigurationInterfaceFactory* = ref object of JObject

proc newUserConfigurationInterfaceFactory*(): UserConfigurationInterfaceFactory
proc initUserConfigurationInterfaceFactory*(this: UserConfigurationInterfaceFactory)
proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory], document: Document): UserConfigurationInterface {.discardable.}
proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory], userRole: UserRole): UserConfigurationInterface {.discardable.}
proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory]): UserConfigurationInterface {.discardable.}

var UserConfigurationInterfaceFactory_configurationNameValue: string
var UserConfigurationInterfaceFactory_configurationNameSet = false
var UserConfigurationInterfaceFactory_configurationNameFailed = false
proc configurationName*(t: typedesc[UserConfigurationInterfaceFactory]): string =
    if not UserConfigurationInterfaceFactory_configurationNameSet:
        UserConfigurationInterfaceFactory_configurationNameSet = true
        try:
            UserConfigurationInterfaceFactory_configurationNameValue = "DefaultUserConfiguration"
        except JException:
            UserConfigurationInterfaceFactory_configurationNameFailed = true
            raise
    elif UserConfigurationInterfaceFactory_configurationNameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserConfigurationInterfaceFactory")
    UserConfigurationInterfaceFactory_configurationNameValue

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/modules/configuration/UserConfigurationData as UserConfigurationDataModule
export UserConfigurationDataModule
import org/allbinary/business/user/modules/configuration/UserConfigurationView as UserConfigurationViewModule
export UserConfigurationViewModule
import org/allbinary/business/user/modules/configuration/UserConfiguration as UserConfigurationModule
export UserConfigurationModule


proc initUserConfigurationInterfaceFactory*(this: UserConfigurationInterfaceFactory) =
        discard
        discard

proc newUserConfigurationInterfaceFactory*(): UserConfigurationInterfaceFactory =
    result = jnewNamed(UserConfigurationInterfaceFactory(), "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory")
    initUserConfigurationInterfaceFactory(result)

proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory], document: Document): UserConfigurationInterface {.discardable.} =
        var configurationNode: Node = DomSearchHelper.getNode(UserConfigurationData.NAME, document.getChildNodes())
        return UserConfigurationInterface(JObject(newUserConfigurationView(configurationNode).getUserConfigurationInterface()))

proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory], userRole: UserRole): UserConfigurationInterface {.discardable.} =
        var abPath: AbPath = newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().USERCONFIGURATIONPATH), jstr(jstr(jstr(UserConfigurationInterfaceFactory.configurationName) & jstr(userRole.toString())) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr(UserConfigurationData.UNCRYPTED_EXTENSION))
        var documentString: string = newCryptFileReader(UserConfigurationData.UNCRYPTED_EXTENSION, UserConfigurationData.ENCRYPTED_EXTENSION).get(abPath)
        var document: Document = DomDocumentHelper.create(documentString)
        return UserConfigurationInterfaceFactory.getInstance(document)

proc getInstance*(t: typedesc[UserConfigurationInterfaceFactory]): UserConfigurationInterface {.discardable.} =
        return newUserConfiguration()

when defined(jStaticCheck):
    proc jStaticCheckUserConfigurationInterfaceFactory() {.used.} =
        discard UserConfigurationInterfaceFactory.getInstance(default(Document))
        discard UserConfigurationInterfaceFactory.getInstance(default(UserRole))
        discard UserConfigurationInterfaceFactory.getInstance()


