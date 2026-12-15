.class Lcom/gameloft/mylifeinny/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity;->showKeysDialog()V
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

    .line 320
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$8;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 323
    const-string v5, "\u2b05 Kiri (Key 4)"

    const-string v6, "\u27a1 Kanan (Key 6)"

    const-string v0, "\u25c0 Softkey Kiri (LSK / Menu)"

    const-string v1, "\u25b6 Softkey Kanan (RSK / Kembali)"

    const-string v2, "\u23fa OK / Tembak (Fire / Key 5)"

    const-string v3, "\u2b06 Atas (Key 2)"

    const-string v4, "\u2b07 Bawah (Key 8)"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 332
    const/4 v1, 0x7

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    .line 334
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/gameloft/mylifeinny/MainActivity$8;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const/4 v4, 0x4

    invoke-direct {v2, v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 335
    const-string v3, "\ud83c\udfae TOMBOL VIRTUAL"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 336
    new-instance v3, Lcom/gameloft/mylifeinny/MainActivity$8$1;

    invoke-direct {v3, p0, v1}, Lcom/gameloft/mylifeinny/MainActivity$8$1;-><init>(Lcom/gameloft/mylifeinny/MainActivity$8;[I)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 342
    const-string v0, "Kembali"

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 343
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 344
    return-void

    nop

    :array_0
    .array-data 4
        -0x6
        -0x7
        0x35
        0x32
        0x38
        0x34
        0x36
    .end array-data
.end method
