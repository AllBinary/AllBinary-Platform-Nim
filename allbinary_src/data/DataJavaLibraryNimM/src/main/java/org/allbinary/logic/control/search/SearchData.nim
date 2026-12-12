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
var SearchData_TOTAL_NUMBER_PAGESFailed = false
proc TOTAL_NUMBER_PAGES*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_PAGESSet:
        SearchData_TOTAL_NUMBER_PAGESSet = true
        try:
            SearchData_TOTAL_NUMBER_PAGESValue = "SEARCHDATA_TOTALNUMBEROFPAGES"
        except JException:
            SearchData_TOTAL_NUMBER_PAGESFailed = true
            raise
    elif SearchData_TOTAL_NUMBER_PAGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_TOTAL_NUMBER_PAGESValue

var SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue: string
var SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet = false
var SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEFailed = false
proc TOTAL_NUMBER_ITEMS_ON_THIS_PAGE*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet:
        SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet = true
        try:
            SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue = "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
        except JException:
            SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEFailed = true
            raise
    elif SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue

var SearchData_TOTAL_NUMBER_ITEMSValue: string
var SearchData_TOTAL_NUMBER_ITEMSSet = false
var SearchData_TOTAL_NUMBER_ITEMSFailed = false
proc TOTAL_NUMBER_ITEMS*(t: typedesc[SearchData]): string =
    if not SearchData_TOTAL_NUMBER_ITEMSSet:
        SearchData_TOTAL_NUMBER_ITEMSSet = true
        try:
            SearchData_TOTAL_NUMBER_ITEMSValue = "SEARCHDATA_TOTALNUMBEROFITEMS"
        except JException:
            SearchData_TOTAL_NUMBER_ITEMSFailed = true
            raise
    elif SearchData_TOTAL_NUMBER_ITEMSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_TOTAL_NUMBER_ITEMSValue

var SearchData_DEFAULT_PAGE_LENGTHValue: int32
var SearchData_DEFAULT_PAGE_LENGTHSet = false
var SearchData_DEFAULT_PAGE_LENGTHFailed = false
proc DEFAULT_PAGE_LENGTH*(t: typedesc[SearchData]): int32 =
    if not SearchData_DEFAULT_PAGE_LENGTHSet:
        SearchData_DEFAULT_PAGE_LENGTHSet = true
        try:
            SearchData_DEFAULT_PAGE_LENGTHValue = 10
        except JException:
            SearchData_DEFAULT_PAGE_LENGTHFailed = true
            raise
    elif SearchData_DEFAULT_PAGE_LENGTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_DEFAULT_PAGE_LENGTHValue

var SearchData_GENERATESTATICPAGESValue: string
var SearchData_GENERATESTATICPAGESSet = false
var SearchData_GENERATESTATICPAGESFailed = false
proc GENERATESTATICPAGES*(t: typedesc[SearchData]): string =
    if not SearchData_GENERATESTATICPAGESSet:
        SearchData_GENERATESTATICPAGESSet = true
        try:
            SearchData_GENERATESTATICPAGESValue = "Generate Static Pages"
        except JException:
            SearchData_GENERATESTATICPAGESFailed = true
            raise
    elif SearchData_GENERATESTATICPAGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_GENERATESTATICPAGESValue

var SearchData_SEARCHBYSUMMARYValue: string
var SearchData_SEARCHBYSUMMARYSet = false
var SearchData_SEARCHBYSUMMARYFailed = false
proc SEARCHBYSUMMARY*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYSUMMARYSet:
        SearchData_SEARCHBYSUMMARYSet = true
        try:
            SearchData_SEARCHBYSUMMARYValue = "Search By Summary"
        except JException:
            SearchData_SEARCHBYSUMMARYFailed = true
            raise
    elif SearchData_SEARCHBYSUMMARYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SEARCHBYSUMMARYValue

var SearchData_SEARCHBYDESCRIPTIONValue: string
var SearchData_SEARCHBYDESCRIPTIONSet = false
var SearchData_SEARCHBYDESCRIPTIONFailed = false
proc SEARCHBYDESCRIPTION*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYDESCRIPTIONSet:
        SearchData_SEARCHBYDESCRIPTIONSet = true
        try:
            SearchData_SEARCHBYDESCRIPTIONValue = "Search By Description"
        except JException:
            SearchData_SEARCHBYDESCRIPTIONFailed = true
            raise
    elif SearchData_SEARCHBYDESCRIPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SEARCHBYDESCRIPTIONValue

var SearchData_SEARCHBYCATEGORYValue: string
var SearchData_SEARCHBYCATEGORYSet = false
var SearchData_SEARCHBYCATEGORYFailed = false
proc SEARCHBYCATEGORY*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHBYCATEGORYSet:
        SearchData_SEARCHBYCATEGORYSet = true
        try:
            SearchData_SEARCHBYCATEGORYValue = "Search By Category"
        except JException:
            SearchData_SEARCHBYCATEGORYFailed = true
            raise
    elif SearchData_SEARCHBYCATEGORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SEARCHBYCATEGORYValue

var SearchData_SEARCHCATEGORIESValue: string
var SearchData_SEARCHCATEGORIESSet = false
var SearchData_SEARCHCATEGORIESFailed = false
proc SEARCHCATEGORIES*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHCATEGORIESSet:
        SearchData_SEARCHCATEGORIESSet = true
        try:
            SearchData_SEARCHCATEGORIESValue = "Search Categories"
        except JException:
            SearchData_SEARCHCATEGORIESFailed = true
            raise
    elif SearchData_SEARCHCATEGORIESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SEARCHCATEGORIESValue

var SearchData_FILENAMEValue: string
var SearchData_FILENAMESet = false
var SearchData_FILENAMEFailed = false
proc FILENAME*(t: typedesc[SearchData]): string =
    if not SearchData_FILENAMESet:
        SearchData_FILENAMESet = true
        try:
            SearchData_FILENAMEValue = "SEARCHDATA_BASEFILENAME"
        except JException:
            SearchData_FILENAMEFailed = true
            raise
    elif SearchData_FILENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_FILENAMEValue

var SearchData_COLUMNNAMEValue: string
var SearchData_COLUMNNAMESet = false
var SearchData_COLUMNNAMEFailed = false
proc COLUMNNAME*(t: typedesc[SearchData]): string =
    if not SearchData_COLUMNNAMESet:
        SearchData_COLUMNNAMESet = true
        try:
            SearchData_COLUMNNAMEValue = "COLUMN_NAME"
        except JException:
            SearchData_COLUMNNAMEFailed = true
            raise
    elif SearchData_COLUMNNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_COLUMNNAMEValue

var SearchData_COLUMNVALUEValue: string
var SearchData_COLUMNVALUESet = false
var SearchData_COLUMNVALUEFailed = false
proc COLUMNVALUE*(t: typedesc[SearchData]): string =
    if not SearchData_COLUMNVALUESet:
        SearchData_COLUMNVALUESet = true
        try:
            SearchData_COLUMNVALUEValue = "COLUMN_VALUE"
        except JException:
            SearchData_COLUMNVALUEFailed = true
            raise
    elif SearchData_COLUMNVALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_COLUMNVALUEValue

var SearchData_PARAMSValue: string
var SearchData_PARAMSSet = false
var SearchData_PARAMSFailed = false
proc PARAMS*(t: typedesc[SearchData]): string =
    if not SearchData_PARAMSSet:
        SearchData_PARAMSSet = true
        try:
            SearchData_PARAMSValue = "SEARCHDATA_PARAMS"
        except JException:
            SearchData_PARAMSFailed = true
            raise
    elif SearchData_PARAMSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_PARAMSValue

var SearchData_LENGTHValue: string
var SearchData_LENGTHSet = false
var SearchData_LENGTHFailed = false
proc LENGTH*(t: typedesc[SearchData]): string =
    if not SearchData_LENGTHSet:
        SearchData_LENGTHSet = true
        try:
            SearchData_LENGTHValue = "SEARCHDATA_LENGTH"
        except JException:
            SearchData_LENGTHFailed = true
            raise
    elif SearchData_LENGTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_LENGTHValue

var SearchData_ORDERValue: string
var SearchData_ORDERSet = false
var SearchData_ORDERFailed = false
proc ORDER*(t: typedesc[SearchData]): string =
    if not SearchData_ORDERSet:
        SearchData_ORDERSet = true
        try:
            SearchData_ORDERValue = "SEARCHDATA_ORDER"
        except JException:
            SearchData_ORDERFailed = true
            raise
    elif SearchData_ORDERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_ORDERValue

var SearchData_PAGEValue: string
var SearchData_PAGESet = false
var SearchData_PAGEFailed = false
proc PAGE*(t: typedesc[SearchData]): string =
    if not SearchData_PAGESet:
        SearchData_PAGESet = true
        try:
            SearchData_PAGEValue = "SEARCHDATA_PAGE"
        except JException:
            SearchData_PAGEFailed = true
            raise
    elif SearchData_PAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_PAGEValue

var SearchData_FIELDSValue: string
var SearchData_FIELDSSet = false
var SearchData_FIELDSFailed = false
proc FIELDS*(t: typedesc[SearchData]): string =
    if not SearchData_FIELDSSet:
        SearchData_FIELDSSet = true
        try:
            SearchData_FIELDSValue = "SEARCHDATA_FIELDS"
        except JException:
            SearchData_FIELDSFailed = true
            raise
    elif SearchData_FIELDSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_FIELDSValue

var SearchData_FIELDValue: string
var SearchData_FIELDSet = false
var SearchData_FIELDFailed = false
proc FIELD*(t: typedesc[SearchData]): string =
    if not SearchData_FIELDSet:
        SearchData_FIELDSet = true
        try:
            SearchData_FIELDValue = "SEARCHDATA_FIELD"
        except JException:
            SearchData_FIELDFailed = true
            raise
    elif SearchData_FIELDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_FIELDValue

var SearchData_SORTBYValue: string
var SearchData_SORTBYSet = false
var SearchData_SORTBYFailed = false
proc SORTBY*(t: typedesc[SearchData]): string =
    if not SearchData_SORTBYSet:
        SearchData_SORTBYSet = true
        try:
            SearchData_SORTBYValue = "SEARCHDATA_SORTBY"
        except JException:
            SearchData_SORTBYFailed = true
            raise
    elif SearchData_SORTBYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SORTBYValue

var SearchData_TYPEValue: string
var SearchData_TYPESet = false
var SearchData_TYPEFailed = false
proc TYPE*(t: typedesc[SearchData]): string =
    if not SearchData_TYPESet:
        SearchData_TYPESet = true
        try:
            SearchData_TYPEValue = "SEARCHDATA_TYPE"
        except JException:
            SearchData_TYPEFailed = true
            raise
    elif SearchData_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_TYPEValue

var SearchData_PAGE_INFOValue: string
var SearchData_PAGE_INFOSet = false
var SearchData_PAGE_INFOFailed = false
proc PAGE_INFO*(t: typedesc[SearchData]): string =
    if not SearchData_PAGE_INFOSet:
        SearchData_PAGE_INFOSet = true
        try:
            SearchData_PAGE_INFOValue = "pageInfo"
        except JException:
            SearchData_PAGE_INFOFailed = true
            raise
    elif SearchData_PAGE_INFOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_PAGE_INFOValue

var SearchData_SEARCHValue: string
var SearchData_SEARCHSet = false
var SearchData_SEARCHFailed = false
proc SEARCH*(t: typedesc[SearchData]): string =
    if not SearchData_SEARCHSet:
        SearchData_SEARCHSet = true
        try:
            SearchData_SEARCHValue = "search"
        except JException:
            SearchData_SEARCHFailed = true
            raise
    elif SearchData_SEARCHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_SEARCHValue

var SearchData_MAKEPUBLICValue: string
var SearchData_MAKEPUBLICSet = false
var SearchData_MAKEPUBLICFailed = false
proc MAKEPUBLIC*(t: typedesc[SearchData]): string =
    if not SearchData_MAKEPUBLICSet:
        SearchData_MAKEPUBLICSet = true
        try:
            SearchData_MAKEPUBLICValue = "Make Public"
        except JException:
            SearchData_MAKEPUBLICFailed = true
            raise
    elif SearchData_MAKEPUBLICFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SearchData")
    SearchData_MAKEPUBLICValue



proc initSearchData*(this: SearchData) =
        discard
        discard

proc newSearchData*(): SearchData =
    result = jnewNamed(SearchData(), "org.allbinary.logic.control.search.SearchData")
    initSearchData(result)

