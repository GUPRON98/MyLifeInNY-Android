.class public Lcom/nokia/mid/ui/DirectUtils;
.super Ljava/lang/Object;
.source "DirectUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createImage(III)Ljavax/microedition/lcdui/Image;
    .locals 1

    .line 20
    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 21
    invoke-virtual {p0, p2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 22
    new-instance p1, Ljavax/microedition/lcdui/Image;

    invoke-direct {p1, p0}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object p1
.end method

.method public static createImage([BII)Ljavax/microedition/lcdui/Image;
    .locals 0

    .line 16
    invoke-static {p0, p1, p2}, Ljavax/microedition/lcdui/Image;->createImage([BII)Ljavax/microedition/lcdui/Image;

    move-result-object p0

    return-object p0
.end method

.method public static getDirectGraphics(Ljavax/microedition/lcdui/Graphics;)Lcom/nokia/mid/ui/DirectGraphics;
    .locals 1

    .line 12
    new-instance v0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;

    invoke-direct {v0, p0}, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;-><init>(Ljavax/microedition/lcdui/Graphics;)V

    return-object v0
.end method
