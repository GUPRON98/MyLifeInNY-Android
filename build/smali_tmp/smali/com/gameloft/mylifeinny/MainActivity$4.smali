.class Lcom/gameloft/mylifeinny/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->cheatSetLives(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gameloft/mylifeinny/MainActivity;

.field final synthetic val$lives:I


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

    .line 255
    iput p2, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->val$lives:I

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 259
    :try_start_0
    const-string v0, "f"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 260
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v2, "em"

    invoke-static {v1, v0, v2}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 261
    if-eqz v0, :cond_0

    .line 262
    iget v1, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->val$lives:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 263
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2764\ufe0f Nyawa berhasil diatur ke "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gameloft/mylifeinny/MainActivity$4;->val$lives:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$800(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    :cond_0
    goto :goto_0

    .line 265
    :catchall_0
    move-exception v0

    .line 266
    const-string v1, "MyLifeInNY"

    const-string v2, "Error setting lives"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    :goto_0
    return-void
.end method
