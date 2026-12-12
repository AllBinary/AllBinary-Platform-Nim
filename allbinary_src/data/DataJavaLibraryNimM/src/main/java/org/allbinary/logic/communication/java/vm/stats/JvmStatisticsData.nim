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

type
    JvmStatisticsData* = ref object of JObject

proc newJvmStatisticsData*(): JvmStatisticsData
proc initJvmStatisticsData*(this: JvmStatisticsData)

var JvmStatisticsData_JVM_STATISTICSValue: string
var JvmStatisticsData_JVM_STATISTICSSet = false
var JvmStatisticsData_JVM_STATISTICSFailed = false
proc JVM_STATISTICS*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_JVM_STATISTICSSet:
        JvmStatisticsData_JVM_STATISTICSSet = true
        try:
            JvmStatisticsData_JVM_STATISTICSValue = "JVM_STATISTICS_"
        except JException:
            JvmStatisticsData_JVM_STATISTICSFailed = true
            raise
    elif JvmStatisticsData_JVM_STATISTICSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_JVM_STATISTICSValue


var JvmStatisticsData_NAMEValue: string
var JvmStatisticsData_NAMESet = false
var JvmStatisticsData_NAMEFailed = false
proc NAME*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_NAMESet:
        JvmStatisticsData_NAMESet = true
        try:
            JvmStatisticsData_NAMEValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("NAME")
        except JException:
            JvmStatisticsData_NAMEFailed = true
            raise
    elif JvmStatisticsData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_NAMEValue

var JvmStatisticsData_TOTAL_MEMORY_BYTESValue: string
var JvmStatisticsData_TOTAL_MEMORY_BYTESSet = false
var JvmStatisticsData_TOTAL_MEMORY_BYTESFailed = false
proc TOTAL_MEMORY_BYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_TOTAL_MEMORY_BYTESSet:
        JvmStatisticsData_TOTAL_MEMORY_BYTESSet = true
        try:
            JvmStatisticsData_TOTAL_MEMORY_BYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("TOTAL_MEMORY_BYTES")
        except JException:
            JvmStatisticsData_TOTAL_MEMORY_BYTESFailed = true
            raise
    elif JvmStatisticsData_TOTAL_MEMORY_BYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_TOTAL_MEMORY_BYTESValue

var JvmStatisticsData_TOTAL_MEMORY_KILOBYTESValue: string
var JvmStatisticsData_TOTAL_MEMORY_KILOBYTESSet = false
var JvmStatisticsData_TOTAL_MEMORY_KILOBYTESFailed = false
proc TOTAL_MEMORY_KILOBYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_TOTAL_MEMORY_KILOBYTESSet:
        JvmStatisticsData_TOTAL_MEMORY_KILOBYTESSet = true
        try:
            JvmStatisticsData_TOTAL_MEMORY_KILOBYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("TOTAL_MEMORY_KILOBYTES")
        except JException:
            JvmStatisticsData_TOTAL_MEMORY_KILOBYTESFailed = true
            raise
    elif JvmStatisticsData_TOTAL_MEMORY_KILOBYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_TOTAL_MEMORY_KILOBYTESValue

var JvmStatisticsData_TOTAL_MEMORY_MEGABYTESValue: string
var JvmStatisticsData_TOTAL_MEMORY_MEGABYTESSet = false
var JvmStatisticsData_TOTAL_MEMORY_MEGABYTESFailed = false
proc TOTAL_MEMORY_MEGABYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_TOTAL_MEMORY_MEGABYTESSet:
        JvmStatisticsData_TOTAL_MEMORY_MEGABYTESSet = true
        try:
            JvmStatisticsData_TOTAL_MEMORY_MEGABYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("TOTAL_MEMORY_MEGABYTES")
        except JException:
            JvmStatisticsData_TOTAL_MEMORY_MEGABYTESFailed = true
            raise
    elif JvmStatisticsData_TOTAL_MEMORY_MEGABYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_TOTAL_MEMORY_MEGABYTESValue

var JvmStatisticsData_FREE_MEMORY_BYTESValue: string
var JvmStatisticsData_FREE_MEMORY_BYTESSet = false
var JvmStatisticsData_FREE_MEMORY_BYTESFailed = false
proc FREE_MEMORY_BYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_FREE_MEMORY_BYTESSet:
        JvmStatisticsData_FREE_MEMORY_BYTESSet = true
        try:
            JvmStatisticsData_FREE_MEMORY_BYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("FREE_MEMORY_BYTES")
        except JException:
            JvmStatisticsData_FREE_MEMORY_BYTESFailed = true
            raise
    elif JvmStatisticsData_FREE_MEMORY_BYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_FREE_MEMORY_BYTESValue

var JvmStatisticsData_FREE_MEMORY_KILOBYTESValue: string
var JvmStatisticsData_FREE_MEMORY_KILOBYTESSet = false
var JvmStatisticsData_FREE_MEMORY_KILOBYTESFailed = false
proc FREE_MEMORY_KILOBYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_FREE_MEMORY_KILOBYTESSet:
        JvmStatisticsData_FREE_MEMORY_KILOBYTESSet = true
        try:
            JvmStatisticsData_FREE_MEMORY_KILOBYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("FREE_MEMORY_KILOBYTES")
        except JException:
            JvmStatisticsData_FREE_MEMORY_KILOBYTESFailed = true
            raise
    elif JvmStatisticsData_FREE_MEMORY_KILOBYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_FREE_MEMORY_KILOBYTESValue

var JvmStatisticsData_FREE_MEMORY_MEGABYTESValue: string
var JvmStatisticsData_FREE_MEMORY_MEGABYTESSet = false
var JvmStatisticsData_FREE_MEMORY_MEGABYTESFailed = false
proc FREE_MEMORY_MEGABYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_FREE_MEMORY_MEGABYTESSet:
        JvmStatisticsData_FREE_MEMORY_MEGABYTESSet = true
        try:
            JvmStatisticsData_FREE_MEMORY_MEGABYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("FREE_MEMORY_MEGABYTES")
        except JException:
            JvmStatisticsData_FREE_MEMORY_MEGABYTESFailed = true
            raise
    elif JvmStatisticsData_FREE_MEMORY_MEGABYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_FREE_MEMORY_MEGABYTESValue

var JvmStatisticsData_MAX_MEMORY_BYTESValue: string
var JvmStatisticsData_MAX_MEMORY_BYTESSet = false
var JvmStatisticsData_MAX_MEMORY_BYTESFailed = false
proc MAX_MEMORY_BYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_MAX_MEMORY_BYTESSet:
        JvmStatisticsData_MAX_MEMORY_BYTESSet = true
        try:
            JvmStatisticsData_MAX_MEMORY_BYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("MAX_MEMORY_BYTES")
        except JException:
            JvmStatisticsData_MAX_MEMORY_BYTESFailed = true
            raise
    elif JvmStatisticsData_MAX_MEMORY_BYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_MAX_MEMORY_BYTESValue

var JvmStatisticsData_MAX_MEMORY_KILOBYTESValue: string
var JvmStatisticsData_MAX_MEMORY_KILOBYTESSet = false
var JvmStatisticsData_MAX_MEMORY_KILOBYTESFailed = false
proc MAX_MEMORY_KILOBYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_MAX_MEMORY_KILOBYTESSet:
        JvmStatisticsData_MAX_MEMORY_KILOBYTESSet = true
        try:
            JvmStatisticsData_MAX_MEMORY_KILOBYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("MAX_MEMORY_KILOBYTES")
        except JException:
            JvmStatisticsData_MAX_MEMORY_KILOBYTESFailed = true
            raise
    elif JvmStatisticsData_MAX_MEMORY_KILOBYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_MAX_MEMORY_KILOBYTESValue

var JvmStatisticsData_MAX_MEMORY_MEGABYTESValue: string
var JvmStatisticsData_MAX_MEMORY_MEGABYTESSet = false
var JvmStatisticsData_MAX_MEMORY_MEGABYTESFailed = false
proc MAX_MEMORY_MEGABYTES*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_MAX_MEMORY_MEGABYTESSet:
        JvmStatisticsData_MAX_MEMORY_MEGABYTESSet = true
        try:
            JvmStatisticsData_MAX_MEMORY_MEGABYTESValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("MAX_MEMORY_MEGABYTES")
        except JException:
            JvmStatisticsData_MAX_MEMORY_MEGABYTESFailed = true
            raise
    elif JvmStatisticsData_MAX_MEMORY_MEGABYTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_MAX_MEMORY_MEGABYTESValue

var JvmStatisticsData_NUMBER_OF_THREADSValue: string
var JvmStatisticsData_NUMBER_OF_THREADSSet = false
var JvmStatisticsData_NUMBER_OF_THREADSFailed = false
proc NUMBER_OF_THREADS*(t: typedesc[JvmStatisticsData]): string =
    if not JvmStatisticsData_NUMBER_OF_THREADSSet:
        JvmStatisticsData_NUMBER_OF_THREADSSet = true
        try:
            JvmStatisticsData_NUMBER_OF_THREADSValue = jstr(JvmStatisticsData.JVM_STATISTICS) & jstr("NUMBER_OF_THREADS")
        except JException:
            JvmStatisticsData_NUMBER_OF_THREADSFailed = true
            raise
    elif JvmStatisticsData_NUMBER_OF_THREADSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JvmStatisticsData")
    JvmStatisticsData_NUMBER_OF_THREADSValue


proc initJvmStatisticsData*(this: JvmStatisticsData) =
        discard

proc newJvmStatisticsData*(): JvmStatisticsData =
    result = jnewNamed(JvmStatisticsData(), "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData")
    initJvmStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckJvmStatisticsData() {.used.} =
        discard JvmStatisticsData.NAME
        discard JvmStatisticsData.TOTAL_MEMORY_BYTES
        discard JvmStatisticsData.TOTAL_MEMORY_KILOBYTES
        discard JvmStatisticsData.TOTAL_MEMORY_MEGABYTES
        discard JvmStatisticsData.FREE_MEMORY_BYTES
        discard JvmStatisticsData.FREE_MEMORY_KILOBYTES
        discard JvmStatisticsData.FREE_MEMORY_MEGABYTES
        discard JvmStatisticsData.MAX_MEMORY_BYTES
        discard JvmStatisticsData.MAX_MEMORY_KILOBYTES
        discard JvmStatisticsData.MAX_MEMORY_MEGABYTES
        discard JvmStatisticsData.NUMBER_OF_THREADS


when defined(jClinits):
    proc jclinitJvmStatisticsData*() =
        discard JvmStatisticsData.NAME
        discard JvmStatisticsData.TOTAL_MEMORY_BYTES
        discard JvmStatisticsData.TOTAL_MEMORY_KILOBYTES
        discard JvmStatisticsData.TOTAL_MEMORY_MEGABYTES
        discard JvmStatisticsData.FREE_MEMORY_BYTES
        discard JvmStatisticsData.FREE_MEMORY_KILOBYTES
        discard JvmStatisticsData.FREE_MEMORY_MEGABYTES
        discard JvmStatisticsData.MAX_MEMORY_BYTES
        discard JvmStatisticsData.MAX_MEMORY_KILOBYTES
        discard JvmStatisticsData.MAX_MEMORY_MEGABYTES
        discard JvmStatisticsData.NUMBER_OF_THREADS


