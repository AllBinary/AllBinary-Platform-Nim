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
# package org.allbinary.business.category.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Comparator as ComparatorModule
export ComparatorModule

type
    ThemeComparator* = ref object of Comparator

proc newThemeComparator*(): ThemeComparator
proc initThemeComparator*(this: ThemeComparator)
method compare*(this: ThemeComparator, anyType: JObject, object2: JObject): int32 {.discardable.}



proc initThemeComparator*(this: ThemeComparator) =
        discard
        discard

proc newThemeComparator*(): ThemeComparator =
    result = jnewNamed(ThemeComparator(), "org.allbinary.business.category.store.theme.ThemeComparator")
    initThemeComparator(result)

method compare*(this: ThemeComparator, anyType: JObject, object2: JObject): int32 {.discardable.} =
        var string: string = jCastString(anyType)
        var string2: string = jCastString(object2)
        return jCompareTo(string, string2)

