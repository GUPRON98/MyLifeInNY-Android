.class final Ld;
.super Ljava/lang/Object;


# static fields
.field private static a:I

.field private static a:[I

.field private static a:[S

.field private static b:I

.field private static b:[S

.field private static c:I

.field private static c:[S

.field private static d:[S

.field private static e:[S


# instance fields
.field private a:[B

.field private d:I

.field private e:I

.field private f:I

.field private f:[S

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:I

.field private l:I

.field private m:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Ld;->a:[I

    const/16 v0, 0x3e8

    sput v0, Ld;->a:I

    const/16 v0, 0x64

    sput v0, Ld;->b:I

    const/16 v0, 0xa

    sput v0, Ld;->c:I

    return-void

    :array_0
    .array-data 4
        0x0
        -0x1
        0x0
        0x1
        -0x1
        0x0
        0x1
        0x0
        -0x1
        -0x1
        0x1
        -0x1
        -0x1
        0x1
        0x1
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(II)I
    .locals 1

    iget v0, p0, Ld;->h:I

    mul-int p2, p2, v0

    add-int/2addr p2, p1

    return p2
.end method

.method private a(I)V
    .locals 5

    iget v0, p0, Ld;->m:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iput p1, p0, Ld;->m:I

    return-void

    :cond_0
    sget-object v0, Ld;->d:[S

    aget-short v0, v0, p1

    sget-object v2, Ld;->e:[S

    aget-short v2, v2, p1

    add-int/2addr v0, v2

    iget v2, p0, Ld;->m:I

    :goto_0
    if-eq v2, v1, :cond_4

    sget-object v3, Ld;->d:[S

    aget-short v3, v3, v2

    sget-object v4, Ld;->e:[S

    aget-short v4, v4, v2

    add-int/2addr v3, v4

    if-ge v0, v3, :cond_2

    sget-object v0, Ld;->b:[S

    aget-short v0, v0, v2

    if-ne v0, v1, :cond_1

    iput p1, p0, Ld;->m:I

    goto :goto_1

    :cond_1
    sget-object v0, Ld;->b:[S

    aget-short v0, v0, v2

    sget-object v1, Ld;->c:[S

    int-to-short v3, p1

    aput-short v3, v1, v0

    :goto_1
    sget-object v0, Ld;->b:[S

    sget-object v1, Ld;->b:[S

    aget-short v1, v1, v2

    aput-short v1, v0, p1

    sget-object v0, Ld;->c:[S

    int-to-short v1, v2

    aput-short v1, v0, p1

    sget-object v0, Ld;->b:[S

    int-to-short p1, p1

    aput-short p1, v0, v2

    return-void

    :cond_2
    sget-object v3, Ld;->c:[S

    aget-short v3, v3, v2

    if-ne v3, v1, :cond_3

    sget-object v0, Ld;->c:[S

    int-to-short v1, p1

    aput-short v1, v0, v2

    sget-object v0, Ld;->b:[S

    int-to-short v1, v2

    aput-short v1, v0, p1

    return-void

    :cond_3
    sget-object v3, Ld;->c:[S

    aget-short v2, v3, v2

    goto :goto_0

    :cond_4
    return-void
.end method

.method private b(I)V
    .locals 4

    if-ltz p1, :cond_4

    sget-object v0, Ld;->c:[S

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Ld;->c:[S

    aget-short v0, v0, p1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    sget-object v0, Ld;->c:[S

    aget-short v0, v0, p1

    sget-object v2, Ld;->b:[S

    sget-object v3, Ld;->b:[S

    aget-short v3, v3, p1

    aput-short v3, v2, v0

    :cond_1
    iget v0, p0, Ld;->m:I

    if-ne v0, p1, :cond_2

    sget-object v0, Ld;->c:[S

    aget-short v0, v0, p1

    iput v0, p0, Ld;->m:I

    goto :goto_0

    :cond_2
    sget-object v0, Ld;->b:[S

    aget-short v0, v0, p1

    if-eq v0, v1, :cond_3

    sget-object v0, Ld;->b:[S

    aget-short v0, v0, p1

    sget-object v2, Ld;->c:[S

    sget-object v3, Ld;->c:[S

    aget-short v3, v3, p1

    aput-short v3, v2, v0

    :cond_3
    :goto_0
    sget-object v0, Ld;->b:[S

    aput-short v1, v0, p1

    sget-object v0, Ld;->c:[S

    aput-short v1, v0, p1

    :cond_4
    :goto_1
    return-void
.end method

.method private c(I)V
    .locals 2

    new-array p1, p1, [S

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ld;->f:[S

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Ld;->f:[S

    aget-short v1, v1, v0

    aput-short v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Ld;->f:[S

    iput-object p1, p0, Ld;->f:[S

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Ld;->l:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final a(I)I
    .locals 1

    iget-object v0, p0, Ld;->f:[S

    array-length v0, v0

    if-lt p1, v0, :cond_0

    sget v0, Ld;->c:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Ld;->c(I)V

    :cond_0
    iget-object v0, p0, Ld;->f:[S

    aget-short p1, v0, p1

    iget v0, p0, Ld;->h:I

    rem-int/2addr p1, v0

    return p1
.end method

.method public final a(II)V
    .locals 2

    iget-object v0, p0, Ld;->f:[S

    array-length v0, v0

    if-lt p1, v0, :cond_0

    sget v0, Ld;->c:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Ld;->c(I)V

    :cond_0
    iget-object v0, p0, Ld;->f:[S

    invoke-virtual {p0, p1}, Ld;->b(I)I

    move-result v1

    invoke-direct {p0, p2, v1}, Ld;->a(II)I

    move-result p2

    int-to-short p2, p2

    aput-short p2, v0, p1

    return-void
.end method

.method public final a(IIIII)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    sget v5, Ld;->a:I

    const/4 v6, -0x1

    if-ge v4, v5, :cond_0

    sget-object v5, Ld;->a:[S

    aput-short v6, v5, v4

    sget-object v5, Ld;->b:[S

    aput-short v6, v5, v4

    sget-object v5, Ld;->c:[S

    aput-short v6, v5, v4

    sget-object v5, Ld;->d:[S

    aput-short v3, v5, v4

    sget-object v5, Ld;->e:[S

    aput-short v3, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput v6, v0, Ld;->m:I

    const/4 v4, 0x0

    :goto_1
    iget-object v5, v0, Ld;->f:[S

    array-length v5, v5

    if-ge v4, v5, :cond_1

    iget-object v5, v0, Ld;->f:[S

    aput-short v3, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-direct/range {p0 .. p2}, Ld;->a(II)I

    move-result v4

    move v5, v4

    move/from16 v4, p3

    :cond_2
    :goto_2
    const/4 v7, 0x1

    if-eq v5, v6, :cond_12

    invoke-direct {v0, v5}, Ld;->b(I)V

    sget-object v8, Ld;->d:[S

    aput-short v6, v8, v5

    sget-object v8, Ld;->e:[S

    aput-short v6, v8, v5

    iget v8, v0, Ld;->h:I

    rem-int v8, v5, v8

    iget v9, v0, Ld;->h:I

    div-int v9, v5, v9

    if-ne v8, v1, :cond_3

    if-eq v9, v2, :cond_12

    :cond_3
    const/4 v10, 0x0

    :goto_3
    iget v11, v0, Ld;->g:I

    if-ge v10, v11, :cond_e

    sget-object v11, Ld;->a:[I

    shl-int/lit8 v12, v10, 0x1

    aget v11, v11, v12

    sget-object v13, Ld;->a:[I

    add-int/2addr v12, v7

    aget v12, v13, v12

    if-eqz v11, :cond_4

    if-eqz v12, :cond_4

    iget v13, v0, Ld;->e:I

    goto :goto_4

    :cond_4
    iget v13, v0, Ld;->d:I

    :goto_4
    add-int/2addr v11, v8

    add-int/2addr v12, v9

    if-ltz v11, :cond_c

    iget v14, v0, Ld;->h:I

    if-ge v11, v14, :cond_c

    if-ltz v12, :cond_c

    iget v14, v0, Ld;->i:I

    if-ge v12, v14, :cond_c

    const/4 v14, 0x4

    if-lt v10, v14, :cond_8

    if-ne v10, v14, :cond_5

    iget-object v14, v0, Ld;->a:[B

    add-int/lit8 v15, v5, -0x1

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-nez v14, :cond_c

    iget-object v14, v0, Ld;->a:[B

    iget v15, v0, Ld;->h:I

    sub-int v15, v5, v15

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-eqz v14, :cond_8

    goto/16 :goto_8

    :cond_5
    const/4 v14, 0x5

    if-ne v10, v14, :cond_6

    iget-object v14, v0, Ld;->a:[B

    add-int/lit8 v15, v5, 0x1

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-nez v14, :cond_c

    iget-object v14, v0, Ld;->a:[B

    iget v15, v0, Ld;->h:I

    sub-int v15, v5, v15

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-eqz v14, :cond_8

    goto/16 :goto_8

    :cond_6
    const/4 v14, 0x6

    if-ne v10, v14, :cond_7

    iget-object v14, v0, Ld;->a:[B

    add-int/lit8 v15, v5, -0x1

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-nez v14, :cond_c

    iget-object v14, v0, Ld;->a:[B

    iget v15, v0, Ld;->h:I

    add-int/2addr v15, v5

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-eqz v14, :cond_8

    goto/16 :goto_8

    :cond_7
    const/4 v14, 0x7

    if-ne v10, v14, :cond_8

    iget-object v14, v0, Ld;->a:[B

    add-int/lit8 v15, v5, 0x1

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-nez v14, :cond_c

    iget-object v14, v0, Ld;->a:[B

    iget v15, v0, Ld;->h:I

    add-int/2addr v15, v5

    aget-byte v14, v14, v15

    iget v15, v0, Ld;->j:I

    and-int/2addr v14, v15

    if-nez v14, :cond_c

    :cond_8
    invoke-direct {v0, v11, v12}, Ld;->a(II)I

    move-result v14

    iget-object v15, v0, Ld;->a:[B

    invoke-direct {v0, v11, v12}, Ld;->a(II)I

    move-result v16

    aget-byte v15, v15, v16

    const/16 p1, 0x1

    iget v7, v0, Ld;->j:I

    and-int/2addr v7, v15

    if-nez v7, :cond_d

    iget v7, v0, Ld;->k:I

    and-int/2addr v7, v15

    sget-object v15, Ld;->d:[S

    aget-short v15, v15, v14

    if-eq v15, v6, :cond_d

    if-ne v4, v10, :cond_9

    const/4 v15, 0x0

    goto :goto_5

    :cond_9
    iget v15, v0, Ld;->f:I

    :goto_5
    sget-object v16, Ld;->d:[S

    aget-short v16, v16, v5

    add-int v16, v16, v13

    add-int v16, v16, v15

    add-int v7, v16, v7

    sub-int/2addr v11, v1

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    sub-int/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    iget v13, v0, Ld;->e:I

    if-le v11, v12, :cond_a

    mul-int v13, v13, v12

    iget v15, v0, Ld;->d:I

    sub-int/2addr v11, v12

    mul-int v15, v15, v11

    goto :goto_6

    :cond_a
    mul-int v13, v13, v11

    iget v15, v0, Ld;->d:I

    sub-int/2addr v12, v11

    mul-int v15, v15, v12

    :goto_6
    add-int/2addr v13, v15

    sget-object v11, Ld;->b:[S

    aget-short v11, v11, v14

    if-ne v11, v6, :cond_b

    sget-object v11, Ld;->c:[S

    aget-short v11, v11, v14

    if-ne v11, v6, :cond_b

    iget v11, v0, Ld;->m:I

    if-eq v11, v14, :cond_b

    sget-object v11, Ld;->a:[S

    int-to-short v12, v5

    aput-short v12, v11, v14

    sget-object v11, Ld;->d:[S

    int-to-short v7, v7

    aput-short v7, v11, v14

    sget-object v7, Ld;->e:[S

    int-to-short v11, v13

    aput-short v11, v7, v14

    goto :goto_7

    :cond_b
    sget-object v11, Ld;->d:[S

    aget-short v11, v11, v14

    if-le v11, v7, :cond_d

    sget-object v11, Ld;->a:[S

    int-to-short v12, v5

    aput-short v12, v11, v14

    sget-object v11, Ld;->d:[S

    int-to-short v7, v7

    aput-short v7, v11, v14

    invoke-direct {v0, v14}, Ld;->b(I)V

    :goto_7
    invoke-direct {v0, v14}, Ld;->a(I)V

    goto :goto_9

    :cond_c
    :goto_8
    const/16 p1, 0x1

    :cond_d
    :goto_9
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x1

    goto/16 :goto_3

    :cond_e
    const/16 p1, 0x1

    iget v5, v0, Ld;->m:I

    if-eq v5, v6, :cond_2

    sget-object v4, Ld;->a:[S

    aget-short v4, v4, v5

    iget v7, v0, Ld;->h:I

    rem-int v7, v5, v7

    iget v8, v0, Ld;->h:I

    rem-int v8, v4, v8

    iget v9, v0, Ld;->h:I

    if-eq v7, v8, :cond_10

    rem-int v7, v5, v9

    iget v8, v0, Ld;->h:I

    rem-int/2addr v4, v8

    if-le v7, v4, :cond_f

    const/4 v4, 0x3

    goto/16 :goto_2

    :cond_f
    const/4 v4, 0x2

    goto/16 :goto_2

    :cond_10
    div-int v7, v5, v9

    iget v8, v0, Ld;->h:I

    div-int/2addr v4, v8

    if-le v7, v4, :cond_11

    const/4 v4, 0x1

    goto/16 :goto_2

    :cond_11
    const/4 v4, 0x0

    goto/16 :goto_2

    :cond_12
    const/16 p1, 0x1

    if-ne v5, v6, :cond_13

    iput v6, v0, Ld;->l:I

    return-void

    :cond_13
    iput v3, v0, Ld;->l:I

    :goto_a
    if-eq v5, v6, :cond_15

    iget-object v1, v0, Ld;->f:[S

    array-length v1, v1

    iget v2, v0, Ld;->l:I

    if-gt v1, v2, :cond_14

    iget v1, v0, Ld;->l:I

    sget v2, Ld;->c:I

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ld;->c(I)V

    :cond_14
    iget-object v1, v0, Ld;->f:[S

    iget v2, v0, Ld;->l:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Ld;->l:I

    int-to-short v3, v5

    aput-short v3, v1, v2

    sget-object v1, Ld;->a:[S

    aget-short v5, v1, v5

    goto :goto_a

    :cond_15
    iget v1, v0, Ld;->l:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Ld;->l:I

    return-void
.end method

.method public final a(II[BIIIIII)V
    .locals 0

    mul-int p4, p1, p2

    sput p4, Ld;->a:I

    iput p1, p0, Ld;->h:I

    iput p2, p0, Ld;->i:I

    iput-object p3, p0, Ld;->a:[B

    const/4 p1, 0x7

    iput p1, p0, Ld;->j:I

    const/4 p1, 0x0

    iput p1, p0, Ld;->k:I

    const/16 p2, 0xa

    iput p2, p0, Ld;->d:I

    iput p2, p0, Ld;->e:I

    iput p1, p0, Ld;->f:I

    const/16 p1, 0x8

    iput p1, p0, Ld;->g:I

    sget p1, Ld;->a:I

    new-array p1, p1, [S

    sput-object p1, Ld;->a:[S

    sget p1, Ld;->a:I

    new-array p1, p1, [S

    sput-object p1, Ld;->b:[S

    sget p1, Ld;->a:I

    new-array p1, p1, [S

    sput-object p1, Ld;->c:[S

    sget p1, Ld;->a:I

    new-array p1, p1, [S

    sput-object p1, Ld;->d:[S

    sget p1, Ld;->a:I

    new-array p1, p1, [S

    sput-object p1, Ld;->e:[S

    const/4 p1, -0x1

    iput p1, p0, Ld;->m:I

    sget p2, Ld;->b:I

    new-array p2, p2, [S

    iput-object p2, p0, Ld;->f:[S

    iput p1, p0, Ld;->l:I

    return-void
.end method

.method public final b(I)I
    .locals 1

    iget-object v0, p0, Ld;->f:[S

    array-length v0, v0

    if-lt p1, v0, :cond_0

    sget v0, Ld;->c:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Ld;->c(I)V

    :cond_0
    iget-object v0, p0, Ld;->f:[S

    aget-short p1, v0, p1

    iget v0, p0, Ld;->h:I

    div-int/2addr p1, v0

    return p1
.end method

.method public final b(II)V
    .locals 2

    iget-object v0, p0, Ld;->f:[S

    array-length v0, v0

    if-lt p1, v0, :cond_0

    sget v0, Ld;->c:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Ld;->c(I)V

    :cond_0
    iget-object v0, p0, Ld;->f:[S

    invoke-virtual {p0, p1}, Ld;->a(I)I

    move-result v1

    invoke-direct {p0, v1, p2}, Ld;->a(II)I

    move-result p2

    int-to-short p2, p2

    aput-short p2, v0, p1

    return-void
.end method
