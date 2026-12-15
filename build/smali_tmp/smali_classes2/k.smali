.class final Lk;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x3e8

    iput p1, p0, Lk;->a:I

    iput p1, p0, Lk;->b:I

    const/4 p1, 0x1

    iput p1, p0, Lk;->c:I

    iput p1, p0, Lk;->d:I

    const/4 p1, -0x1

    iput p1, p0, Lk;->f:I

    const/16 p1, 0xa

    iput p1, p0, Lk;->e:I

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lk;->a:I

    iput p2, p0, Lk;->b:I

    iput p3, p0, Lk;->c:I

    iput p4, p0, Lk;->d:I

    iput p6, p0, Lk;->f:I

    iput p5, p0, Lk;->e:I

    return-void
.end method


# virtual methods
.method public final a(IIII)V
    .locals 0

    iput p1, p0, Lk;->a:I

    iput p2, p0, Lk;->b:I

    iput p3, p0, Lk;->c:I

    iput p4, p0, Lk;->d:I

    return-void
.end method

.method public final a(II)Z
    .locals 2

    iget v0, p0, Lk;->a:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lk;->a:I

    iget v1, p0, Lk;->c:I

    add-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    iget p1, p0, Lk;->b:I

    if-lt p2, p1, :cond_0

    iget p1, p0, Lk;->b:I

    iget v0, p0, Lk;->d:I

    add-int/2addr p1, v0

    if-gt p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
