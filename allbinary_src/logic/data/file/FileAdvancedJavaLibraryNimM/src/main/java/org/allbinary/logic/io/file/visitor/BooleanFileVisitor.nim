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
# package org.allbinary.logic.io.file.visitor

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/util/visitor/VisitorInterface as VisitorInterfaceModule
export VisitorInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BooleanFileVisitor* = ref object of VisitorInterface
        commonStrings*: CommonStrings
        filterStringBasicArrayList*: BasicArrayList

proc newBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): BooleanFileVisitor
proc initBooleanFileVisitor*(this: BooleanFileVisitor, filterStringBasicArrayList: BasicArrayList)
method visit*(this: BooleanFileVisitor, anyType: JObject): JObject {.discardable.}
method visit*(this: BooleanFileVisitor, file: AbFile): bool {.discardable.}
method getFilterStringBasicArrayList*(this: BooleanFileVisitor): BasicArrayList {.base, discardable.}
method setFilterStringBasicArrayList*(this: BooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) {.base.}
method visit*(this: BooleanFileVisitor, file: AbFile, fileNameString: string): bool {.base, discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule


# Java field initializers run after the base initializer
proc initFieldsBooleanFileVisitor(this: BooleanFileVisitor) =
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initBooleanFileVisitor*(this: BooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) =
        this.initFieldsBooleanFileVisitor()
        this.setFilterStringBasicArrayList(filterStringBasicArrayList)
        PreLogUtil.put(jstr("Filter BasicArrayList: ") & jstr(this.getFilterStringBasicArrayList().toString()), this, this.commonStrings.CONSTRUCTOR)

proc newBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): BooleanFileVisitor =
    result = jnewNamed(BooleanFileVisitor(), "org.allbinary.logic.io.file.visitor.BooleanFileVisitor")
    initBooleanFileVisitor(result, filterStringBasicArrayList)

method visit*(this: BooleanFileVisitor, anyType: JObject): JObject {.discardable.} =
        return JObject(JObject(this.visit(AbFile(JObject(anyType)))))

method visit*(this: BooleanFileVisitor, file: AbFile): bool {.discardable.} =
        let list: BasicArrayList = this.getFilterStringBasicArrayList()
        let size: int32 = list.size()
        var nextFileFilterString: string = ""
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                nextFileFilterString = jCastString(list.get(index))
                if this.visit(file, nextFileFilterString).booleanValue():
                    return true
        return false

method getFilterStringBasicArrayList*(this: BooleanFileVisitor): BasicArrayList {.base, discardable.} =
        return this.filterStringBasicArrayList

method setFilterStringBasicArrayList*(this: BooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) {.base.} =
        this.filterStringBasicArrayList = filterStringBasicArrayList

method visit*(this: BooleanFileVisitor, file: AbFile, fileNameString: string): bool {.base, discardable.} =
        return false

