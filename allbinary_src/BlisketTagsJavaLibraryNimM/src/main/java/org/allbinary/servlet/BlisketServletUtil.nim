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
# package org.allbinary.servlet

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule

type
    BlisketServletUtil* = ref object of JObject

proc newBlisketServletUtil*(): BlisketServletUtil
proc getInstance*(t: typedesc[BlisketServletUtil]): BlisketServletUtil {.discardable.}
method init*(this: BlisketServletUtil, request: HttpServletRequest) {.base.}

import org/allbinary/globals/AppUrlGlobals as AppUrlGlobalsModule
export AppUrlGlobalsModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/system/loader/WebappClassLoaderInfo as WebappClassLoaderInfoModule
export WebappClassLoaderInfoModule

var BlisketServletUtil_instanceValue: BlisketServletUtil
var BlisketServletUtil_instanceSet = false
var BlisketServletUtil_instanceFailed = false
proc instance*(t: typedesc[BlisketServletUtil]): BlisketServletUtil =
    if not BlisketServletUtil_instanceSet:
        BlisketServletUtil_instanceSet = true
        try:
            BlisketServletUtil_instanceValue = newBlisketServletUtil()
        except JException:
            BlisketServletUtil_instanceFailed = true
            raise
    elif BlisketServletUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BlisketServletUtil")
    BlisketServletUtil_instanceValue


proc initBlisketServletUtil*(this: BlisketServletUtil) =
    discard

proc newBlisketServletUtil*(): BlisketServletUtil =
    result = jnewNamed(BlisketServletUtil(), "org.allbinary.servlet.BlisketServletUtil")
    initBlisketServletUtil(result)

proc getInstance*(t: typedesc[BlisketServletUtil]): BlisketServletUtil {.discardable.} =
        return BlisketServletUtil.instance

method init*(this: BlisketServletUtil, request: HttpServletRequest) {.base.} =
        var urlGlobals: AppUrlGlobals = newAppUrlGlobals()
        urlGlobals.setWebappPath(request.getServletContext().getRealPath(AbPathData.getInstance().SEPARATOR))
        URLGLOBALS.init(urlGlobals)
        WebappClassLoaderInfo.setLoader(jClassName(this).getClassLoader())

when defined(jStaticCheck):
    proc jStaticCheckBlisketServletUtil() {.used.} =
        discard BlisketServletUtil.getInstance()
        discard BlisketServletUtil.instance


when defined(jClinits):
    proc jclinitBlisketServletUtil*() =
        discard BlisketServletUtil.instance


