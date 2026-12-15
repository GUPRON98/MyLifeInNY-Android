.class public abstract Ljavax/microedition/lcdui/Canvas;
.super Ljavax/microedition/lcdui/Displayable;
.source "Canvas.java"


# static fields
.field public static final DOWN:I = 0x6

.field public static final FIRE:I = 0x8

.field public static final GAME_A:I = 0x9

.field public static final GAME_B:I = 0xa

.field public static final GAME_C:I = 0xb

.field public static final GAME_D:I = 0xc

.field public static final KEY_NUM0:I = 0x30

.field public static final KEY_NUM1:I = 0x31

.field public static final KEY_NUM2:I = 0x32

.field public static final KEY_NUM3:I = 0x33

.field public static final KEY_NUM4:I = 0x34

.field public static final KEY_NUM5:I = 0x35

.field public static final KEY_NUM6:I = 0x36

.field public static final KEY_NUM7:I = 0x37

.field public static final KEY_NUM8:I = 0x38

.field public static final KEY_NUM9:I = 0x39

.field public static final KEY_POUND:I = 0x23

.field public static final KEY_STAR:I = 0x2a

.field public static final LEFT:I = 0x2

.field public static final RIGHT:I = 0x5

.field public static final UP:I = 0x1

.field public static volatile backBitmap:Landroid/graphics/Bitmap;

.field public static volatile currentInstance:Ljavax/microedition/lcdui/Canvas;

.field public static volatile displayBitmap:Landroid/graphics/Bitmap;

.field public static displayGraphics:Ljavax/microedition/lcdui/Graphics;

.field public static volatile frameCounter:J

.field public static volatile frontBitmap:Landroid/graphics/Bitmap;

.field public static frontCanvas:Landroid/graphics/Canvas;

.field public static final swapLock:Ljava/lang/Object;

.field public static volatile targetFps:I

.field public static volatile targetFpsDelay:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->swapLock:Ljava/lang/Object;

    .line 36
    const-wide/16 v0, 0x0

    sput-wide v0, Ljavax/microedition/lcdui/Canvas;->frameCounter:J

    .line 39
    const/16 v0, 0x19

    sput v0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    .line 40
    const/16 v0, 0x28

    sput v0, Ljavax/microedition/lcdui/Canvas;->targetFpsDelay:I

    .line 44
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xf0

    const/16 v2, 0x190

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->frontBitmap:Landroid/graphics/Bitmap;

    .line 45
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->backBitmap:Landroid/graphics/Bitmap;

    .line 46
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->frontBitmap:Landroid/graphics/Bitmap;

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->displayBitmap:Landroid/graphics/Bitmap;

    .line 47
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v1, Ljavax/microedition/lcdui/Canvas;->frontBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->frontCanvas:Landroid/graphics/Canvas;

    .line 48
    new-instance v0, Ljavax/microedition/lcdui/Graphics;

    sget-object v1, Ljavax/microedition/lcdui/Canvas;->backBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Ljavax/microedition/lcdui/Graphics;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v0, Ljavax/microedition/lcdui/Canvas;->displayGraphics:Ljavax/microedition/lcdui/Graphics;

    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljavax/microedition/lcdui/Displayable;-><init>()V

    .line 84
    sput-object p0, Ljavax/microedition/lcdui/Canvas;->currentInstance:Ljavax/microedition/lcdui/Canvas;

    .line 85
    return-void
.end method

.method public static cycleFps()I
    .locals 4

    .line 60
    sget v0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    const/16 v1, 0x14

    const/16 v2, 0xf

    if-ne v0, v2, :cond_0

    .line 61
    goto :goto_0

    .line 62
    :cond_0
    sget v0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    const/16 v3, 0x19

    if-ne v0, v1, :cond_1

    .line 63
    const/16 v1, 0x19

    goto :goto_0

    .line 64
    :cond_1
    sget v0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    if-ne v0, v3, :cond_2

    .line 65
    const/16 v1, 0x1e

    goto :goto_0

    .line 67
    :cond_2
    const/16 v1, 0xf

    .line 69
    :goto_0
    invoke-static {v1}, Ljavax/microedition/lcdui/Canvas;->setTargetFps(I)V

    .line 70
    return v1
.end method

.method public static getFpsDescription()Ljava/lang/String;
    .locals 2

    .line 74
    sget v0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    sparse-switch v0, :sswitch_data_0

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " FPS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 78
    :sswitch_0
    const-string v0, "30 FPS (Maksimal Gesit)"

    return-object v0

    .line 77
    :sswitch_1
    const-string v0, "25 FPS (Asli Gameloft)"

    return-object v0

    .line 76
    :sswitch_2
    const-string v0, "20 FPS (Stabil)"

    return-object v0

    .line 75
    :sswitch_3
    const-string v0, "15 FPS (Hemat Baterai)"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xf -> :sswitch_3
        0x14 -> :sswitch_2
        0x19 -> :sswitch_1
        0x1e -> :sswitch_0
    .end sparse-switch
.end method

.method public static setTargetFps(I)V
    .locals 1

    .line 52
    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    const/16 p0, 0xa

    .line 53
    :cond_0
    const/16 v0, 0x1e

    if-le p0, v0, :cond_1

    const/16 p0, 0x1e

    .line 54
    :cond_1
    sput p0, Ljavax/microedition/lcdui/Canvas;->targetFps:I

    .line 55
    const/16 v0, 0x3e8

    div-int/2addr v0, p0

    sput v0, Ljavax/microedition/lcdui/Canvas;->targetFpsDelay:I

    .line 56
    return-void
.end method


# virtual methods
.method public final dispatchKeyPressed(I)V
    .locals 0

    .line 141
    invoke-virtual {p0, p1}, Ljavax/microedition/lcdui/Canvas;->keyPressed(I)V

    .line 142
    return-void
.end method

.method public final dispatchKeyReleased(I)V
    .locals 0

    .line 145
    invoke-virtual {p0, p1}, Ljavax/microedition/lcdui/Canvas;->keyReleased(I)V

    .line 146
    return-void
.end method

.method public final dispatchPointerDragged(II)V
    .locals 0

    .line 161
    invoke-virtual {p0, p1, p2}, Ljavax/microedition/lcdui/Canvas;->pointerDragged(II)V

    .line 162
    return-void
.end method

.method public final dispatchPointerPressed(II)V
    .locals 0

    .line 153
    invoke-virtual {p0, p1, p2}, Ljavax/microedition/lcdui/Canvas;->pointerPressed(II)V

    .line 154
    return-void
.end method

.method public final dispatchPointerReleased(II)V
    .locals 0

    .line 157
    invoke-virtual {p0, p1, p2}, Ljavax/microedition/lcdui/Canvas;->pointerReleased(II)V

    .line 158
    return-void
.end method

.method public getGameAction(I)I
    .locals 0

    .line 165
    packed-switch p1, :pswitch_data_0

    .line 171
    :pswitch_0
    const/4 p1, 0x0

    return p1

    .line 167
    :pswitch_1
    const/4 p1, 0x6

    return p1

    .line 169
    :pswitch_2
    const/4 p1, 0x5

    return p1

    .line 170
    :pswitch_3
    const/16 p1, 0x8

    return p1

    .line 168
    :pswitch_4
    const/4 p1, 0x2

    return p1

    .line 166
    :pswitch_5
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x32
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getHeight()I
    .locals 1

    .line 92
    const/16 v0, 0x190

    return v0
.end method

.method public getKeyCode(I)I
    .locals 0

    .line 176
    packed-switch p1, :pswitch_data_0

    .line 182
    :pswitch_0
    const/4 p1, 0x0

    return p1

    .line 181
    :pswitch_1
    const/16 p1, 0x35

    return p1

    .line 178
    :pswitch_2
    const/16 p1, 0x38

    return p1

    .line 180
    :pswitch_3
    const/16 p1, 0x36

    return p1

    .line 179
    :pswitch_4
    const/16 p1, 0x34

    return p1

    .line 177
    :pswitch_5
    const/16 p1, 0x32

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getKeyName(I)Ljava/lang/String;
    .locals 0

    .line 187
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getWidth()I
    .locals 1

    .line 88
    const/16 v0, 0xf0

    return v0
.end method

.method public hasPointerEvents()Z
    .locals 1

    .line 96
    const/4 v0, 0x1

    return v0
.end method

.method public hasPointerMotionEvents()Z
    .locals 1

    .line 100
    const/4 v0, 0x1

    return v0
.end method

.method protected hideNotify()V
    .locals 0

    .line 133
    return-void
.end method

.method protected keyPressed(I)V
    .locals 0

    .line 136
    return-void
.end method

.method protected keyReleased(I)V
    .locals 0

    .line 137
    return-void
.end method

.method protected keyRepeated(I)V
    .locals 0

    .line 138
    return-void
.end method

.method public abstract paint(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method protected pointerDragged(II)V
    .locals 0

    .line 150
    return-void
.end method

.method protected pointerPressed(II)V
    .locals 0

    .line 148
    return-void
.end method

.method protected pointerReleased(II)V
    .locals 0

    .line 149
    return-void
.end method

.method public repaint()V
    .locals 0

    .line 106
    invoke-virtual {p0}, Ljavax/microedition/lcdui/Canvas;->serviceRepaints()V

    .line 107
    return-void
.end method

.method public repaint(IIII)V
    .locals 0

    .line 110
    invoke-virtual {p0}, Ljavax/microedition/lcdui/Canvas;->serviceRepaints()V

    .line 111
    return-void
.end method

.method public serviceRepaints()V
    .locals 5

    .line 114
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->backBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->displayGraphics:Ljavax/microedition/lcdui/Graphics;

    if-eqz v0, :cond_0

    .line 115
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->displayGraphics:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {p0}, Ljavax/microedition/lcdui/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Ljavax/microedition/lcdui/Canvas;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/lcdui/Graphics;->reset(II)V

    .line 117
    :try_start_0
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->displayGraphics:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Canvas;->paint(Ljavax/microedition/lcdui/Graphics;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    goto :goto_0

    .line 118
    :catchall_0
    move-exception v0

    .line 119
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 123
    :goto_0
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->swapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_1
    sget-object v1, Ljavax/microedition/lcdui/Canvas;->frontCanvas:Landroid/graphics/Canvas;

    sget-object v2, Ljavax/microedition/lcdui/Canvas;->backBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 125
    sget-object v1, Ljavax/microedition/lcdui/Canvas;->frontBitmap:Landroid/graphics/Bitmap;

    sput-object v1, Ljavax/microedition/lcdui/Canvas;->displayBitmap:Landroid/graphics/Bitmap;

    .line 126
    sget-wide v1, Ljavax/microedition/lcdui/Canvas;->frameCounter:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Ljavax/microedition/lcdui/Canvas;->frameCounter:J

    .line 127
    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v1

    .line 129
    :cond_0
    :goto_1
    return-void
.end method

.method public setFullScreenMode(Z)V
    .locals 0

    .line 103
    return-void
.end method

.method protected showNotify()V
    .locals 0

    .line 134
    return-void
.end method
