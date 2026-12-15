.class public interface abstract Lcom/nokia/mid/ui/DirectGraphics;
.super Ljava/lang/Object;
.source "DirectGraphics.java"


# static fields
.field public static final FLIP_HORIZONTAL:I = 0x2000

.field public static final FLIP_VERTICAL:I = 0x4000

.field public static final ROTATE_180:I = 0xb4

.field public static final ROTATE_270:I = 0x10e

.field public static final ROTATE_90:I = 0x5a

.field public static final TYPE_BYTE_1_GRAY:I = 0x1

.field public static final TYPE_BYTE_1_GRAY_VERTICAL:I = -0x1

.field public static final TYPE_BYTE_2_GRAY:I = 0x2

.field public static final TYPE_BYTE_332_RGB:I = 0x14c

.field public static final TYPE_BYTE_4_GRAY:I = 0x4

.field public static final TYPE_BYTE_8_GRAY:I = 0x8

.field public static final TYPE_INT_8888_ARGB:I = 0x22b8

.field public static final TYPE_INT_888_RGB:I = 0x378

.field public static final TYPE_USHORT_1555_ARGB:I = 0x613

.field public static final TYPE_USHORT_4444_ARGB:I = 0x115c

.field public static final TYPE_USHORT_444_RGB:I = 0x1bc

.field public static final TYPE_USHORT_555_RGB:I = 0x22b

.field public static final TYPE_USHORT_565_RGB:I = 0x235


# virtual methods
.method public abstract drawImage(Ljavax/microedition/lcdui/Image;IIII)V
.end method

.method public abstract drawPixels([B[BIIIIIIII)V
.end method

.method public abstract drawPixels([IZIIIIIIII)V
.end method

.method public abstract drawPixels([SZIIIIIIII)V
.end method

.method public abstract drawPolygon([II[IIII)V
.end method

.method public abstract drawTriangle(IIIIIII)V
.end method

.method public abstract fillPolygon([II[IIII)V
.end method

.method public abstract fillTriangle(IIIIIII)V
.end method

.method public abstract getAlphaComponent()I
.end method

.method public abstract getNativePixelFormat()I
.end method

.method public abstract getPixels([B[BIIIIIII)V
.end method

.method public abstract getPixels([IIIIIIII)V
.end method

.method public abstract getPixels([SIIIIIII)V
.end method

.method public abstract setARGBColor(I)V
.end method
