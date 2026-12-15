.class Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;
.super Ljava/lang/Object;
.source "DirectUtils.java"

# interfaces
.implements Lcom/nokia/mid/ui/DirectGraphics;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/mid/ui/DirectUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DirectGraphicsImpl"
.end annotation


# instance fields
.field private argbColor:I

.field private final g:Ljavax/microedition/lcdui/Graphics;

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->argbColor:I

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    .line 31
    iput-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    .line 32
    return-void
.end method

.method private mapManipulation(I)I
    .locals 6

    .line 41
    and-int/lit16 v0, p1, 0x2000

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 42
    :goto_0
    and-int/lit16 v3, p1, 0x4000

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 43
    :goto_1
    and-int/lit16 p1, p1, 0x1ff

    .line 44
    if-eqz v0, :cond_2

    if-eqz v3, :cond_2

    add-int/lit16 p1, p1, 0xb4

    rem-int/lit16 p1, p1, 0x168

    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 45
    :cond_2
    if-eqz v3, :cond_3

    add-int/lit16 p1, p1, 0xb4

    rem-int/lit16 p1, p1, 0x168

    const/4 v0, 0x1

    .line 46
    :cond_3
    const/16 v3, 0x10e

    const/16 v4, 0x5a

    const/16 v5, 0xb4

    if-nez v0, :cond_7

    .line 47
    if-ne p1, v4, :cond_4

    const/4 p1, 0x6

    return p1

    .line 48
    :cond_4
    if-ne p1, v5, :cond_5

    const/4 p1, 0x3

    return p1

    .line 49
    :cond_5
    if-ne p1, v3, :cond_6

    const/4 p1, 0x5

    return p1

    .line 50
    :cond_6
    return v2

    .line 52
    :cond_7
    if-ne p1, v4, :cond_8

    const/4 p1, 0x4

    return p1

    .line 53
    :cond_8
    if-ne p1, v5, :cond_9

    return v1

    .line 54
    :cond_9
    if-ne p1, v3, :cond_a

    const/4 p1, 0x7

    return p1

    .line 55
    :cond_a
    const/4 p1, 0x2

    return p1
.end method


# virtual methods
.method public drawImage(Ljavax/microedition/lcdui/Image;IIII)V
    .locals 10

    .line 61
    if-nez p1, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-direct {p0, p5}, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->mapManipulation(I)I

    move-result v6

    .line 63
    iget-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v7, p2

    move v8, p3

    move v9, p4

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    .line 64
    return-void
.end method

.method public drawPixels([B[BIIIIIIII)V
    .locals 0

    .line 114
    return-void
.end method

.method public drawPixels([IZIIIIIIII)V
    .locals 0

    .line 110
    move p9, p2

    move-object p2, p1

    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual/range {p1 .. p9}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    .line 111
    return-void
.end method

.method public drawPixels([SZIIIIIIII)V
    .locals 12

    .line 118
    move/from16 v3, p7

    move/from16 v7, p8

    if-eqz p1, :cond_6

    if-lez v3, :cond_6

    if-gtz v7, :cond_0

    goto/16 :goto_4

    .line 119
    :cond_0
    mul-int v0, v3, v7

    new-array v1, v0, [I

    .line 120
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v7, :cond_5

    .line 121
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_4

    .line 122
    mul-int v5, v2, p4

    add-int/2addr v5, p3

    add-int/2addr v5, v4

    .line 123
    if-ltz v5, :cond_3

    array-length v6, p1

    if-lt v5, v6, :cond_1

    move/from16 v8, p10

    goto :goto_3

    .line 124
    :cond_1
    aget-short v5, p1, v5

    const v6, 0xffff

    and-int/2addr v5, v6

    .line 126
    const/16 v6, 0x115c

    move/from16 v8, p10

    if-ne v8, v6, :cond_2

    .line 127
    shr-int/lit8 v6, v5, 0xc

    and-int/lit8 v6, v6, 0xf

    mul-int/lit8 v6, v6, 0x11

    .line 128
    shr-int/lit8 v9, v5, 0x8

    and-int/lit8 v9, v9, 0xf

    mul-int/lit8 v9, v9, 0x11

    .line 129
    shr-int/lit8 v10, v5, 0x4

    and-int/lit8 v10, v10, 0xf

    mul-int/lit8 v10, v10, 0x11

    .line 130
    and-int/lit8 v5, v5, 0xf

    mul-int/lit8 v5, v5, 0x11

    goto :goto_2

    .line 132
    :cond_2
    nop

    .line 133
    shr-int/lit8 v6, v5, 0xb

    and-int/lit8 v6, v6, 0x1f

    const/16 v9, 0xff

    mul-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x1f

    .line 134
    shr-int/lit8 v10, v5, 0x5

    and-int/lit8 v10, v10, 0x3f

    mul-int/lit16 v10, v10, 0xff

    div-int/lit8 v10, v10, 0x3f

    .line 135
    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    move v9, v6

    const/16 v6, 0xff

    .line 137
    :goto_2
    mul-int v11, v2, v3

    add-int/2addr v11, v4

    shl-int/lit8 v6, v6, 0x18

    shl-int/lit8 v9, v9, 0x10

    or-int/2addr v6, v9

    shl-int/lit8 v9, v10, 0x8

    or-int/2addr v6, v9

    or-int/2addr v5, v6

    aput v5, v1, v11

    goto :goto_3

    .line 123
    :cond_3
    move/from16 v8, p10

    .line 121
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 120
    :cond_4
    move/from16 v8, p10

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 140
    :cond_5
    iget-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    const/4 v2, 0x0

    move/from16 v6, p7

    move v8, p2

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-virtual/range {v0 .. v8}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    .line 141
    return-void

    .line 118
    :cond_6
    :goto_4
    return-void
.end method

.method public drawPolygon([II[IIII)V
    .locals 6

    .line 68
    const/4 v0, 0x2

    if-ge p5, v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    .line 70
    if-nez v0, :cond_1

    return-void

    .line 71
    :cond_1
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 72
    aget v2, p1, p2

    iget-object v3, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v3}, Ljavax/microedition/lcdui/Graphics;->getTranslateX()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    aget v3, p3, p4

    iget-object v4, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Graphics;->getTranslateY()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 73
    const/4 v2, 0x1

    :goto_0
    if-ge v2, p5, :cond_2

    .line 74
    add-int v3, p2, v2

    aget v3, p1, v3

    iget-object v4, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Graphics;->getTranslateX()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    add-int v4, p4, v2

    aget v4, p3, v4

    iget-object v5, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Graphics;->getTranslateY()I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 73
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 76
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 77
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 79
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 80
    return-void
.end method

.method public drawTriangle(IIIIIII)V
    .locals 0

    .line 100
    filled-new-array {p1, p3, p5}, [I

    move-result-object p1

    filled-new-array {p2, p4, p6}, [I

    move-result-object p4

    const/4 p5, 0x0

    const/4 p6, 0x3

    const/4 p3, 0x0

    move-object p2, p1

    move-object p1, p0

    invoke-virtual/range {p1 .. p7}, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->drawPolygon([II[IIII)V

    .line 101
    return-void
.end method

.method public fillPolygon([II[IIII)V
    .locals 6

    .line 84
    const/4 v0, 0x3

    if-ge p5, v0, :cond_0

    return-void

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    .line 86
    if-nez v0, :cond_1

    return-void

    .line 87
    :cond_1
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 88
    aget v2, p1, p2

    iget-object v3, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v3}, Ljavax/microedition/lcdui/Graphics;->getTranslateX()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    aget v3, p3, p4

    iget-object v4, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Graphics;->getTranslateY()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 89
    const/4 v2, 0x1

    :goto_0
    if-ge v2, p5, :cond_2

    .line 90
    add-int v3, p2, v2

    aget v3, p1, v3

    iget-object v4, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Graphics;->getTranslateX()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    add-int v4, p4, v2

    aget v4, p3, v4

    iget-object v5, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Graphics;->getTranslateY()I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 89
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 92
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 93
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 94
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 96
    return-void
.end method

.method public fillTriangle(IIIIIII)V
    .locals 0

    .line 105
    filled-new-array {p1, p3, p5}, [I

    move-result-object p1

    filled-new-array {p2, p4, p6}, [I

    move-result-object p4

    const/4 p5, 0x0

    const/4 p6, 0x3

    const/4 p3, 0x0

    move-object p2, p1

    move-object p1, p0

    invoke-virtual/range {p1 .. p7}, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->fillPolygon([II[IIII)V

    .line 106
    return-void
.end method

.method public getAlphaComponent()I
    .locals 1

    .line 147
    iget v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->argbColor:I

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getNativePixelFormat()I
    .locals 1

    .line 146
    const/16 v0, 0x22b8

    return v0
.end method

.method public getPixels([B[BIIIIIII)V
    .locals 0

    .line 144
    return-void
.end method

.method public getPixels([IIIIIIII)V
    .locals 0

    .line 143
    return-void
.end method

.method public getPixels([SIIIIIII)V
    .locals 0

    .line 145
    return-void
.end method

.method public setARGBColor(I)V
    .locals 1

    .line 36
    iput p1, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->argbColor:I

    .line 37
    iget-object v0, p0, Lcom/nokia/mid/ui/DirectUtils$DirectGraphicsImpl;->g:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    .line 38
    return-void
.end method
