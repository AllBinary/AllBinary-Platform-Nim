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
# package org.allbinary.logic.control.sort

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Comparator as ComparatorModule
export ComparatorModule

type
    StringComparator* = ref object of Comparator

proc newStringComparator*(): StringComparator
proc initStringComparator*(this: StringComparator)
method compare*(this: StringComparator, anyType: JObject, object2: JObject): int32 {.discardable.}



proc initStringComparator*(this: StringComparator) =
        discard
        discard

proc newStringComparator*(): StringComparator =
    result = jnewNamed(StringComparator(), "org.allbinary.logic.control.sort.StringComparator")
    initStringComparator(result)

method compare*(this: StringComparator, anyType: JObject, object2: JObject): int32 {.discardable.} =
        var string: string = jCastString(anyType)
        var string2: string = jCastString(object2)
        return jCompareTo(string, string2)

