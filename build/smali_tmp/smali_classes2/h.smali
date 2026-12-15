.class final Lh;
.super Ljava/lang/Object;


# static fields
.field public static a:I

.field public static b:I

.field public static c:I

.field public static d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x320

    sput v0, Lh;->a:I

    const/16 v0, 0x1e0

    sput v0, Lh;->b:I

    const/4 v0, -0x6

    sput v0, Lh;->c:I

    const/4 v0, -0x7

    sput v0, Lh;->d:I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
