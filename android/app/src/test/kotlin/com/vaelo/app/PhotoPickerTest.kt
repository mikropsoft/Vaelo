package com.vaelo.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test
import java.io.IOException

class PhotoPickerTest {
    @Test
    fun largePhotosAreMadeSmallerInProportion() {
        assertEquals(1600 to 1200, PhotoPicker.fit(4000, 3000))
        assertEquals(1200 to 1600, PhotoPicker.fit(3000, 4000))
        assertEquals("a long strip keeps a line", 1600 to 1, PhotoPicker.fit(9000, 2))
    }

    @Test
    fun smallOnesStayAsTheyAre() {
        assertEquals(1600 to 900, PhotoPicker.fit(1600, 900))
        assertEquals(20 to 10, PhotoPicker.fit(20, 10))
    }

    @Test
    fun whatIsNoPictureIsRefused() {
        assertThrows(IOException::class.java) { PhotoPicker.fit(-1, -1) }
    }
}
