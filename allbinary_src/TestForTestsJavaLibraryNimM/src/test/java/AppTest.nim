# Generated Code Do Not Modify

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AppTest* = ref object of JObject

proc newAppTest*(): AppTest
method testAddition*(this: AppTest) {.base.}
method testStringEquality*(this: AppTest) {.base.}
method testBooleanAssertions*(this: AppTest) {.base.}

import org/junit/jupiter/api/Assertions as AssertionsModule
export AssertionsModule


proc initAppTest*(this: AppTest) =
    discard

proc newAppTest*(): AppTest =
    result = jnewNamed(AppTest(), "AppTest")
    initAppTest(result)

method testAddition*(this: AppTest) {.base.} =
        Assertions.assertEquals(2, 1 + 1)

method testStringEquality*(this: AppTest) {.base.} =
        var expected: string = "Hello World!"
        var actual: string = "Hello World!"
        Assertions.assertEquals(expected, actual)

method testBooleanAssertions*(this: AppTest) {.base.} =
        Assertions.assertTrue(true)
        Assertions.assertFalse(false)

