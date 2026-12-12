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
# package org.allbinary.logic.communication.http.file.upload

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    HttpFilePermissions* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        file*: AbFile
        userRoles*: BasicArrayList

proc newHttpFilePermissions*(fullPath: AbPath): HttpFilePermissions
proc initHttpFilePermissions*(this: HttpFilePermissions, fullPath: AbPath)
method isFile*(this: HttpFilePermissions): bool {.base, discardable.}
method getUserRoles*(this: HttpFilePermissions): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/role/BasicUserRoleFactory as BasicUserRoleFactoryModule
export BasicUserRoleFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/http/file/upload/FileUploadData as FileUploadDataModule
export FileUploadDataModule


# Java field initializers run after the base initializer
proc initFieldsHttpFilePermissions(this: HttpFilePermissions) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.userRoles = newBasicArrayListD()
    discard

proc initHttpFilePermissions*(this: HttpFilePermissions, fullPath: AbPath) =
        this.initFieldsHttpFilePermissions()
        this.file = AbFile.createAbFileFromAbPath(newAbPath(fullPath.toFileSystemString(), FileUploadData.getInstance().FILE))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
            this.logUtil.putF(jstr("Loading Privileges: ") & jstr(fullPath.toFileSystemString()), this, this.commonStrings.CONSTRUCTOR)
        if this.isFile():
            this.userRoles.add(BasicUserRoleFactory.getInstance().ADMINISTRATOR)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
            this.logUtil.putF(jstr("User Roles: ") & jstr(this.userRoles), this, this.commonStrings.CONSTRUCTOR)

proc newHttpFilePermissions*(fullPath: AbPath): HttpFilePermissions =
    result = jnewNamed(HttpFilePermissions(), "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions")
    initHttpFilePermissions(result, fullPath)

method isFile*(this: HttpFilePermissions): bool {.base, discardable.} =
        return this.file.isFile()

method getUserRoles*(this: HttpFilePermissions): BasicArrayList {.base, discardable.} =
        return this.userRoles

