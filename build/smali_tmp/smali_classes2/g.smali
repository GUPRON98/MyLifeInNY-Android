.class final Lg;
.super Ljava/lang/Object;

# interfaces
.implements Ln;


# instance fields
.field a:Lg;

.field private a:S

.field a:[S

.field private b:S


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(SS)Lg;
    .locals 1

    new-instance v0, Lg;

    invoke-direct {v0}, Lg;-><init>()V

    invoke-virtual {v0, p0, p1}, Lg;->a(SS)V

    return-object v0
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    iget-object v0, p0, Lg;->a:[S

    aget-short p1, v0, p1

    if-gez p1, :cond_0

    return-void

    :cond_0
    sget-object v0, La;->d:[Lf;

    aget-object p1, v0, p1

    iget v0, p1, Lf;->a:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    iget-object v0, p1, Lf;->a:Le;

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-short v0, p0, Lg;->a:S

    iget v1, p1, Lf;->h:I

    if-ne v0, v1, :cond_b

    iget-short v0, p0, Lg;->b:S

    iget v1, p1, Lf;->i:I

    if-ne v0, v1, :cond_b

    sget-boolean v0, La;->f:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lf;->L()V

    iget-object v0, p1, Lf;->a:[[Lf;

    if-eqz v0, :cond_b

    :goto_0
    iget-object v0, p1, Lf;->c:[I

    array-length v0, v0

    if-ge v1, v0, :cond_3

    iget-object v0, p1, Lf;->c:[I

    aget v0, v0, v1

    if-ltz v0, :cond_2

    sget-object v0, La;->d:[Lf;

    iget-object v2, p1, Lf;->c:[I

    aget v2, v2, v1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lf;->L()V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    invoke-virtual {p1}, Lf;->K()V

    iget-object v0, p1, Lf;->a:[[Lf;

    if-eqz v0, :cond_6

    :goto_1
    iget-object v0, p1, Lf;->c:[I

    array-length v0, v0

    if-ge v1, v0, :cond_6

    iget-object v0, p1, Lf;->c:[I

    aget v0, v0, v1

    if-ltz v0, :cond_5

    sget-object v0, La;->d:[Lf;

    iget-object v2, p1, Lf;->c:[I

    aget v2, v2, v1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lf;->K()V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    iget-boolean v0, p1, Lf;->q:Z

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Lf;->N()V

    :cond_7
    iget-object v0, p1, Lf;->a:[I

    const/16 v1, 0xd

    aget v0, v0, v1

    const/16 v1, 0x81

    if-ne v0, v1, :cond_8

    sget-object v0, La;->c:Lf;

    if-eqz v0, :cond_8

    invoke-static {p1}, Lf;->k(Lf;)V

    :cond_8
    return-void

    :pswitch_1
    iget-short v0, p0, Lg;->a:S

    iget v1, p1, Lf;->h:I

    if-ne v0, v1, :cond_b

    iget-short v0, p0, Lg;->b:S

    iget v1, p1, Lf;->i:I

    if-ne v0, v1, :cond_b

    sget-boolean v0, La;->f:Z

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lf;->k()V

    return-void

    :cond_9
    invoke-virtual {p1}, Lf;->j()V

    goto :goto_2

    :pswitch_2
    sget-boolean v0, La;->f:Z

    iget-short v1, p0, Lg;->a:S

    if-eqz v0, :cond_a

    iget-short v0, p0, Lg;->b:S

    invoke-virtual {p1, v1, v0}, Lf;->j(II)V

    return-void

    :cond_a
    iget-short v0, p0, Lg;->b:S

    invoke-virtual {p1, v1, v0}, Lf;->i(II)V

    :cond_b
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(SS)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lg;->a:Lg;

    iput-short p1, p0, Lg;->a:S

    iput-short p2, p0, Lg;->b:S

    iget-object p1, p0, Lg;->a:[S

    if-nez p1, :cond_0

    const/16 p1, 0xe

    new-array p1, p1, [S

    iput-object p1, p0, Lg;->a:[S

    :cond_0
    iget-object p1, p0, Lg;->a:[S

    array-length p1, p1

    :goto_0
    const/4 p2, -0x1

    add-int/2addr p1, p2

    if-ltz p1, :cond_1

    iget-object v0, p0, Lg;->a:[S

    aput-short p2, v0, p1

    goto :goto_0

    :cond_1
    return-void
.end method
