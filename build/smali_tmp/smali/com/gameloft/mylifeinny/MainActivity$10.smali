.class Lcom/gameloft/mylifeinny/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->sendKeyToGame(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gameloft/mylifeinny/MainActivity;

.field final synthetic val$c:Ljavax/microedition/lcdui/Canvas;

.field final synthetic val$isDown:Z

.field final synthetic val$keyCode:I


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity;ZLjavax/microedition/lcdui/Canvas;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 436
    iput-boolean p2, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$isDown:Z

    iput-object p3, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$c:Ljavax/microedition/lcdui/Canvas;

    iput p4, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$keyCode:I

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 440
    :try_start_0
    iget-boolean v0, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$isDown:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 443
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$c:Ljavax/microedition/lcdui/Canvas;

    .line 440
    if-eqz v0, :cond_0

    .line 441
    :try_start_1
    iget v0, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$keyCode:I

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Canvas;->dispatchKeyPressed(I)V

    goto :goto_0

    .line 443
    :cond_0
    iget v0, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$keyCode:I

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Canvas;->dispatchKeyReleased(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 447
    :goto_0
    goto :goto_1

    .line 445
    :catchall_0
    move-exception v0

    .line 446
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error dispatching key "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gameloft/mylifeinny/MainActivity$10;->val$keyCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MyLifeInNY"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 448
    :goto_1
    return-void
.end method
