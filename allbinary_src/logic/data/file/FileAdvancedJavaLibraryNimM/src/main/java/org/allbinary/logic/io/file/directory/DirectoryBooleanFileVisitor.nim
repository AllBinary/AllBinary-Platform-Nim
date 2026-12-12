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
# package org.allbinary.logic.io.file.directory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/util/visitor/VisitorInterface as VisitorInterfaceModule
export VisitorInterfaceModule

type
    DirectoryBooleanFileVisitor* = ref object of VisitorInterface

proc newDirectoryBooleanFileVisitor*(): DirectoryBooleanFileVisitor
proc initDirectoryBooleanFileVisitor*(this: DirectoryBooleanFileVisitor)
method visit*(this: DirectoryBooleanFileVisitor, anyType: JObject): JObject {.discardable.}
method visit*(this: DirectoryBooleanFileVisitor, file: AbFile): bool {.discardable.}



proc initDirectoryBooleanFileVisitor*(this: DirectoryBooleanFileVisitor) =
        discard
        discard

proc newDirectoryBooleanFileVisitor*(): DirectoryBooleanFileVisitor =
    result = jnewNamed(DirectoryBooleanFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor")
    initDirectoryBooleanFileVisitor(result)

method visit*(this: DirectoryBooleanFileVisitor, anyType: JObject): JObject {.discardable.} =
        return JObject(JObject(this.visit(AbFile(JObject(anyType)))))

method visit*(this: DirectoryBooleanFileVisitor, file: AbFile): bool {.discardable.} =
        if file.isDirectory():
            return true
        return false

