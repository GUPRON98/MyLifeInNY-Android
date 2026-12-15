.class Lcom/gameloft/mylifeinny/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->showMenuDialog()V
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

    .line 157
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud83d\udcd0 Mode Tampilan: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$100(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v1, "Layar Penuh (Stretch)"

    goto :goto_0

    :cond_0
    const-string v1, "Aspek Asli (480x800)"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udd04 Orientasi Layar: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 163
    iget-object v3, p0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v3}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v3

    if-ne v3, v2, :cond_1

    const-string v2, "Tegak (Portrait)"

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v2}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "Mendatar (Landscape)"

    goto :goto_1

    :cond_2
    const-string v2, "Auto Sensor"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\ud83c\udfae Kirim Tombol Virtual (Softkey / OK)"

    const-string v3, "\ud83d\udeaa Keluar Game"

    const-string v4, "\u26a1 Buka Menu Cheat"

    filled-new-array {v4, v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 168
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 169
    const-string v2, "\ud83d\udc38 PENGATURAN ZUMA\'S REVENGE"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 170
    new-instance v2, Lcom/gameloft/mylifeinny/MainActivity$2$1;

    invoke-direct {v2, p0}, Lcom/gameloft/mylifeinny/MainActivity$2$1;-><init>(Lcom/gameloft/mylifeinny/MainActivity$2;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 204
    const-string v0, "Tutup"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 205
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 206
    return-void
.end method
