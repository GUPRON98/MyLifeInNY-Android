.class final Lc;
.super Ljava/lang/Object;


# static fields
.field public static a:I

.field public static a:Z

.field public static b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput v0, Lc;->a:I

    sput-boolean v0, Lc;->a:Z

    sput-boolean v0, Lc;->b:Z

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
