.class Lcom/gameloft/mylifeinny/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->cheatAddScore(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gameloft/mylifeinny/MainActivity;

.field final synthetic val$amount:I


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

    .line 273
    iput p2, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->val$amount:I

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 277
    :try_start_0
    const-string v0, "f"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 278
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v2, "en"

    invoke-static {v1, v0, v2}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 279
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v3, "eo"

    invoke-static {v2, v0, v3}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 280
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    iget v4, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->val$amount:I

    add-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 281
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    iget v3, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->val$amount:I

    add-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 282
    :cond_1
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udcb0 Skor +"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gameloft/mylifeinny/MainActivity$5;->val$amount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ditambahkan!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$800(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    goto :goto_0

    .line 283
    :catchall_0
    move-exception v0

    .line 284
    const-string v1, "MyLifeInNY"

    const-string v2, "Error adding score"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 286
    :goto_0
    return-void
.end method
