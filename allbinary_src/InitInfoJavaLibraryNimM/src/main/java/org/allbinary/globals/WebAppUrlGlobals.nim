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
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/globals/UrlGlobalsInterface as UrlGlobalsInterfaceModule
export UrlGlobalsInterfaceModule

type
    WebAppUrlGlobals* = ref object of UrlGlobalsInterface
        path*: string
        isWebappPathSet*: bool

proc newWebAppUrlGlobals*(): WebAppUrlGlobals
method isTestingMode*(this: WebAppUrlGlobals): bool {.discardable.}
method getWebappPath*(this: WebAppUrlGlobals): string {.discardable.}
method setWebappPath*(this: WebAppUrlGlobals, path: string) {.base.}
method getTestHtmlPath*(this: WebAppUrlGlobals): string {.discardable.}
method getMainPath*(this: WebAppUrlGlobals): string {.discardable.}

import org/allbinary/business/init/InitInfo as InitInfoModule
export InitInfoModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule


# Java field initializers run after the base initializer
proc initFieldsWebAppUrlGlobals(this: WebAppUrlGlobals) =
    this.path = ""
    this.isWebappPathSet = false
    discard

proc initWebAppUrlGlobals*(this: WebAppUrlGlobals) =
    initUrlGlobalsInterface(this)
    this.initFieldsWebAppUrlGlobals()

proc newWebAppUrlGlobals*(): WebAppUrlGlobals =
    result = jnewNamed(WebAppUrlGlobals(), "org.allbinary.globals.WebAppUrlGlobals")
    initWebAppUrlGlobals(result)

method isTestingMode*(this: WebAppUrlGlobals): bool {.discardable.} =
        return InitInfo.getInstance().isTesting()

method getWebappPath*(this: WebAppUrlGlobals): string {.discardable.} =
        return this.path

method setWebappPath*(this: WebAppUrlGlobals, path: string) {.base.} =
        var path = path
        path = path
        this.isWebappPathSet = true

method getTestHtmlPath*(this: WebAppUrlGlobals): string {.discardable.} =
        return InitInfo.getInstance().getTestHtmlPath()

method getMainPath*(this: WebAppUrlGlobals): string {.discardable.} =
        var mainPath: string = InitInfo.getInstance().getMainPath()
        if (not StringValidationUtil.getInstance().isEmpty(mainPath)):
            return mainPath
        elif this.isWebappPathSet:
            return this.getWebappPath()
        else:
            raise newJException("Exception", "Webapp Path is not set")

when declared(newWebAppUrlGlobalsHook0):
    newWebAppUrlGlobalsHook0 = proc (): UrlGlobalsInterface = newWebAppUrlGlobals()

