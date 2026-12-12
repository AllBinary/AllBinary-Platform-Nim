#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/io/File as FileModule
export FileModule
import java/io/FileFilter as FileFilterModule
export FileFilterModule
import org/allbinary/logic/util/visitor/VisitorInterface as VisitorInterfaceModule
export VisitorInterfaceModule

type
    DirectoryFileVisitor* = ref object of VisitorInterface

converter jAsFileFilter*(value: DirectoryFileVisitor): FileFilter = cast[FileFilter](value)
proc newDirectoryFileVisitor*(): DirectoryFileVisitor
proc initDirectoryFileVisitor*(this: DirectoryFileVisitor)
method accept*(this: DirectoryFileVisitor, arg0: JFile): bool {.base, discardable.}
method visit*(this: DirectoryFileVisitor, anyType: JObject): JObject {.discardable.}



proc initDirectoryFileVisitor*(this: DirectoryFileVisitor) =
        discard
        discard

proc newDirectoryFileVisitor*(): DirectoryFileVisitor =
    result = jnewNamed(DirectoryFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryFileVisitor")
    initDirectoryFileVisitor(result)

method accept*(this: DirectoryFileVisitor, arg0: JFile): bool {.base, discardable.} =
        return (jUnboxBoolean(this.visit(JObject(JObject(arg0))))).booleanValue()

method visit*(this: DirectoryFileVisitor, anyType: JObject): JObject {.discardable.} =
        var file: JFile = JFile(JObject(anyType))
        var index: int32 = 1
        var aFile: JFile = file.getParentFile()
        while (not jIsNil((jAssign(aFile, aFile.getParentFile())))):
            index = index +% 1
        if file.isDirectory() and index < 5:
            return true
        return false

