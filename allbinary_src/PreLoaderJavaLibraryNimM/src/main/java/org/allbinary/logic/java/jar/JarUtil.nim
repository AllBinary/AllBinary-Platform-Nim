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
# package org.allbinary.logic.java.jar

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/net/URL as URLModule
export URLModule
import java/net/URLConnection as URLConnectionModule
export URLConnectionModule
import java/util/jar/JarEntry as JarEntryModule
export JarEntryModule
import java/util/jar/JarInputStream as JarInputStreamModule
export JarInputStreamModule

type
    JarUtil* = ref object of JObject
        jarURL*: URL

proc newJarUtil*(jarURL: URL): JarUtil
proc initJarUtil*(this: JarUtil, jarURL: URL)
method show*(this: JarUtil) {.base.}
proc main*(t: typedesc[JarUtil], args: JArray[string])



# Java field initializers run after the base initializer
proc initFieldsJarUtil(this: JarUtil) =
    
    discard

proc initJarUtil*(this: JarUtil, jarURL: URL) =
        this.initFieldsJarUtil()
        this.jarURL = jarURL

proc newJarUtil*(jarURL: URL): JarUtil =
    result = jnewNamed(JarUtil(), "org.allbinary.logic.java.jar.JarUtil")
    initJarUtil(result, jarURL)

method show*(this: JarUtil) {.base.} =
        var cache: JArray[int8] = newJArray[int8](1024, default(int8))
        try:
            var conn: URLConnection = this.jarURL.openConnection()
            var jis: JarInputStream = newJarInputStream(conn.getInputStream())
            while true:
                var entry: JarEntry = jis.getNextJarEntry()
                if (not jIsNil(entry)):
                    if (not entry.isDirectory()):
                        var offset: int32 = 0
                        var i: int32 = 0
                        while (jAssign(i, jis.read(cache, offset, cache.length -% offset))) != -1:
                            offset = offset +% i
                            if offset >= cache.length:
                                var newcache: JArray[int8] = newJArray[int8](cache.length +% 1024, default(int8))
                                jArraycopy(cache, 0, newcache, 0, cache.length)
                                cache = newcache
                        var tmp: JArray[int8] = newJArray[int8](offset, default(int8))
                        jArraycopy(cache, 0, tmp, 0, offset)
                        echo jstr(entry.getName())
                else:
                    break
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IOException"):
                let ex = jexception
                echo jstr(ex)
                ex.printStackTrace()
            else:
                raise jcaught

proc main*(t: typedesc[JarUtil], args: JArray[string]) =
        newJarUtil(newURL("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show()

when defined(jStaticCheck):
    proc jStaticCheckJarUtil() {.used.} =
        JarUtil.main(default(JArray[string]))


