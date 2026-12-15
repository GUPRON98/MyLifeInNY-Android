.class Lcom/gameloft/mylifeinny/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->showCheatDialog()V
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

    .line 211
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$3;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 214
    const-string v0, "\ud83d\udcb0 Tambah +50,000 Skor"

    const-string v1, "\ud83d\ude80 Mode Sultan (99 Nyawa + 500,000 Skor)"

    const-string v2, "\u2764\ufe0f Set Nyawa ke 99 (Max Lives)"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 220
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$3;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 221
    const-string v2, "\u26a1 CHEAT ZUMA\'S REVENGE"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 222
    new-instance v2, Lcom/gameloft/mylifeinny/MainActivity$3$1;

    invoke-direct {v2, p0}, Lcom/gameloft/mylifeinny/MainActivity$3$1;-><init>(Lcom/gameloft/mylifeinny/MainActivity$3;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 238
    const-string v0, "Kembali"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 239
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 240
    return-void
.end method
