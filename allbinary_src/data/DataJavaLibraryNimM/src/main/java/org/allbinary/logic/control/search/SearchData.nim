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
# package org.allbinary.logic.control.search

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SearchData* = ref object of JObject

proc newSearchData*(): SearchData
proc initSearchData*(this: SearchData)

var SearchData_TOTAL_NUMBER_PAGESValue: string
var SearchData_TOTAL_NUMBER_PAGESSet = false
proc TOTAL_NUMBER_PAGES*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_PAGESSet:
        SearchData_TOTAL_NUMBER_PAGESSet = true
        SearchData_TOTAL_NUMBER_PAGESValue = "SEARCHDATA_TOTALNUMBEROFPAGES"
    SearchData_TOTAL_NUMBER_PAGESValue

var SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue: string
var SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet = false
proc TOTAL_NUMBER_ITEMS_ON_THIS_PAGE*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet:
        SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet = true
        SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue = "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
    SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue

var SearchData_TOTAL_NUMBER_ITEMSValue: string
var SearchData_TOTAL_NUMBER_ITEMSSet = false
proc TOTAL_NUMBER_ITEMS*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_ITEMSSet:
        SearchData_TOTAL_NUMBER_ITEMSSet = true
        SearchData_TOTAL_NUMBER_ITEMSValue = "SEARCHDATA_TOTALNUMBEROFITEMS"
    SearchData_TOTAL_NUMBER_ITEMSValue

var SearchData_DEFAULT_PAGE_LENGTHValue: int32
var SearchData_DEFAULT_PAGE_LENGTHSet = false
proc DEFAULT_PAGE_LENGTH*(t: typedesc[SearchData]): int32 =
    if not SearchData_DEFAULT_PAGE_LENGTHSet:
        SearchData_DEFAULT_PAGE_LENGTHSet = true
        SearchData_DEFAULT_PAGE_LENGTHValue = 10
    SearchData_DEFAULT_PAGE_LENGTHValue

var SearchData_GENERATESTATICPAGESValue: string
var SearchData_GENERATESTATICPAGESSet = false
proc GENERATESTATICPAGES*(t: typedesc[SearchData]): string =
    if not SearchData_GENERATESTATICPAGESSet:
        SearchData_GENERATESTATICPAGESSet = true
        SearchData_GENERATESTATICPAGESValue = "Generate Static Pages"
    SearchData_GENERATESTATICPAGESValue

var SearchData_SEARCHBYSUMMARYValue: string
var SearchData_SEARCHBYSUMMARYSet = false
proc SEARCHBYSUMMARY*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYSUMMARYSet:
        SearchData_SEARCHBYSUMMARYSet = true
        SearchData_SEARCHBYSUMMARYValue = "Search By Summary"
    SearchData_SEARCHBYSUMMARYValue

var SearchData_SEARCHBYDESCRIPTIONValue: string
var SearchData_SEARCHBYDESCRIPTIONSet = false
proc SEARCHBYDESCRIPTION*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYDESCRIPTIONSet:
        SearchData_SEARCHBYDESCRIPTIONSet = true
        SearchData_SEARCHBYDESCRIPTIONValue = "Search By Description"
    SearchData_SEARCHBYDESCRIPTIONValue

var SearchData_SEARCHBYCATEGORYValue: string
var SearchData_SEARCHBYCATEGORYSet = false
proc SEARCHBYCATEGORY*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYCATEGORYSet:
        SearchData_SEARCHBYCATEGORYSet = true
        SearchData_SEARCHBYCATEGORYValue = "Search By Category"
    SearchData_SEARCHBYCATEGORYValue

var SearchData_SEARCHCATEGORIESValue: string
var SearchData_SEARCHCATEGORIESSet = false
proc SEARCHCATEGORIES*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHCATEGORIESSet:
        SearchData_SEARCHCATEGORIESSet = true
        SearchData_SEARCHCATEGORIESValue = "Search Categories"
    SearchData_SEARCHCATEGORIESValue

var SearchData_FILENAMEValue: string
var SearchData_FILENAMESet = false
proc FILENAME*(t: typedesc[SearchData]): string =
    if not SearchData_FILENAMESet:
        SearchData_FILENAMESet = true
        SearchData_FILENAMEValue = "SEARCHDATA_BASEFILENAME"
    SearchData_FILENAMEValue

var SearchData_COLUMNNAMEValue: string
var SearchData_COLUMNNAMESet = false
proc COLUMNNAME*(t: typedesc[SearchData]): string =
    if not SearchData_COLUMNNAMESet:
        SearchData_COLUMNNAMESet = true
        SearchData_COLUMNNAMEValue = "COLUMN_NAME"
    SearchData_COLUMNNAMEValue

var SearchData_COLUMNVALUEValue: string
var SearchData_COLUMNVALUESet = false
proc COLUMNVALUE*(t: typedesc[SearchData]): string =
    if not SearchData_COLUMNVALUESet:
        SearchData_COLUMNVALUESet = true
        SearchData_COLUMNVALUEValue = "COLUMN_VALUE"
    SearchData_COLUMNVALUEValue

var SearchData_PARAMSValue: string
var SearchData_PARAMSSet = false
proc PARAMS*(t: typedesc[SearchData]): string =
    if not SearchData_PARAMSSet:
        SearchData_PARAMSSet = true
        SearchData_PARAMSValue = "SEARCHDATA_PARAMS"
    SearchData_PARAMSValue

var SearchData_LENGTHValue: string
var SearchData_LENGTHSet = false
proc LENGTH*(t: typedesc[SearchData]): string =
    if not SearchData_LENGTHSet:
        SearchData_LENGTHSet = true
        SearchData_LENGTHValue = "SEARCHDATA_LENGTH"
    SearchData_LENGTHValue

var SearchData_ORDERValue: string
var SearchData_ORDERSet = false
proc ORDER*(t: typedesc[SearchData]): string =
    if not SearchData_ORDERSet:
        SearchData_ORDERSet = true
        SearchData_ORDERValue = "SEARCHDATA_ORDER"
    SearchData_ORDERValue

var SearchData_PAGEValue: string
var SearchData_PAGESet = false
proc PAGE*(t: typedesc[SearchData]): string =
    if not SearchData_PAGESet:
        SearchData_PAGESet = true
        SearchData_PAGEValue = "SEARCHDATA_PAGE"
    SearchData_PAGEValue

var SearchData_FIELDSValue: string
var SearchData_FIELDSSet = false
proc FIELDS*(t: typedesc[SearchData]): string =
    if not SearchData_FIELDSSet:
        SearchData_FIELDSSet = true
        SearchData_FIELDSValue = "SEARCHDATA_FIELDS"
    SearchData_FIELDSValue

var SearchData_FIELDValue: string
var SearchData_FIELDSet = false
proc FIELD*(t: typedesc[SearchData]): string =
    if not SearchData_FIELDSet:
        SearchData_FIELDSet = true
        SearchData_FIELDValue = "SEARCHDATA_FIELD"
    SearchData_FIELDValue

var SearchData_SORTBYValue: string
var SearchData_SORTBYSet = false
proc SORTBY*(t: typedesc[SearchData]): string =
    if not SearchData_SORTBYSet:
        SearchData_SORTBYSet = true
        SearchData_SORTBYValue = "SEARCHDATA_SORTBY"
    SearchData_SORTBYValue

var SearchData_TYPEValue: string
var SearchData_TYPESet = false
proc TYPE*(t: typedesc[SearchData]): string =
    if not SearchData_TYPESet:
        SearchData_TYPESet = true
        SearchData_TYPEValue = "SEARCHDATA_TYPE"
    SearchData_TYPEValue

var SearchData_PAGE_INFOValue: string
var SearchData_PAGE_INFOSet = false
proc PAGE_INFO*(t: typedesc[SearchData]): string =
    if not SearchData_PAGE_INFOSet:
        SearchData_PAGE_INFOSet = true
        SearchData_PAGE_INFOValue = "pageInfo"
    SearchData_PAGE_INFOValue

var SearchData_SEARCHValue: string
var SearchData_SEARCHSet = false
proc SEARCH*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHSet:
        SearchData_SEARCHSet = true
        SearchData_SEARCHValue = "search"
    SearchData_SEARCHValue

var SearchData_MAKEPUBLICValue: string
var SearchData_MAKEPUBLICSet = false
proc MAKEPUBLIC*(t: typedesc[SearchData]): string =
    if not SearchData_MAKEPUBLICSet:
        SearchData_MAKEPUBLICSet = true
        SearchData_MAKEPUBLICValue = "Make Public"
    SearchData_MAKEPUBLICValue



proc initSearchData*(this: SearchData) =
        discard
        discard

proc newSearchData*(): SearchData =
    result = SearchData()
    initSearchData(result)

