# Generated Code Do Not Modify
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import android/view/View as ViewModule
export ViewModule

type
    ViewSwapper* = ref object of JObject
        rootViewId*: int32
        activity*: Activity
        currentMainViewId*: int32
        mainViewArray*: JArray[View]
        topViewArray*: JArray[View]

proc newViewSwapper*(activity: Activity, rootViewId: int32): ViewSwapper
proc initViewSwapper*(this: ViewSwapper, activity: Activity, rootViewId: int32)
method setMainViews*(this: ViewSwapper, viewArray: JArray[View]) {.base.}
method setTopViewArray*(this: ViewSwapper, topViewArray: JArray[View]) {.base.}
method setMainView*(this: ViewSwapper, id: int32) {.base.}

import android/view/ViewGroup as ViewGroupModule
export ViewGroupModule

var ViewSwapper_NULL_VIEW_ARRAYValue: JArray[View]
var ViewSwapper_NULL_VIEW_ARRAYSet = false
var ViewSwapper_NULL_VIEW_ARRAYFailed = false
proc NULL_VIEW_ARRAY*(t: typedesc[ViewSwapper]): JArray[View] =
    if not ViewSwapper_NULL_VIEW_ARRAYSet:
        ViewSwapper_NULL_VIEW_ARRAYSet = true
        try:
            ViewSwapper_NULL_VIEW_ARRAYValue = newJArray[View](0, default(View))
        except JException:
            ViewSwapper_NULL_VIEW_ARRAYFailed = true
            raise
    elif ViewSwapper_NULL_VIEW_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ViewSwapper")
    ViewSwapper_NULL_VIEW_ARRAYValue


# Java field initializers run after the base initializer
proc initFieldsViewSwapper(this: ViewSwapper) =
    
    
    this.currentMainViewId = -1
    this.mainViewArray = ViewSwapper.NULL_VIEW_ARRAY
    this.topViewArray = ViewSwapper.NULL_VIEW_ARRAY
    discard

proc initViewSwapper*(this: ViewSwapper, activity: Activity, rootViewId: int32) =
        this.initFieldsViewSwapper()
        this.activity = activity
        this.rootViewId = rootViewId

proc newViewSwapper*(activity: Activity, rootViewId: int32): ViewSwapper =
    result = jnewNamed(ViewSwapper(), "org.allbinary.android.ViewSwapper")
    initViewSwapper(result, activity, rootViewId)

method setMainViews*(this: ViewSwapper, viewArray: JArray[View]) {.base.} =
        this.mainViewArray = viewArray

method setTopViewArray*(this: ViewSwapper, topViewArray: JArray[View]) {.base.} =
        this.topViewArray = topViewArray

method setMainView*(this: ViewSwapper, id: int32) {.base.} =
        let viewGroup: ViewGroup = ViewGroup(JObject(this.activity.findViewById(this.rootViewId)))
        if id != this.currentMainViewId:
            block:
                var index: int32 = 0
                while index < this.topViewArray.length:
                    defer: index = index +% 1
                    viewGroup.removeView(this.topViewArray[index])
            block:
                var index: int32 = 0
                while index < this.mainViewArray.length:
                    defer: index = index +% 1
                    if id != this.mainViewArray[index].getId():
                        viewGroup.removeView(this.mainViewArray[index])
            block:
                var index: int32 = 0
                while index < this.mainViewArray.length:
                    defer: index = index +% 1
                    if id == this.mainViewArray[index].getId():
                        viewGroup.addView(this.mainViewArray[index])
                        this.currentMainViewId = id
            block:
                var index: int32 = 0
                while index < this.topViewArray.length:
                    defer: index = index +% 1
                    viewGroup.addView(this.topViewArray[index])

when defined(jStaticCheck):
    proc jStaticCheckViewSwapper() {.used.} =
        discard ViewSwapper.NULL_VIEW_ARRAY


when defined(jClinits):
    proc jclinitViewSwapper*() =
        discard ViewSwapper.NULL_VIEW_ARRAY


