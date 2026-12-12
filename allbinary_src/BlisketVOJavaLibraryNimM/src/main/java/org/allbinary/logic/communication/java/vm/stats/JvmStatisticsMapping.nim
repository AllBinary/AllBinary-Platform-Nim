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
# package org.allbinary.logic.communication.java.vm.stats

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/java/vm/stats/JvmStatistics as JvmStatisticsModule
export JvmStatisticsModule

type
    JvmStatisticsMapping* = ref object of JvmStatistics

converter jAsTableMappingInterface*(value: JvmStatisticsMapping): TableMappingInterface = cast[TableMappingInterface](value)
proc newJvmStatisticsMapping*(): JvmStatisticsMapping
proc initJvmStatisticsMapping*(this: JvmStatisticsMapping)
method toHashMap*(this: JvmStatisticsMapping): HashMap {.base, discardable.}
method getKey*(this: JvmStatisticsMapping): JObject {.base, discardable.}
method toVector*(this: JvmStatisticsMapping): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/java/vm/stats/JvmStatisticsData as JvmStatisticsDataModule
export JvmStatisticsDataModule


proc initJvmStatisticsMapping*(this: JvmStatisticsMapping) =
        initJvmStatistics(this)

proc newJvmStatisticsMapping*(): JvmStatisticsMapping =
    result = jnewNamed(JvmStatisticsMapping(), "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping")
    initJvmStatisticsMapping(result)

method toHashMap*(this: JvmStatisticsMapping): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(JvmStatisticsData.FREE_MEMORY_BYTES, this.getFreeMemoryBytesString())
        hashMap.put(JvmStatisticsData.FREE_MEMORY_KILOBYTES, this.getFreeMemoryKilobytesString())
        hashMap.put(JvmStatisticsData.FREE_MEMORY_MEGABYTES, this.getFreeMemoryMegabytesString())
        hashMap.put(JvmStatisticsData.MAX_MEMORY_BYTES, this.getMaxMemoryBytesString())
        hashMap.put(JvmStatisticsData.MAX_MEMORY_KILOBYTES, this.getMaxMemoryKilobytesString())
        hashMap.put(JvmStatisticsData.MAX_MEMORY_MEGABYTES, this.getMaxMemoryMegabytesString())
        hashMap.put(JvmStatisticsData.NUMBER_OF_THREADS, this.getNumberOfThreadsString())
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_BYTES, this.getTotalMemoryBytesString())
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_KILOBYTES, this.getTotalMemoryKilobytesString())
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_MEGABYTES, this.getTotalMemoryMegabytesString())
        return hashMap

method getKey*(this: JvmStatisticsMapping): JObject {.base, discardable.} =
        return JvmStatisticsData.NAME

method toVector*(this: JvmStatisticsMapping): BasicArrayList {.base, discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.getFreeMemoryBytesString())
        vector.add(this.getFreeMemoryKilobytesString())
        vector.add(this.getFreeMemoryMegabytesString())
        vector.add(this.getMaxMemoryBytesString())
        vector.add(this.getMaxMemoryKilobytesString())
        vector.add(this.getMaxMemoryMegabytesString())
        vector.add(this.getNumberOfThreadsString())
        vector.add(this.getTotalMemoryBytesString())
        vector.add(this.getTotalMemoryKilobytesString())
        vector.add(this.getTotalMemoryMegabytesString())
        return vector

when declared(newJvmStatisticsMappingHook0):
    newJvmStatisticsMappingHook0 = proc (): JvmStatistics = newJvmStatisticsMapping()

