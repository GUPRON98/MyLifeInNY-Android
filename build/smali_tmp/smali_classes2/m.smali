.class interface abstract Lm;
.super Ljava/lang/Object;


# static fields
.field public static final a:I

.field public static final a:Z

.field public static final b:I

.field public static final c:I

.field public static final d:I

.field public static final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, La;->aT:I

    sput v0, Lm;->a:I

    sget v0, La;->aU:I

    sput v0, Lm;->b:I

    sget v0, Lm;->a:I

    sput v0, Lm;->c:I

    sget v0, Lm;->b:I

    sput v0, Lm;->d:I

    sget v0, Lm;->c:I

    div-int/lit8 v0, v0, 0x2

    sput v0, Lm;->e:I

    sget v0, Lm;->c:I

    sget v1, La;->aT:I

    if-ne v0, v1, :cond_1

    sget v0, Lm;->d:I

    sget v1, La;->aU:I

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    sput-boolean v0, Lm;->a:Z

    return-void
.end method
