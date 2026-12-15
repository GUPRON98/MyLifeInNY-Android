.class Lcom/gameloft/mylifeinny/MainActivity$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameloft/mylifeinny/MainActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gameloft/mylifeinny/MainActivity$8;

.field final synthetic val$keyCodes:[I


# direct methods
.method constructor <init>(Lcom/gameloft/mylifeinny/MainActivity$8;[I)V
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

    .line 336
    iput-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$8$1;->val$keyCodes:[I

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$8$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 339
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$8$1;->this$1:Lcom/gameloft/mylifeinny/MainActivity$8;

    iget-object p1, p1, Lcom/gameloft/mylifeinny/MainActivity$8;->this$0:Lcom/gameloft/mylifeinny/MainActivity;

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$8$1;->val$keyCodes:[I

    aget p2, v0, p2

    invoke-static {p1, p2}, Lcom/gameloft/mylifeinny/MainActivity;->access$900(Lcom/gameloft/mylifeinny/MainActivity;I)V

    .line 340
    return-void
.end method
