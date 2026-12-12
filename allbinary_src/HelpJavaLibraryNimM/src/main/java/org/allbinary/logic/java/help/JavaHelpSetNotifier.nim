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
# package org.allbinary.logic.java.help

{.warning[UnusedImport]: off.}
import allbinary_java
import java/net/URL as URLModule
export URLModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    JavaHelpSetNotifier* = ref object of JObject

proc newJavaHelpSetNotifier*(): JavaHelpSetNotifier
proc initJavaHelpSetNotifier*(this: JavaHelpSetNotifier)
proc get*(t: typedesc[JavaHelpSetNotifier]): BasicArrayList {.discardable.}
proc isNotified*(t: typedesc[JavaHelpSetNotifier], helpSet: HelpSet): bool {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var JavaHelpSetNotifier_vectorValue: BasicArrayList
var JavaHelpSetNotifier_vectorSet = false
var JavaHelpSetNotifier_vectorFailed = false
proc vector*(t: typedesc[JavaHelpSetNotifier]): BasicArrayList =
    if not JavaHelpSetNotifier_vectorSet:
        JavaHelpSetNotifier_vectorSet = true
        try:
            JavaHelpSetNotifier_vectorValue = newBasicArrayListD()
        except JException:
            JavaHelpSetNotifier_vectorFailed = true
            raise
    elif JavaHelpSetNotifier_vectorFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JavaHelpSetNotifier")
    JavaHelpSetNotifier_vectorValue
proc `vector=`*(t: typedesc[JavaHelpSetNotifier], value: BasicArrayList) =
    JavaHelpSetNotifier_vectorSet = true
    JavaHelpSetNotifier_vectorValue = value


proc initJavaHelpSetNotifier*(this: JavaHelpSetNotifier) =
        discard
        discard

proc newJavaHelpSetNotifier*(): JavaHelpSetNotifier =
    result = jnewNamed(JavaHelpSetNotifier(), "org.allbinary.logic.java.help.JavaHelpSetNotifier")
    initJavaHelpSetNotifier(result)

proc get*(t: typedesc[JavaHelpSetNotifier]): BasicArrayList {.discardable.} =
        return JavaHelpSetNotifier.vector

proc isNotified*(t: typedesc[JavaHelpSetNotifier], helpSet: HelpSet): bool {.discardable.} =
        var isNotified: bool = false
        var url: URL = helpSet.getHelpSetURL()
        var size: int32 = JavaHelpSetNotifier.vector.size()
        var urlArray: JArray[JObject] = JavaHelpSetNotifier.vector.toArray()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var nextURL: URL = URL(JObject(urlArray[i]))
                if jCompareTo(url.toString(), nextURL.toString()) == 0:
                    isNotified = true
        JavaHelpSetNotifier.vector.add(url)
        return isNotified

when defined(jStaticCheck):
    proc jStaticCheckJavaHelpSetNotifier() {.used.} =
        discard JavaHelpSetNotifier.get()
        discard JavaHelpSetNotifier.isNotified(default(HelpSet))
        discard JavaHelpSetNotifier.vector


when defined(jClinits):
    proc jclinitJavaHelpSetNotifier*() =
        discard JavaHelpSetNotifier.vector


