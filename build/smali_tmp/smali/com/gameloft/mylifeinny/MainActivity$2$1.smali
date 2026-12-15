.class Lcom/gameloft/mylifeinny/MainActivity$2$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gameloft/mylifeinny/MainActivity$2;


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 173
    const/4 p1, 0x0

    const/4 v0, 0x1

    packed-switch p2, :pswitch_data_0

    .line 202
    return-void

    .line 199
    :pswitch_0
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-virtual {p1}, Lcom/gameloft/mylifeinny/MainActivity;->finish()V

    .line 200
    return-void

    .line 196
    :pswitch_1
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-virtual {p1}, Lcom/gameloft/mylifeinny/MainActivity;->showKeysDialog()V

    .line 197
    return-void

    .line 189
    :pswitch_2
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    add-int/2addr v1, v0

    rem-int/lit8 v1, v1, 0x3

    invoke-static {p2, v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$202(Lcom/gameloft/mylifeinny/MainActivity;I)I

    .line 190
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/gameloft/mylifeinny/MainActivity;->applyOrientation(I)V

    .line 191
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Orientasi: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 192
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v2, v2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v2}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v2

    if-ne v2, v0, :cond_0

    const-string v0, "Portrait (Tegak)"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v0, v0, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v0}, Lcom/gameloft/mylifeinny/MainActivity;->access$200(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Landscape (Mendatar)"

    goto :goto_0

    :cond_1
    const-string v0, "Auto Sensor"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-static {p2, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 193
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 194
    return-void

    .line 178
    :pswitch_3
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$100(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    if-ne v1, v0, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    :goto_1
    invoke-static {p2, v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$102(Lcom/gameloft/mylifeinny/MainActivity;I)I

    .line 179
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const-string v1, "ZUMA_PREFS_V1"

    invoke-virtual {p2, v1, p1}, Lcom/gameloft/mylifeinny/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    .line 180
    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$100(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    const-string v2, "display_mode"

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 181
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {p2}, Lcom/gameloft/mylifeinny/MainActivity;->access$300(Lcom/gameloft/mylifeinny/MainActivity;)Lcom/gameloft/mylifeinny/MainActivity$GameView;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 182
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {p2}, Lcom/gameloft/mylifeinny/MainActivity;->access$300(Lcom/gameloft/mylifeinny/MainActivity;)Lcom/gameloft/mylifeinny/MainActivity$GameView;

    move-result-object p2

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$100(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->setDisplayMode(I)V

    .line 184
    :cond_3
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p2, p2, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    .line 185
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object v1, v1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {v1}, Lcom/gameloft/mylifeinny/MainActivity;->access$100(Lcom/gameloft/mylifeinny/MainActivity;)I

    move-result v1

    if-ne v1, v0, :cond_4

    const-string v0, "Mode Layar Penuh Diaktifkan"

    goto :goto_2

    :cond_4
    const-string v0, "Mode Aspek Asli 480x800 Diaktifkan"

    .line 184
    :goto_2
    invoke-static {p2, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 187
    return-void

    .line 175
    :pswitch_4
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$2$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$2;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$2;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-virtual {p1}, Lcom/gameloft/mylifeinny/MainActivity;->showCheatDialog()V

    .line 176
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
