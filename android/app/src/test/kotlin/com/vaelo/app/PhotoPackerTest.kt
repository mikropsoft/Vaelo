package com.vaelo.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test
import java.io.IOException

class PhotoPackerTest {
    @Test
    fun largePhotosAreMadeSmallerInProportion() {
        assertEquals(1600 to 1200, PhotoPacker.fit(4000, 3000))
        assertEquals(1200 to 1600, PhotoPacker.fit(3000, 4000))
        assertEquals("a long strip keeps a line", 1600 to 1, PhotoPacker.fit(9000, 2))
    }

    @Test
    fun smallOnesStayAsTheyAre() {
        assertEquals(1600 to 900, PhotoPacker.fit(1600, 900))
        assertEquals(20 to 10, PhotoPacker.fit(20, 10))
    }

    @Test
    fun whatIsNoPictureIsRefused() {
        assertThrows(IOException::class.java) { PhotoPacker.fit(-1, -1) }
    }
}
