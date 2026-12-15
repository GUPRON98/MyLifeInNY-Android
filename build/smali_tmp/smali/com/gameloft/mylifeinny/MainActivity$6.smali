.class Lcom/gameloft/mylifeinny/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->cheatSultanMode()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gameloft/mylifeinny/MainActivity;


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$6;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 295
    :try_start_0
    const-string v0, "f"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 296
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$6;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v2, "em"

    invoke-static {v1, v0, v2}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 297
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$6;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v3, "en"

    invoke-static {v2, v0, v3}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 298
    iget-object v3, p0, Lcom/gameloft/mylifeinny/MainActivity$6;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v4, "eo"

    invoke-static {v3, v0, v4}, Lcom/gameloft/mylifeinny/MainActivity;->access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 299
    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/16 v4, 0x63

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 300
    :cond_0
    const v1, 0x7a120

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 301
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 302
    :cond_2
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$6;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v1, "\ud83d\ude80 Mode Sultan: 99 Nyawa & +500,000 Skor!"

    invoke-static {v0, v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$800(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    goto :goto_0

    .line 303
    :catchall_0
    move-exception v0

    .line 304
    const-string v1, "MyLifeInNY"

    const-string v2, "Error sultan mode"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 306
    :goto_0
    return-void
.end method
