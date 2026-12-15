.class Lcom/gameloft/mylifeinny/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->tapKey(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gameloft/mylifeinny/MainActivity;

.field final synthetic val$keyCode:I


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 349
    iput p2, p0, Lcom/gameloft/mylifeinny/MainActivity$9;->val$keyCode:I

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$9;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 352
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->currentInstance:Ljavax/microedition/lcdui/Canvas;

    .line 353
    if-eqz v0, :cond_0

    .line 355
    :try_start_0
    iget v1, p0, Lcom/gameloft/mylifeinny/MainActivity$9;->val$keyCode:I

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Canvas;->dispatchKeyPressed(I)V

    .line 356
    const-wide/16 v1, 0x50

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 357
    iget v1, p0, Lcom/gameloft/mylifeinny/MainActivity$9;->val$keyCode:I

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Canvas;->dispatchKeyReleased(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    goto :goto_0

    .line 358
    :catchall_0
    move-exception v0

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error tapping key "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gameloft/mylifeinny/MainActivity$9;->val$keyCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MyLifeInNY"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    :cond_0
    :goto_0
    return-void
.end method
