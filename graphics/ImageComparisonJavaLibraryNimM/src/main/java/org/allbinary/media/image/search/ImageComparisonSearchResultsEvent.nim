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
# package org.allbinary.media.image.search

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/image/search/ImageComparisonSearch as ImageComparisonSearchModule
export ImageComparisonSearchModule

type
    ImageComparisonSearchResultsEvent* = ref object of AllBinaryEventObject
        imageComparisonSearch*: ImageComparisonSearch

proc newImageComparisonSearchResultsEvent*(anyType: JObject, imageComparisonSearch: ImageComparisonSearch): ImageComparisonSearchResultsEvent
proc initImageComparisonSearchResultsEvent*(this: ImageComparisonSearchResultsEvent, anyType: JObject, imageComparisonSearch: ImageComparisonSearch)
method getImageComparisonSearch*(this: ImageComparisonSearchResultsEvent): ImageComparisonSearch {.base, discardable.}
method setImageComparisonSearch*(this: ImageComparisonSearchResultsEvent, imageComparisonSearch: ImageComparisonSearch) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageComparisonSearchResultsEvent(this: ImageComparisonSearchResultsEvent) =
    
    discard

proc initImageComparisonSearchResultsEvent*(this: ImageComparisonSearchResultsEvent, anyType: JObject, imageComparisonSearch: ImageComparisonSearch) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsImageComparisonSearchResultsEvent()
        this.setImageComparisonSearch(imageComparisonSearch)

proc newImageComparisonSearchResultsEvent*(anyType: JObject, imageComparisonSearch: ImageComparisonSearch): ImageComparisonSearchResultsEvent =
    result = jnewNamed(ImageComparisonSearchResultsEvent(), "org.allbinary.media.image.search.ImageComparisonSearchResultsEvent")
    initImageComparisonSearchResultsEvent(result, anyType, imageComparisonSearch)

method getImageComparisonSearch*(this: ImageComparisonSearchResultsEvent): ImageComparisonSearch {.base, discardable.} =
        return this.imageComparisonSearch

method setImageComparisonSearch*(this: ImageComparisonSearchResultsEvent, imageComparisonSearch: ImageComparisonSearch) {.base.} =
        this.imageComparisonSearch = imageComparisonSearch

when declared(newImageComparisonSearchResultsEventHook2):
    newImageComparisonSearchResultsEventHook2 = proc (anyType: JObject, imageComparisonSearch: ImageComparisonSearch): AllBinaryEventObject = newImageComparisonSearchResultsEvent(anyType, imageComparisonSearch)

