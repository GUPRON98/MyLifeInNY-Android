.class Lcom/gameloft/mylifeinny/MainActivity$3$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gameloft/mylifeinny/MainActivity$3;


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 222
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$3$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 225
    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 233
    :pswitch_0
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$3$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$3;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$3;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-static {p1}, Lcom/gameloft/mylifeinny/MainActivity;->access$600(Lcom/gameloft/mylifeinny/MainActivity;)V

    goto :goto_0

    .line 230
    :pswitch_1
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$3$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$3;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$3;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const p2, 0xc350

    invoke-static {p1, p2}, Lcom/gameloft/mylifeinny/MainActivity;->access$500(Lcom/gameloft/mylifeinny/MainActivity;I)V

    .line 231
    goto :goto_0

    .line 227
    :pswitch_2
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$3$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$3;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$3;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    const/16 p2, 0x63

    invoke-static {p1, p2}, Lcom/gameloft/mylifeinny/MainActivity;->access$400(Lcom/gameloft/mylifeinny/MainActivity;I)V

    .line 228
    nop

    .line 236
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
