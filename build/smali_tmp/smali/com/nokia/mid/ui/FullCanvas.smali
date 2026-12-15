.class public abstract Lcom/nokia/mid/ui/FullCanvas;
.super Ljavax/microedition/lcdui/Canvas;
.source "FullCanvas.java"


# static fields
.field public static final KEY_DOWN_ARROW:I = -0x2

.field public static final KEY_END:I = -0xb

.field public static final KEY_LEFT_ARROW:I = -0x3

.field public static final KEY_RIGHT_ARROW:I = -0x4

.field public static final KEY_SEND:I = -0xa

.field public static final KEY_SOFTKEY1:I = -0x6

.field public static final KEY_SOFTKEY2:I = -0x7

.field public static final KEY_SOFTKEY3:I = -0x5

.field public static final KEY_UP_ARROW:I = -0x1


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljavax/microedition/lcdui/Canvas;-><init>()V

    .line 18
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/mid/ui/FullCanvas;->setFullScreenMode(Z)V

    .line 19
    return-void
.end method
