.class final Lj;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static a:Lj;

.field private static a:Ljava/lang/Thread;

.field private static a:[I

.field private static a:[Le;

.field private static a:[Ljavax/microedition/media/Player;

.field private static a:[S

.field private static a:[[B

.field static a:[[I

.field static a:[[Ljavax/microedition/lcdui/Graphics;

.field static a:[[Ljavax/microedition/lcdui/Image;

.field private static a:[[[B

.field private static a:[[[I

.field private static b:Z

.field private static b:[I

.field private static b:[S

.field private static c:Z

.field private static c:[I

.field private static d:Z

.field private static d:[I

.field private static e:Z

.field private static e:[I

.field public static f:I

.field private static f:[I

.field private static g:[I

.field private static h:[I

.field private static i:[I

.field private static j:[I

.field private static k:[I

.field private static l:I

.field private static final m:I

.field private static n:I

.field private static o:I

.field private static p:I

.field private static q:I

.field private static r:I

.field private static s:I

.field private static final t:I

.field private static u:I


# instance fields
.field a:I

.field a:Le;

.field private a:Z

.field b:I

.field c:I

.field d:I

.field e:I

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x28

    sput v0, Lj;->l:I

    const/4 v0, -0x1

    sput v0, Lj;->f:I

    const/4 v1, 0x1

    sput v1, Lj;->m:I

    const/4 v1, 0x0

    sput-boolean v1, Lj;->c:Z

    const/16 v2, 0x10

    new-array v2, v2, [S

    fill-array-data v2, :array_0

    sput-object v2, Lj;->a:[S

    const/16 v2, 0x59

    new-array v2, v2, [S

    fill-array-data v2, :array_1

    sput-object v2, Lj;->b:[S

    sput-boolean v1, Lj;->e:Z

    const/4 v2, 0x4

    sput v2, Lj;->p:I

    sput v0, Lj;->q:I

    sput v0, Lj;->r:I

    sput v1, Lj;->s:I

    const/16 v0, 0x14

    sput v0, Lj;->t:I

    return-void

    nop

    :array_0
    .array-data 2
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        0x2s
        0x4s
        0x6s
        0x8s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        0x2s
        0x4s
        0x6s
        0x8s
    .end array-data

    :array_1
    .array-data 2
        0x7s
        0x8s
        0x9s
        0xas
        0xbs
        0xcs
        0xds
        0xes
        0x10s
        0x11s
        0x13s
        0x15s
        0x17s
        0x19s
        0x1cs
        0x1fs
        0x22s
        0x25s
        0x29s
        0x2ds
        0x32s
        0x37s
        0x3cs
        0x42s
        0x49s
        0x50s
        0x58s
        0x61s
        0x6bs
        0x76s
        0x82s
        0x8fs
        0x9ds
        0xads
        0xbes
        0xd1s
        0xe6s
        0xfds
        0x117s
        0x133s
        0x151s
        0x173s
        0x198s
        0x1c1s
        0x1ees
        0x220s
        0x256s
        0x292s
        0x2d4s
        0x31cs
        0x36cs
        0x3c3s
        0x424s
        0x48es
        0x502s
        0x583s
        0x610s
        0x6abs
        0x756s
        0x812s
        0x8e0s
        0x9c3s
        0xabds
        0xbd0s
        0xcffs
        0xe4cs
        0xfbas
        0x114cs
        0x1307s
        0x14ees
        0x1706s
        0x1954s
        0x1bdcs
        0x1ea5s
        0x21b6s
        0x2515s
        0x28cas
        0x2cdfs
        0x315bs
        0x364bs
        0x3bb9s
        0x41b2s
        0x4844s
        0x4f7es
        0x5771s
        0x602fs
        0x69ces
        0x7462s
        0x7fffs
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lj;->a()V

    return-void
.end method

.method constructor <init>(Le;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lj;->a()V

    const/4 p2, 0x0

    iput p2, p0, Lj;->a:I

    iput p2, p0, Lj;->b:I

    invoke-virtual {p0, p1}, Lj;->a(Le;)V

    return-void
.end method

.method static a(I)I
    .locals 2

    sget-boolean v0, Lj;->b:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lj;->b:[I

    if-eqz v0, :cond_1

    sget-object v0, Lj;->b:[I

    aget p0, v0, p0

    return p0

    :cond_1
    return v1
.end method

.method private static final a(II)I
    .locals 2

    sget-object v0, Lj;->a:[[I

    aget-object v0, v0, p0

    const/16 v1, 0xf

    aget v0, v0, v1

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    sget-object v0, Lj;->a:[[I

    aget-object p0, v0, p0

    const/4 v0, 0x6

    aget p0, p0, v0

    sget-object v0, Lj;->k:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    sub-int/2addr p0, v0

    sub-int/2addr p0, p1

    return p0

    :cond_0
    return p1
.end method

.method private static a(IIIZ)I
    .locals 0

    if-eqz p3, :cond_0

    sget-object p3, Lj;->a:[[[B

    aget-object p0, p3, p0

    aget-object p0, p0, p1

    shl-int/lit8 p1, p2, 0x1

    invoke-static {p0, p1}, La;->a([BI)S

    move-result p0

    const p1, 0xffff

    and-int/2addr p0, p1

    return p0

    :cond_0
    sget-object p3, Lj;->a:[[[B

    aget-object p0, p3, p0

    aget-object p0, p0, p1

    aget-byte p0, p0, p2

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static final a(III)V
    .locals 5

    sget-object p0, Lj;->a:[[I

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const/16 v1, 0xd

    aput p1, p0, v1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    invoke-static {v0, p2}, Lj;->a(II)I

    move-result p1

    const/16 p2, 0xe

    aput p1, p0, p2

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/16 p1, 0xf

    aget p0, p0, p1

    and-int/lit8 p0, p0, 0x10

    const/4 v2, 0x1

    if-eqz p0, :cond_1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, v1

    if-gez p0, :cond_0

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aput v0, p0, v1

    goto :goto_0

    :cond_0
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, v1

    sget-object v3, Lj;->k:[I

    aget v3, v3, v0

    add-int/2addr p0, v3

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, v0

    const/4 v4, 0x5

    aget v3, v3, v4

    if-lt p0, v3, :cond_1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, v0

    aget v3, v3, v4

    sget-object v4, Lj;->k:[I

    aget v4, v4, v0

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    aput v3, p0, v1

    :cond_1
    :goto_0
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, p1

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_3

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, p2

    if-gez p0, :cond_2

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aput v0, p0, p2

    return-void

    :cond_2
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, p2

    sget-object p1, Lj;->k:[I

    aget p1, p1, v2

    add-int/2addr p0, p1

    sget-object p1, Lj;->a:[[I

    aget-object p1, p1, v0

    const/4 v1, 0x6

    aget p1, p1, v1

    if-lt p0, p1, :cond_3

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    sget-object p1, Lj;->a:[[I

    aget-object p1, p1, v0

    aget p1, p1, v1

    sget-object v0, Lj;->k:[I

    aget v0, v0, v2

    sub-int/2addr p1, v0

    sub-int/2addr p1, v2

    aput p1, p0, p2

    :cond_3
    return-void
.end method

.method static a(IIIII)V
    .locals 6

    if-gez p1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    const/16 v4, 0x64

    move v0, p0

    move v2, p1

    move v5, p2

    move v3, p4

    invoke-static/range {v0 .. v5}, Lj;->c(IIIIII)V

    return-void
.end method

.method static a(IIIIII)V
    .locals 3

    sget-boolean p0, Lj;->e:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-boolean p0, Lj;->e:Z

    const/4 p1, 0x2

    const/4 p2, 0x0

    if-eqz p0, :cond_1

    sget-object p0, Lj;->a:[[I

    const/16 v0, 0x12

    new-array v0, v0, [I

    aput-object v0, p0, p2

    sget-object p0, Lj;->a:[[[B

    if-eqz p0, :cond_1

    sget-object p0, Lj;->a:[[[B

    new-array v0, p1, [[B

    aput-object v0, p0, p2

    sget-object p0, Lj;->a:[Le;

    const/4 v0, 0x0

    aput-object v0, p0, p2

    :cond_1
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/16 v0, 0x20

    aput v0, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/4 p1, 0x3

    aput v0, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/4 p1, 0x4

    aput p5, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    sget-object p5, Lj;->k:[I

    aget p5, p5, p2

    add-int/2addr p5, v0

    const/4 v1, 0x7

    aput p5, p0, v1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    sget-object p5, Lj;->k:[I

    const/4 v2, 0x1

    aget p5, p5, v2

    add-int/2addr p5, v0

    const/16 v0, 0x8

    aput p5, p0, v0

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    aget p0, p0, v1

    if-ge p0, p3, :cond_2

    goto :goto_0

    :cond_2
    move p3, p0

    :goto_0
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    aget p0, p0, v0

    if-ge p0, p4, :cond_3

    goto :goto_1

    :cond_3
    move p4, p0

    :goto_1
    sget-object p0, Lj;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object p0, p0, p2

    invoke-static {p4, p3}, Ljavax/microedition/lcdui/Image;->createImage(II)Ljavax/microedition/lcdui/Image;

    move-result-object p3

    aput-object p3, p0, p2

    sget-object p0, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object p0, p0, p2

    sget-object p3, Lj;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object p3, p3, p2

    aget-object p3, p3, p2

    invoke-virtual {p3}, Ljavax/microedition/lcdui/Image;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object p3

    aput-object p3, p0, p2

    const/16 p0, 0x40

    invoke-static {p2, p0, v2}, Lj;->a(IIZ)V

    const/16 p0, 0x80

    invoke-static {p2, p0, v2}, Lj;->a(IIZ)V

    invoke-static {p2, p1, v2}, Lj;->a(IIZ)V

    const/16 p0, 0x100

    invoke-static {p2, p0, v2}, Lj;->a(IIZ)V

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/16 p1, 0x9

    aput v2, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/16 p1, 0xa

    aput p2, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/4 p1, 0x5

    aput p2, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/4 p1, 0x6

    aput p2, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    aput v2, p0, p2

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    aput v2, p0, v2

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/16 p1, 0xd

    aput p2, p0, p1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, p2

    const/16 p1, 0xe

    aput p2, p0, p1

    return-void
.end method

.method private static final a(IIZ)V
    .locals 1

    sget-object p2, Lj;->a:[[I

    aget-object p0, p2, p0

    const/16 p2, 0xf

    aget v0, p0, p2

    or-int/2addr p1, v0

    aput p1, p0, p2

    return-void
.end method

.method static a(ILe;IIII)V
    .locals 36

    sget v0, Lj;->u:I

    if-eqz v0, :cond_12

    sget-object v0, Lj;->a:[[I

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual/range {p1 .. p2}, Le;->e(I)I

    move-result v2

    invoke-virtual/range {p1 .. p2}, Le;->f(I)I

    move-result v3

    invoke-virtual/range {p1 .. p2}, Le;->c(I)I

    move-result v4

    invoke-virtual/range {p1 .. p2}, Le;->d(I)I

    move-result v5

    and-int/lit8 v6, p5, 0x1

    if-eqz v6, :cond_0

    neg-int v2, v2

    sub-int/2addr v2, v4

    :cond_0
    and-int/lit8 v6, p5, 0x2

    if-eqz v6, :cond_1

    neg-int v3, v3

    sub-int/2addr v3, v5

    :cond_1
    and-int/lit8 v6, p5, 0x4

    if-eqz v6, :cond_2

    neg-int v3, v3

    sub-int/2addr v3, v5

    move v6, v3

    move v3, v2

    move v2, v6

    move v6, v5

    move v5, v4

    move v4, v6

    :cond_2
    move/from16 v6, p4

    invoke-static {v1, v6}, Lj;->a(II)I

    move-result v6

    const/16 v7, 0xd

    aget v7, v0, v7

    const/16 v8, 0xe

    aget v8, v0, v8

    sget-object v9, Lj;->a:[[I

    aget-object v9, v9, v1

    const/16 v10, 0xf

    aget v9, v9, v10

    and-int/lit16 v9, v9, 0x100

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v9, :cond_3

    aget v9, v0, v12

    aget v13, v0, v11

    goto :goto_0

    :cond_3
    sget-object v9, Lj;->k:[I

    aget v9, v9, v12

    sget-object v13, Lj;->k:[I

    const/4 v14, 0x5

    aget v13, v13, v14

    :goto_0
    rem-int v14, v7, v9

    rem-int v15, v8, v13

    if-gez v14, :cond_4

    add-int/2addr v14, v9

    :cond_4
    if-gez v15, :cond_5

    add-int/2addr v15, v13

    :cond_5
    sub-int/2addr v7, v14

    sub-int/2addr v8, v15

    sub-int v9, p3, v7

    sub-int/2addr v6, v8

    sget-object v13, Lj;->a:[[I

    aget-object v13, v13, v1

    aget v13, v13, v10

    and-int/lit16 v13, v13, 0x111

    const/4 v14, 0x7

    if-eqz v13, :cond_6

    if-gez v7, :cond_6

    aget v13, v0, v14

    aget v15, v0, v14

    rem-int/2addr v7, v15

    add-int/2addr v7, v13

    :cond_6
    sget-object v13, Lj;->a:[[I

    aget-object v13, v13, v1

    aget v10, v13, v10

    and-int/lit16 v10, v10, 0x122

    const/16 v13, 0x8

    if-eqz v10, :cond_7

    if-gez v8, :cond_7

    aget v10, v0, v13

    aget v15, v0, v13

    rem-int/2addr v8, v15

    add-int/2addr v8, v10

    :cond_7
    aget v10, v0, v14

    rem-int/2addr v7, v10

    aget v10, v0, v13

    rem-int/2addr v8, v10

    aget v10, v0, v14

    sub-int/2addr v10, v7

    aget v15, v0, v13

    sub-int/2addr v15, v8

    sget-object v16, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object v16, v16, v1

    const/16 p0, 0x3

    aget-object v11, v16, v1

    sget-object v16, Lj;->a:[[I

    aget-object v16, v16, v1

    aget v16, v16, v13

    sput v16, Le;->h:I

    const/16 p4, 0x2

    invoke-static {v11}, La;->a(Ljavax/microedition/lcdui/Graphics;)I

    move-result v12

    const/16 p3, 0x8

    invoke-static {v11}, La;->b(Ljavax/microedition/lcdui/Graphics;)I

    move-result v13

    const/16 v16, 0x7

    invoke-static {v11}, La;->c(Ljavax/microedition/lcdui/Graphics;)I

    move-result v14

    const/16 v25, 0x0

    invoke-static {v11}, La;->d(Ljavax/microedition/lcdui/Graphics;)I

    move-result v1

    sget v17, Lj;->u:I

    :goto_1
    add-int/lit8 v26, v17, -0x1

    if-ltz v26, :cond_11

    sget-object v17, Lj;->a:[[[I

    aget-object v17, v17, v25

    aget-object v27, v17, v26

    aget v17, v27, v25

    sub-int v17, v17, v7

    move-object/from16 v28, v0

    aget v0, v27, v25

    if-ge v0, v7, :cond_8

    aget v0, v28, v16

    add-int v17, v17, v0

    :cond_8
    move/from16 v0, v17

    aget v17, v27, p4

    move/from16 v29, v2

    add-int v2, v0, v17

    move/from16 v30, v3

    add-int v3, v9, v29

    if-ge v3, v2, :cond_e

    add-int v2, v3, v4

    if-lt v2, v0, :cond_e

    const/4 v0, 0x1

    aget v17, v27, v0

    sub-int v17, v17, v8

    const/16 v31, 0x1

    aget v0, v27, v31

    if-ge v0, v8, :cond_9

    aget v0, v28, p3

    add-int v17, v17, v0

    :cond_9
    move/from16 v0, v17

    aget v17, v27, p0

    move/from16 v32, v4

    add-int v4, v0, v17

    move/from16 v33, v5

    add-int v5, v6, v30

    if-ge v5, v4, :cond_f

    add-int v4, v5, v33

    if-lt v4, v0, :cond_f

    if-ge v3, v10, :cond_b

    if-ge v5, v15, :cond_a

    invoke-static {v11, v12, v13, v14, v1}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    invoke-static {v11, v7, v8, v10, v15}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v0, v27, v25

    aget v3, v27, v31

    move/from16 v34, v6

    aget v6, v27, p4

    move/from16 v35, v9

    aget v9, v27, p0

    invoke-static {v11, v0, v3, v6, v9}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int v20, v7, v35

    add-int v21, v8, v34

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v17, p1

    move/from16 v19, p2

    move/from16 v22, p5

    move-object/from16 v18, v11

    invoke-virtual/range {v17 .. v24}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    move-object/from16 v0, v18

    goto :goto_2

    :cond_a
    move/from16 v34, v6

    move/from16 v35, v9

    move-object v0, v11

    :goto_2
    if-lt v4, v15, :cond_c

    if-eqz v8, :cond_c

    invoke-static {v0, v12, v13, v14, v1}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v3, 0x0

    invoke-static {v0, v7, v3, v10, v8}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v6, v27, v3

    aget v3, v27, v31

    aget v9, v27, p4

    aget v11, v27, p0

    invoke-static {v0, v6, v3, v9, v11}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int v20, v7, v35

    sub-int v21, v34, v15

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v17, p1

    move/from16 v19, p2

    move/from16 v22, p5

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v24}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    goto :goto_3

    :cond_b
    move/from16 v34, v6

    move/from16 v35, v9

    move-object v0, v11

    :cond_c
    :goto_3
    if-lt v2, v10, :cond_10

    if-eqz v7, :cond_10

    if-ge v5, v15, :cond_d

    invoke-static {v0, v12, v13, v14, v1}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v3, 0x0

    invoke-static {v0, v3, v8, v7, v15}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v2, v27, v3

    aget v3, v27, v31

    aget v5, v27, p4

    aget v6, v27, p0

    invoke-static {v0, v2, v3, v5, v6}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    sub-int v20, v35, v10

    add-int v21, v8, v34

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v17, p1

    move/from16 v19, p2

    move/from16 v22, p5

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v24}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    :cond_d
    if-lt v4, v15, :cond_10

    if-eqz v8, :cond_10

    invoke-static {v0, v12, v13, v14, v1}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, v7, v8}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v2, v27, v3

    aget v4, v27, v31

    aget v5, v27, p4

    aget v6, v27, p0

    invoke-static {v0, v2, v4, v5, v6}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    sub-int v20, v35, v10

    sub-int v21, v34, v15

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v17, p1

    move/from16 v19, p2

    move/from16 v22, p5

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v24}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    goto :goto_4

    :cond_e
    move/from16 v32, v4

    move/from16 v33, v5

    :cond_f
    move/from16 v34, v6

    move/from16 v35, v9

    move-object v0, v11

    :cond_10
    const/4 v3, 0x0

    :goto_4
    move-object v11, v0

    move/from16 v17, v26

    move-object/from16 v0, v28

    move/from16 v2, v29

    move/from16 v3, v30

    move/from16 v4, v32

    move/from16 v5, v33

    move/from16 v6, v34

    move/from16 v9, v35

    const/16 v25, 0x0

    goto/16 :goto_1

    :cond_11
    move-object v0, v11

    invoke-static {v0, v12, v13, v14, v1}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    sget v0, La;->aU:I

    sput v0, Le;->h:I

    :cond_12
    return-void
.end method

.method static a(I[I)V
    .locals 17

    move-object/from16 v0, p1

    sget v1, Lj;->u:I

    if-lez v1, :cond_9

    sget-object v2, Lj;->a:[[I

    const/4 v3, 0x0

    aget-object v2, v2, v3

    const/4 v4, 0x7

    aget v2, v2, v4

    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v3

    const/16 v6, 0x8

    aget v5, v5, v6

    sget-object v7, Lj;->a:[[I

    aget-object v7, v7, v3

    const/16 v8, 0xd

    aget v8, v7, v8

    const/16 v9, 0xe

    aget v9, v7, v9

    sget-object v10, Lj;->a:[[I

    aget-object v10, v10, v3

    const/16 v11, 0xf

    aget v10, v10, v11

    and-int/lit16 v10, v10, 0x100

    const/4 v12, 0x3

    const/4 v13, 0x2

    if-eqz v10, :cond_0

    aget v10, v7, v13

    aget v14, v7, v12

    goto :goto_0

    :cond_0
    sget-object v10, Lj;->k:[I

    aget v10, v10, v13

    sget-object v14, Lj;->k:[I

    const/4 v15, 0x5

    aget v14, v14, v15

    :goto_0
    rem-int v15, v8, v10

    rem-int v16, v9, v14

    if-gez v15, :cond_1

    add-int/2addr v15, v10

    :cond_1
    if-gez v16, :cond_2

    add-int v16, v14, v16

    :cond_2
    sub-int/2addr v8, v15

    sub-int v9, v9, v16

    sget-object v10, Lj;->a:[[I

    aget-object v10, v10, v3

    aget v10, v10, v11

    and-int/lit16 v10, v10, 0x111

    if-eqz v10, :cond_3

    if-gez v8, :cond_3

    aget v10, v7, v4

    aget v4, v7, v4

    rem-int v4, v8, v4

    add-int/2addr v10, v4

    goto :goto_1

    :cond_3
    aget v4, v7, v4

    rem-int v10, v8, v4

    :goto_1
    sget-object v4, Lj;->a:[[I

    aget-object v4, v4, v3

    aget v4, v4, v11

    and-int/lit16 v4, v4, 0x122

    if-eqz v4, :cond_4

    if-gez v9, :cond_4

    aget v4, v7, v6

    aget v6, v7, v6

    rem-int v6, v9, v6

    add-int/2addr v4, v6

    goto :goto_2

    :cond_4
    aget v4, v7, v6

    rem-int v4, v9, v4

    :goto_2
    sget-object v6, Lj;->a:[[[I

    aget-object v6, v6, v3

    aget-object v7, v6, v3

    aget v11, v7, v3

    add-int/2addr v11, v8

    sub-int/2addr v11, v10

    aput v11, v0, v3

    aget v11, v7, v3

    if-ge v11, v10, :cond_5

    aget v11, v0, v3

    add-int/2addr v11, v2

    aput v11, v0, v3

    :cond_5
    const/4 v11, 0x1

    aget v14, v7, v11

    add-int/2addr v14, v9

    sub-int/2addr v14, v4

    aput v14, v0, v11

    aget v14, v7, v11

    if-ge v14, v4, :cond_6

    aget v14, v0, v11

    add-int/2addr v14, v5

    aput v14, v0, v11

    :cond_6
    aget v14, v0, v3

    aget v15, v7, v13

    add-int/2addr v14, v15

    aput v14, v0, v13

    aget v14, v0, v11

    aget v7, v7, v12

    add-int/2addr v14, v7

    aput v14, v0, v12

    const/4 v7, 0x1

    :goto_3
    if-ge v7, v1, :cond_9

    aget-object v14, v6, v7

    aget v15, v14, v3

    add-int/2addr v15, v8

    sub-int/2addr v15, v10

    const/16 p0, 0x0

    aget v3, v14, p0

    if-ge v3, v10, :cond_7

    add-int/2addr v15, v2

    :cond_7
    aget v3, v14, v11

    add-int/2addr v3, v9

    sub-int/2addr v3, v4

    const/16 v16, 0x1

    aget v11, v14, v16

    if-ge v11, v4, :cond_8

    add-int/2addr v3, v5

    :cond_8
    aget v11, v14, v13

    add-int/2addr v11, v15

    aget v14, v14, v12

    add-int/2addr v14, v3

    invoke-static {v0, v15, v3, v11, v14}, La;->a([IIIII)V

    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x0

    const/4 v11, 0x1

    goto :goto_3

    :cond_9
    return-void
.end method

.method static a(Ljava/lang/String;IZ)V
    .locals 1

    sget-boolean p2, Lj;->b:Z

    if-nez p2, :cond_0

    return-void

    :cond_0
    if-gez p1, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, La;->a(Ljava/lang/String;)V

    invoke-static {p1}, La;->a(I)[B

    move-result-object p0

    sget p2, La;->aZ:I

    sget-boolean v0, Lj;->b:Z

    if-eqz v0, :cond_3

    if-eqz p0, :cond_3

    array-length v0, p0

    if-gtz v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Lj;->a:[[B

    aput-object p0, v0, p1

    sget-object p0, Lj;->a:[I

    aput p2, p0, p1

    nop

    :cond_3
    :goto_0
    return-void
.end method

.method static a(Ljavax/microedition/lcdui/Graphics;III)V
    .locals 39

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v4, p3

    sget-boolean v3, Lj;->e:Z

    if-nez v3, :cond_0

    return-void

    :cond_0
    sget-object v3, Lj;->k:[I

    const/4 v11, 0x0

    aget v12, v3, v11

    sget-object v3, Lj;->k:[I

    const/4 v13, 0x1

    aget v14, v3, v13

    const/4 v3, -0x1

    if-ne v4, v3, :cond_3

    :goto_0
    sget v3, Lj;->p:I

    if-ge v11, v3, :cond_2

    sget v3, Lj;->r:I

    if-eq v11, v3, :cond_1

    invoke-static {v0, v1, v2, v11}, Lj;->a(Ljavax/microedition/lcdui/Graphics;III)V

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    sget-object v3, Lj;->a:[[I

    aget-object v15, v3, v4

    aget v3, v15, v11

    if-ne v3, v13, :cond_37

    aget v3, v15, v13

    if-eq v3, v13, :cond_4

    goto/16 :goto_23

    :cond_4
    const/16 v3, 0xd

    aget v5, v15, v3

    const/16 v6, 0x10

    aget v6, v15, v6

    add-int/2addr v5, v6

    const/16 v6, 0xe

    aget v7, v15, v6

    const/16 v8, 0x11

    aget v8, v15, v8

    add-int/2addr v7, v8

    sget-object v8, Lj;->a:[[I

    aget-object v8, v8, v4

    const/16 v16, 0xf

    aget v8, v8, v16

    and-int/lit8 v8, v8, 0x4

    const/16 v17, 0x6

    if-eqz v8, :cond_34

    if-eqz v0, :cond_5

    invoke-static {v0}, La;->a(Ljavax/microedition/lcdui/Graphics;)I

    move-result v8

    invoke-static {v0}, La;->b(Ljavax/microedition/lcdui/Graphics;)I

    move-result v10

    invoke-static {v0}, La;->c(Ljavax/microedition/lcdui/Graphics;)I

    move-result v18

    invoke-static {v0}, La;->d(Ljavax/microedition/lcdui/Graphics;)I

    move-result v19

    move/from16 v11, v18

    move/from16 v13, v19

    goto :goto_1

    :cond_5
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    :goto_1
    const/16 v18, 0x0

    const/16 v19, 0x1

    sget-object v20, Lj;->a:[[I

    aget-object v20, v20, v4

    const/16 v21, 0xd

    aget v3, v20, v16

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_6

    sput v18, Lj;->u:I

    :cond_6
    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, v4

    aget v3, v3, v16

    and-int/lit16 v3, v3, 0x100

    const/16 v20, 0x9

    const/16 v22, 0x8

    const/16 v23, 0x7

    const/16 v24, 0x5

    const/16 v25, 0xa

    if-eqz v3, :cond_14

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, v4

    const/16 v26, 0xe

    aget v6, v3, v21

    const/16 v21, 0x3

    aget v9, v3, v26

    sget-object v26, Lj;->k:[I

    aget v26, v26, v18

    sget-object v27, Lj;->k:[I

    aget v27, v27, v19

    aget v1, v3, v24

    aget v2, v3, v17

    aget v28, v3, v23

    move-object/from16 v29, v3

    add-int v3, v1, v28

    aget v28, v29, v22

    move/from16 v30, v5

    add-int v5, v2, v28

    const/16 v28, 0x2

    aget v28, v29, v28

    aget v21, v29, v21

    aget v31, v29, v20

    if-lez v31, :cond_7

    const/16 v31, 0x1

    goto :goto_2

    :cond_7
    const/16 v31, 0x0

    :goto_2
    if-gez v6, :cond_8

    add-int/lit8 v32, v28, -0x1

    sub-int v32, v6, v32

    goto :goto_3

    :cond_8
    move/from16 v32, v6

    :goto_3
    if-gez v9, :cond_9

    add-int/lit8 v33, v21, -0x1

    sub-int v33, v9, v33

    goto :goto_4

    :cond_9
    move/from16 v33, v9

    :goto_4
    if-nez v31, :cond_12

    move/from16 v34, v7

    add-int/lit8 v7, v3, -0x1

    move/from16 v35, v8

    add-int/lit8 v8, v5, -0x1

    move/from16 v36, v10

    add-int v10, v6, v26

    move/from16 v26, v12

    add-int/lit8 v12, v10, -0x1

    move/from16 v37, v14

    add-int v14, v9, v27

    move-object/from16 v27, v15

    add-int/lit8 v15, v14, -0x1

    if-ge v7, v6, :cond_a

    goto/16 :goto_7

    :cond_a
    if-le v1, v12, :cond_b

    goto/16 :goto_7

    :cond_b
    if-ge v8, v9, :cond_c

    goto/16 :goto_7

    :cond_c
    if-le v2, v15, :cond_d

    goto/16 :goto_7

    :cond_d
    if-ge v6, v1, :cond_e

    div-int v3, v32, v28

    mul-int v3, v3, v28

    div-int v6, v33, v21

    mul-int v6, v6, v21

    sub-int/2addr v1, v3

    aget v7, v29, v22

    aput v3, v29, v24

    invoke-static {v4, v3, v6, v1, v7}, Lj;->d(IIIII)V

    move v6, v1

    goto :goto_5

    :cond_e
    if-lt v10, v3, :cond_f

    div-int v1, v33, v21

    mul-int v1, v1, v21

    sub-int/2addr v10, v3

    div-int v10, v10, v28

    add-int/lit8 v10, v10, 0x1

    mul-int v6, v10, v28

    aget v7, v29, v22

    div-int v8, v32, v28

    mul-int v8, v8, v28

    aput v8, v29, v24

    invoke-static {v4, v3, v1, v6, v7}, Lj;->d(IIIII)V

    const/4 v1, 0x0

    goto :goto_5

    :cond_f
    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_5
    if-ge v9, v2, :cond_10

    div-int v32, v32, v28

    mul-int v32, v32, v28

    add-int v1, v32, v1

    div-int v33, v33, v21

    mul-int v3, v33, v21

    aget v5, v29, v23

    sub-int/2addr v5, v6

    sub-int/2addr v2, v3

    aput v3, v29, v17

    invoke-static {v4, v1, v3, v5, v2}, Lj;->d(IIIII)V

    goto :goto_6

    :cond_10
    if-lt v14, v5, :cond_11

    div-int v32, v32, v28

    mul-int v32, v32, v28

    add-int v1, v32, v1

    aget v2, v29, v23

    sub-int/2addr v2, v6

    sub-int/2addr v14, v5

    div-int v14, v14, v21

    add-int/lit8 v14, v14, 0x1

    mul-int v14, v14, v21

    div-int v33, v33, v21

    mul-int v33, v33, v21

    aput v33, v29, v17

    invoke-static {v4, v1, v5, v2, v14}, Lj;->d(IIIII)V

    :cond_11
    :goto_6
    aput v18, v29, v25

    goto :goto_8

    :cond_12
    move/from16 v34, v7

    move/from16 v35, v8

    move/from16 v36, v10

    move/from16 v26, v12

    move/from16 v37, v14

    move-object/from16 v27, v15

    :goto_7
    div-int v32, v32, v28

    mul-int v1, v32, v28

    div-int v33, v33, v21

    mul-int v2, v33, v21

    aget v3, v29, v23

    aget v5, v29, v22

    invoke-static {v4, v1, v2, v3, v5}, Lj;->d(IIIII)V

    aput v1, v29, v24

    aput v2, v29, v17

    if-eqz v31, :cond_13

    aput v18, v29, v20

    :cond_13
    aput v19, v29, v25

    :goto_8
    move/from16 v15, v30

    move/from16 v1, v34

    move/from16 v12, v35

    move/from16 v38, v36

    goto/16 :goto_19

    :cond_14
    move/from16 v30, v5

    move/from16 v34, v7

    move/from16 v35, v8

    move/from16 v36, v10

    move/from16 v26, v12

    move/from16 v37, v14

    move-object/from16 v27, v15

    const/16 v21, 0x3

    sget-object v1, Lj;->k:[I

    aget v1, v1, v21

    shr-int v1, v30, v1

    sget-object v2, Lj;->k:[I

    aget v2, v2, v17

    shr-int v2, v34, v2

    sget-object v3, Lj;->k:[I

    aget v3, v3, v18

    add-int v5, v30, v3

    sget-object v3, Lj;->k:[I

    aget v3, v3, v21

    shr-int v12, v5, v3

    sget-object v3, Lj;->k:[I

    aget v3, v3, v19

    add-int v7, v34, v3

    sget-object v3, Lj;->k:[I

    aget v3, v3, v17

    shr-int v14, v7, v3

    aget v3, v27, v25

    const/16 v15, 0xc

    if-ne v3, v2, :cond_16

    aget v3, v27, v15

    if-eq v3, v14, :cond_15

    goto :goto_9

    :cond_15
    const/16 v21, 0x0

    const/16 v28, 0x0

    goto :goto_d

    :cond_16
    :goto_9
    aget v3, v27, v25

    if-lt v3, v2, :cond_19

    aget v3, v27, v15

    if-ge v3, v14, :cond_17

    goto :goto_a

    :cond_17
    aget v3, v27, v25

    if-le v3, v14, :cond_18

    goto :goto_b

    :cond_18
    aget v3, v27, v25

    add-int/lit8 v3, v3, -0x1

    move/from16 v28, v2

    move/from16 v21, v3

    goto :goto_d

    :cond_19
    :goto_a
    aget v3, v27, v15

    if-ge v3, v2, :cond_1a

    :goto_b
    move/from16 v28, v2

    goto :goto_c

    :cond_1a
    aget v3, v27, v15

    add-int/lit8 v3, v3, 0x1

    move/from16 v28, v3

    :goto_c
    move/from16 v21, v14

    :goto_d
    aget v3, v27, v20

    const/16 v29, 0xb

    if-ne v3, v1, :cond_1c

    aget v3, v27, v29

    if-eq v3, v12, :cond_1b

    goto :goto_e

    :cond_1b
    move/from16 v32, v12

    move/from16 v15, v30

    move/from16 v12, v35

    move/from16 v38, v36

    const/16 v31, 0xc

    move/from16 v30, v1

    move/from16 v1, v34

    goto/16 :goto_18

    :cond_1c
    :goto_e
    aget v3, v27, v20

    if-lt v3, v1, :cond_1f

    aget v3, v27, v29

    if-ge v3, v12, :cond_1d

    goto :goto_f

    :cond_1d
    aget v3, v27, v20

    if-le v3, v12, :cond_1e

    goto :goto_10

    :cond_1e
    aget v3, v27, v20

    add-int/lit8 v3, v3, -0x1

    move v5, v1

    goto :goto_12

    :cond_1f
    :goto_f
    aget v3, v27, v29

    if-ge v3, v1, :cond_20

    :goto_10
    move v5, v1

    goto :goto_11

    :cond_20
    aget v3, v27, v29

    add-int/lit8 v3, v3, 0x1

    move v5, v3

    :goto_11
    move v3, v12

    :goto_12
    sub-int v6, v14, v2

    aget v7, v27, v25

    if-ne v7, v2, :cond_22

    aget v7, v27, v15

    if-eq v7, v14, :cond_21

    goto :goto_14

    :cond_21
    :goto_13
    move v8, v6

    move v6, v2

    goto :goto_16

    :cond_22
    :goto_14
    aget v7, v27, v25

    if-lt v7, v2, :cond_24

    aget v7, v27, v15

    if-ge v7, v14, :cond_23

    goto :goto_15

    :cond_23
    sub-int v7, v21, v28

    add-int/lit8 v7, v7, 0x1

    sub-int/2addr v6, v7

    add-int/2addr v7, v2

    move v8, v6

    move v6, v7

    goto :goto_16

    :cond_24
    :goto_15
    sub-int v7, v21, v28

    add-int/lit8 v7, v7, 0x1

    sub-int/2addr v6, v7

    goto :goto_13

    :goto_16
    if-ltz v8, :cond_25

    sget-object v7, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object v7, v7, v4

    aget-object v7, v7, v18

    sub-int/2addr v3, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v15, v7

    move v7, v3

    move-object v3, v15

    move/from16 v32, v12

    move/from16 v15, v30

    move/from16 v12, v35

    move/from16 v38, v36

    const/16 v31, 0xc

    move/from16 v30, v1

    move/from16 v1, v34

    invoke-static/range {v3 .. v10}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    goto :goto_17

    :cond_25
    move/from16 v32, v12

    move/from16 v15, v30

    move/from16 v12, v35

    move/from16 v38, v36

    const/16 v31, 0xc

    move/from16 v30, v1

    move/from16 v1, v34

    :goto_17
    aput v30, v27, v20

    aput v32, v27, v29

    :goto_18
    aget v3, v27, v25

    if-ne v3, v2, :cond_26

    aget v3, v27, v31

    if-eq v3, v14, :cond_27

    :cond_26
    sget-object v3, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object v3, v3, p3

    aget-object v3, v3, v18

    sub-int v7, v32, v30

    sub-int v8, v21, v28

    const/4 v9, 0x0

    const/4 v10, 0x0

    move/from16 v4, p3

    move/from16 v6, v28

    move/from16 v5, v30

    invoke-static/range {v3 .. v10}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    aput v2, v27, v25

    aput v14, v27, v31

    :cond_27
    :goto_19
    if-eqz v0, :cond_33

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, p3

    aget v2, v2, v16

    and-int/lit16 v2, v2, 0x111

    if-eqz v2, :cond_29

    move v5, v15

    :goto_1a
    if-gez v5, :cond_28

    aget v2, v27, v23

    add-int/2addr v5, v2

    goto :goto_1a

    :cond_28
    move/from16 v9, p1

    :goto_1b
    const/4 v2, 0x0

    goto :goto_1c

    :cond_29
    if-gez v15, :cond_2a

    sub-int v2, p1, v15

    move v9, v2

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto :goto_1c

    :cond_2a
    aget v2, v27, v24

    sub-int v2, v2, v26

    if-le v15, v2, :cond_2b

    aget v2, v27, v24

    sub-int v2, v2, v26

    sub-int v5, v15, v2

    sub-int v2, p1, v5

    aget v3, v27, v24

    sub-int v5, v3, v26

    move v9, v2

    const/4 v2, 0x1

    goto :goto_1c

    :cond_2b
    move/from16 v9, p1

    move v5, v15

    goto :goto_1b

    :goto_1c
    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, p3

    aget v3, v3, v16

    and-int/lit16 v3, v3, 0x122

    if-eqz v3, :cond_2d

    move v7, v1

    :goto_1d
    if-gez v7, :cond_2c

    aget v1, v27, v22

    add-int/2addr v7, v1

    goto :goto_1d

    :cond_2c
    move/from16 v10, p2

    :goto_1e
    move v8, v2

    goto :goto_20

    :cond_2d
    if-gez v1, :cond_2e

    sub-int v1, p2, v1

    move v10, v1

    const/4 v7, 0x0

    :goto_1f
    const/4 v8, 0x1

    goto :goto_20

    :cond_2e
    aget v3, v27, v17

    sub-int v3, v3, v37

    if-le v1, v3, :cond_2f

    aget v2, v27, v17

    sub-int v2, v2, v37

    sub-int v7, v1, v2

    sub-int v1, p2, v7

    aget v2, v27, v17

    sub-int v7, v2, v37

    move v10, v1

    goto :goto_1f

    :cond_2f
    move/from16 v10, p2

    move v7, v1

    goto :goto_1e

    :goto_20
    aget v1, v27, v23

    rem-int v2, v5, v1

    aget v1, v27, v22

    rem-int v3, v7, v1

    add-int v5, v5, v26

    aget v1, v27, v23

    rem-int v14, v5, v1

    add-int v7, v7, v37

    aget v1, v27, v22

    rem-int v15, v7, v1

    move/from16 v1, v38

    invoke-static {v0, v12, v1, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    if-le v14, v2, :cond_31

    if-le v15, v3, :cond_30

    add-int/lit8 v6, v9, 0x0

    add-int/lit8 v7, v10, 0x0

    move v14, v1

    move/from16 v4, v26

    move/from16 v5, v37

    move/from16 v1, p3

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    move-object/from16 v0, p0

    goto :goto_21

    :cond_30
    move v14, v1

    move/from16 v4, v26

    move/from16 v5, v37

    sub-int/2addr v5, v15

    add-int/lit8 v6, v9, 0x0

    add-int/lit8 v7, v10, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    invoke-static {v0, v12, v14, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v3, 0x0

    add-int v7, v5, v10

    move v5, v15

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    :goto_21
    move v9, v14

    goto :goto_22

    :cond_31
    move/from16 v4, v26

    move/from16 v5, v37

    sub-int/2addr v4, v14

    if-le v15, v3, :cond_32

    add-int/lit8 v6, v9, 0x0

    add-int/lit8 v7, v10, 0x0

    move-object/from16 v0, p0

    move v10, v1

    move/from16 v1, p3

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    invoke-static {v0, v12, v10, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v2, 0x0

    add-int v6, v4, v9

    move v4, v14

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    move v9, v10

    goto :goto_22

    :cond_32
    sub-int/2addr v5, v15

    add-int/lit8 v6, v9, 0x0

    add-int/lit8 v7, v10, 0x0

    move-object/from16 v0, p0

    move/from16 p1, v9

    move v9, v1

    move/from16 v1, p3

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    move/from16 v16, v3

    move/from16 v17, v5

    move/from16 v18, v7

    invoke-static {v0, v12, v9, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int v7, v17, v10

    const/4 v3, 0x0

    move v5, v15

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    move v10, v7

    invoke-static {v0, v12, v9, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int v6, v4, p1

    const/4 v2, 0x0

    move v4, v14

    move/from16 v3, v16

    move/from16 v5, v17

    move/from16 v7, v18

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    invoke-static {v0, v12, v9, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v3, 0x0

    move v7, v10

    move v5, v15

    invoke-static/range {v0 .. v8}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V

    :goto_22
    invoke-static {v0, v12, v9, v11, v13}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_33
    return-void

    :cond_34
    move v15, v5

    move v1, v7

    move v4, v12

    move v5, v14

    const/16 v21, 0x3

    if-eqz v0, :cond_37

    sget-object v2, Lj;->k:[I

    aget v2, v2, v21

    shr-int v2, v15, v2

    sget-object v3, Lj;->k:[I

    aget v3, v3, v17

    shr-int v3, v1, v3

    sget-object v6, Lj;->k:[I

    aget v6, v6, v21

    shr-int v6, v4, v6

    sget-object v7, Lj;->k:[I

    aget v7, v7, v21

    shl-int v7, v6, v7

    if-ge v7, v4, :cond_35

    add-int/lit8 v6, v6, 0x1

    :cond_35
    move v4, v6

    sget-object v6, Lj;->k:[I

    aget v6, v6, v17

    shr-int v6, v5, v6

    sget-object v7, Lj;->k:[I

    aget v7, v7, v17

    shl-int v7, v6, v7

    if-ge v7, v5, :cond_36

    add-int/lit8 v6, v6, 0x1

    :cond_36
    move v5, v6

    sget-object v6, Lj;->k:[I

    aget v6, v6, v21

    shl-int v6, v2, v6

    sub-int/2addr v6, v15

    sget-object v7, Lj;->k:[I

    aget v7, v7, v17

    shl-int v7, v3, v7

    sub-int/2addr v7, v1

    add-int v6, v6, p1

    add-int v7, v7, p2

    move/from16 v1, p3

    invoke-static/range {v0 .. v7}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    :cond_37
    :goto_23
    return-void
.end method

.method private static a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V
    .locals 36

    move/from16 v0, p1

    sget-object v1, Lj;->a:[[I

    aget-object v1, v1, v0

    const/16 v2, 0xf

    aget v1, v1, v2

    const/4 v3, 0x4

    and-int/2addr v1, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v6, Lj;->a:[[I

    aget-object v6, v6, v0

    aget v6, v6, v2

    and-int/2addr v6, v4

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    sget-object v7, Lj;->a:[[I

    aget-object v7, v7, v0

    aget v7, v7, v2

    const/4 v8, 0x2

    and-int/2addr v7, v8

    if-eqz v7, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    sget-object v9, Lj;->a:[[I

    aget-object v9, v9, v0

    aget v9, v9, v8

    sget-object v10, Lj;->a:[[I

    aget-object v10, v10, v0

    const/4 v11, 0x3

    aget v10, v10, v11

    sget-object v12, Lj;->k:[I

    aget v12, v12, v8

    sget-object v13, Lj;->k:[I

    const/4 v14, 0x5

    aget v13, v13, v14

    const/16 v14, 0x8

    if-eqz v1, :cond_3

    sget-object v15, Lj;->a:[[I

    aget-object v15, v15, v0

    aget v15, v15, v14

    sput v15, Le;->h:I

    :cond_3
    const/4 v15, 0x7

    if-eqz v1, :cond_5

    sget-object v16, Lj;->k:[I

    aget v16, v16, v11

    shl-int v16, p2, v16

    sget-object v17, Lj;->a:[[I

    aget-object v17, v17, v0

    aget v17, v17, v15

    rem-int v16, v16, v17

    add-int v16, v16, p6

    sget-object v17, Lj;->k:[I

    const/16 v18, 0x6

    aget v17, v17, v18

    shl-int v17, p3, v17

    sget-object v18, Lj;->a:[[I

    aget-object v18, v18, v0

    aget v18, v18, v14

    rem-int v17, v17, v18

    add-int v17, v17, p7

    if-gez v16, :cond_4

    sget-object v18, Lj;->a:[[I

    aget-object v18, v18, v0

    aget v18, v18, v15

    add-int v16, v16, v18

    :cond_4
    if-gez v17, :cond_6

    sget-object v18, Lj;->a:[[I

    aget-object v18, v18, v0

    aget v18, v18, v14

    add-int v17, v17, v18

    goto :goto_3

    :cond_5
    move/from16 v16, p6

    move/from16 v17, p7

    :cond_6
    :goto_3
    if-eqz v6, :cond_9

    move/from16 v18, p2

    :goto_4
    if-gez v18, :cond_7

    add-int v18, v18, v9

    goto :goto_4

    :cond_7
    move/from16 v2, v18

    const/16 v19, 0xf

    :goto_5
    if-lt v2, v9, :cond_8

    sub-int/2addr v2, v9

    goto :goto_5

    :cond_8
    :goto_6
    move/from16 v15, p4

    move/from16 v14, v16

    const/16 v18, 0x7

    const/16 v20, 0x8

    goto :goto_b

    :cond_9
    const/16 v19, 0xf

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, v0

    aget v2, v2, v19

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_a

    move/from16 v2, p2

    goto :goto_6

    :cond_a
    if-gez p2, :cond_d

    mul-int v2, p2, v12

    sub-int v2, v16, v2

    add-int v16, p4, p2

    if-eqz v1, :cond_b

    sget-object v18, Lj;->a:[[I

    aget-object v18, v18, v0

    const/16 v20, 0x8

    aget v14, v18, v15

    if-lt v2, v14, :cond_c

    const/4 v2, 0x0

    const/4 v14, 0x0

    goto :goto_7

    :cond_b
    const/16 v20, 0x8

    :cond_c
    move v14, v2

    const/4 v2, 0x0

    :goto_7
    const/16 v18, 0x7

    goto :goto_8

    :cond_d
    const/16 v20, 0x8

    move/from16 v2, p2

    move/from16 v14, v16

    const/16 v18, 0x7

    move/from16 v16, p4

    :goto_8
    add-int v15, v2, v16

    if-lt v15, v9, :cond_e

    sub-int v15, v9, v2

    sub-int/2addr v15, v4

    goto :goto_9

    :cond_e
    move/from16 v15, v16

    :goto_9
    if-gez v15, :cond_10

    :cond_f
    :goto_a
    sget v0, La;->aU:I

    sput v0, Le;->h:I

    return-void

    :cond_10
    :goto_b
    if-eqz v7, :cond_14

    move/from16 v16, p3

    :goto_c
    if-gez v16, :cond_11

    add-int v16, v16, v10

    goto :goto_c

    :cond_11
    move/from16 v8, v16

    const/16 v21, 0x2

    :goto_d
    if-lt v8, v10, :cond_12

    sub-int/2addr v8, v10

    goto :goto_d

    :cond_12
    :goto_e
    move/from16 v11, p5

    :cond_13
    move/from16 v3, v17

    goto :goto_11

    :cond_14
    const/16 v21, 0x2

    sget-object v8, Lj;->a:[[I

    aget-object v8, v8, v0

    aget v8, v8, v19

    and-int/lit8 v8, v8, 0x20

    if-eqz v8, :cond_15

    move/from16 v8, p3

    goto :goto_e

    :cond_15
    if-gez p3, :cond_17

    mul-int v8, p3, v13

    sub-int v8, v17, v8

    add-int v16, p5, p3

    if-eqz v1, :cond_16

    sget-object v17, Lj;->a:[[I

    aget-object v17, v17, v0

    aget v11, v17, v20

    if-lt v8, v11, :cond_16

    const/4 v8, 0x0

    const/16 v17, 0x0

    goto :goto_f

    :cond_16
    move/from16 v17, v8

    const/4 v8, 0x0

    goto :goto_f

    :cond_17
    move/from16 v8, p3

    move/from16 v16, p5

    :goto_f
    add-int v11, v8, v16

    if-lt v11, v10, :cond_18

    sub-int v11, v10, v8

    sub-int/2addr v11, v4

    goto :goto_10

    :cond_18
    move/from16 v11, v16

    :goto_10
    if-gez v11, :cond_13

    goto :goto_a

    :goto_11
    move/from16 v22, v3

    move/from16 v17, v14

    :goto_12
    add-int/lit8 v23, v11, -0x1

    if-ltz v11, :cond_25

    move/from16 v17, v2

    move/from16 v24, v14

    move v11, v15

    :goto_13
    add-int/lit8 v25, v11, -0x1

    if-ltz v11, :cond_22

    mul-int v11, v8, v9

    add-int v11, v17, v11

    const/16 v26, 0x1

    mul-int v4, v9, v10

    if-ge v11, v4, :cond_1e

    invoke-static {v0, v5, v11, v5}, Lj;->a(IIIZ)I

    move-result v4

    const/16 v5, 0xff

    if-ne v4, v5, :cond_19

    goto/16 :goto_17

    :cond_19
    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v0

    aget v5, v5, v21

    rem-int v27, v11, v5

    div-int v5, v11, v5

    sget-object v5, Lj;->a:[[[B

    aget-object v5, v5, v0

    aget-object v5, v5, v26

    move/from16 v35, v1

    const/4 v1, 0x0

    if-nez v5, :cond_1a

    const/16 v32, 0x0

    goto :goto_14

    :cond_1a
    const/4 v5, 0x1

    invoke-static {v0, v5, v11, v1}, Lj;->a(IIIZ)I

    move-result v11

    move/from16 v32, v11

    :goto_14
    sget-object v5, Lj;->a:[Le;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Le;->b()I

    move-result v5

    if-nez v5, :cond_1b

    sget-object v5, Lj;->a:[Le;

    aget-object v5, v5, v0

    move-object/from16 p3, p0

    move/from16 p4, v4

    move-object/from16 p2, v5

    move/from16 p6, v22

    move/from16 p5, v24

    move/from16 p7, v32

    invoke-virtual/range {p2 .. p7}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_18

    :cond_1b
    move/from16 v29, v4

    and-int/lit8 v4, v32, 0x1

    if-eqz v4, :cond_1c

    add-int v4, v24, v12

    move/from16 v30, v4

    goto :goto_15

    :cond_1c
    move/from16 v30, v24

    :goto_15
    and-int/lit8 v4, v32, 0x2

    if-eqz v4, :cond_1d

    add-int v4, v22, v13

    move/from16 v31, v4

    goto :goto_16

    :cond_1d
    move/from16 v31, v22

    :goto_16
    sget-object v4, Lj;->a:[Le;

    aget-object v27, v4, v0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v28, p0

    invoke-virtual/range {v27 .. v34}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    goto :goto_18

    :cond_1e
    :goto_17
    move/from16 v35, v1

    const/4 v1, 0x0

    :goto_18
    add-int v4, v24, v12

    add-int/lit8 v5, v17, 0x1

    if-lt v5, v9, :cond_20

    if-eqz v6, :cond_1f

    const/16 v17, 0x0

    goto :goto_19

    :cond_1f
    move/from16 v17, v4

    goto :goto_1b

    :cond_20
    move/from16 v17, v5

    :goto_19
    if-eqz v35, :cond_21

    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v0

    aget v5, v5, v18

    if-lt v4, v5, :cond_21

    const/16 v24, 0x0

    goto :goto_1a

    :cond_21
    move/from16 v24, v4

    :goto_1a
    move/from16 v11, v25

    move/from16 v1, v35

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_13

    :cond_22
    move/from16 v35, v1

    const/4 v1, 0x0

    move/from16 v17, v24

    :goto_1b
    add-int v4, v22, v13

    add-int/lit8 v8, v8, 0x1

    if-lt v8, v10, :cond_23

    if-eqz v7, :cond_26

    const/4 v8, 0x0

    :cond_23
    if-eqz v35, :cond_24

    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v0

    aget v5, v5, v20

    if-lt v4, v5, :cond_24

    move/from16 v11, v23

    move/from16 v1, v35

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v22, 0x0

    goto/16 :goto_12

    :cond_24
    move/from16 v22, v4

    move/from16 v11, v23

    move/from16 v1, v35

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_12

    :cond_25
    const/4 v1, 0x0

    move/from16 v4, v22

    :cond_26
    move/from16 v2, v17

    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v0

    aget v5, v5, v19

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_f

    if-le v2, v14, :cond_27

    move v5, v2

    const/4 v2, 0x0

    goto :goto_1c

    :cond_27
    sget-object v5, Lj;->a:[[I

    aget-object v5, v5, v0

    aget v5, v5, v18

    :goto_1c
    if-le v4, v3, :cond_28

    move v6, v4

    const/4 v4, 0x0

    goto :goto_1d

    :cond_28
    sget-object v6, Lj;->a:[[I

    aget-object v6, v6, v0

    aget v6, v6, v20

    :goto_1d
    const/4 v7, 0x0

    const/4 v8, 0x4

    :goto_1e
    if-ge v7, v8, :cond_f

    const/4 v9, 0x1

    if-eq v7, v9, :cond_29

    const/4 v9, 0x3

    if-ne v7, v9, :cond_2a

    goto :goto_1f

    :cond_29
    const/4 v9, 0x3

    :goto_1f
    if-eqz v2, :cond_35

    :cond_2a
    const/4 v10, 0x2

    if-eq v7, v10, :cond_2b

    if-ne v7, v9, :cond_2c

    :cond_2b
    if-eqz v4, :cond_35

    :cond_2c
    if-eqz v7, :cond_2e

    if-ne v7, v10, :cond_2d

    goto :goto_20

    :cond_2d
    const/4 v10, 0x0

    goto :goto_21

    :cond_2e
    :goto_20
    move v10, v14

    :goto_21
    if-eqz v7, :cond_30

    const/4 v11, 0x1

    if-ne v7, v11, :cond_2f

    goto :goto_22

    :cond_2f
    const/4 v11, 0x0

    goto :goto_23

    :cond_30
    :goto_22
    move v11, v3

    :goto_23
    const/4 v12, 0x2

    if-eqz v7, :cond_32

    if-ne v7, v12, :cond_31

    goto :goto_24

    :cond_31
    move v13, v2

    goto :goto_25

    :cond_32
    :goto_24
    sub-int v13, v5, v14

    :goto_25
    const/4 v15, 0x1

    if-eqz v7, :cond_34

    if-ne v7, v15, :cond_33

    goto :goto_26

    :cond_33
    move v1, v4

    goto :goto_27

    :cond_34
    :goto_26
    sub-int v16, v6, v3

    move/from16 v1, v16

    :goto_27
    invoke-static {v0, v10, v11, v13, v1}, Lj;->c(IIIII)V

    goto :goto_28

    :cond_35
    const/4 v12, 0x2

    const/4 v15, 0x1

    :goto_28
    add-int/lit8 v7, v7, 0x1

    const/4 v1, 0x0

    const/16 v21, 0x2

    goto :goto_1e
.end method

.method private static a(Ljavax/microedition/lcdui/Graphics;IIIIIIIZ)V
    .locals 8

    move v3, p7

    sget v4, La;->aT:I

    sget v5, La;->aU:I

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz p8, :cond_2

    if-gt p6, v4, :cond_1

    if-gt v3, v5, :cond_1

    add-int v4, p6, p4

    if-ltz v4, :cond_1

    add-int v4, v3, p5

    if-gez v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0, p6, p7, p4, p5}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    sget v0, La;->aT:I

    sget v1, La;->aU:I

    invoke-static {p0, v7, v7, v0, v1}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    sget-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v0, v0, p1

    aget-object v0, v0, v7

    sub-int v1, p3, v3

    sget v3, Le;->h:I

    add-int/2addr v1, v3

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, p1

    aget v3, v3, v6

    :goto_0
    sub-int/2addr v1, v3

    sub-int v2, p6, p2

    const/16 v3, 0x14

    const/4 v4, 0x0

    move-object p1, p0

    move-object p2, v0

    move p3, v1

    move p4, v2

    const/16 p5, 0x14

    const/4 p6, 0x0

    invoke-static/range {p1 .. p6}, La;->a(Ljavax/microedition/lcdui/Graphics;Ljavax/microedition/lcdui/Image;IIIZ)V

    :cond_1
    :goto_1
    return-void

    :cond_2
    invoke-static {p0, p6, p7, p4, p5}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    sget-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v0, v0, p1

    aget-object v0, v0, v7

    sub-int v1, p3, v3

    sget v3, Le;->h:I

    add-int/2addr v1, v3

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, p1

    aget v3, v3, v6

    goto :goto_0
.end method

.method static a(I)Z
    .locals 1

    sget-object v0, Lj;->a:[[B

    if-eqz v0, :cond_0

    sget-object v0, Lj;->a:[[B

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lj;->a:[[B

    aget-object p0, v0, p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static final b(I)I
    .locals 4

    sget-object p0, Lj;->a:[[I

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const/16 v1, 0xf

    aget p0, p0, v1

    and-int/lit8 p0, p0, 0x8

    const/16 v1, 0xe

    if-eqz p0, :cond_0

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/4 v2, 0x6

    aget p0, p0, v2

    sget-object v2, Lj;->k:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    sub-int/2addr p0, v2

    sget-object v2, Lj;->a:[[I

    aget-object v0, v2, v0

    aget v0, v0, v1

    sub-int/2addr p0, v0

    return p0

    :cond_0
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    aget p0, p0, v1

    return p0
.end method

.method static b(II)V
    .locals 7

    const/16 v0, 0x8

    new-array v0, v0, [I

    sput-object v0, Lj;->k:[I

    sget v0, Lj;->p:I

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    const/16 v4, 0x12

    aput v4, v2, v3

    const/4 v4, 0x0

    aput v0, v2, v4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    sput-object v0, Lj;->a:[[I

    sget v0, Lj;->p:I

    new-array v2, v1, [I

    aput v3, v2, v3

    aput v0, v2, v4

    const-class v0, Ljavax/microedition/lcdui/Image;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljavax/microedition/lcdui/Image;

    sput-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Image;

    sget v0, Lj;->p:I

    new-array v2, v1, [I

    aput v3, v2, v3

    aput v0, v2, v4

    const-class v0, Ljavax/microedition/lcdui/Graphics;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljavax/microedition/lcdui/Graphics;

    sput-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    sget v0, Lj;->p:I

    sget v2, Lj;->t:I

    const/4 v5, 0x3

    new-array v5, v5, [I

    const/4 v6, 0x4

    aput v6, v5, v1

    aput v2, v5, v3

    aput v0, v5, v4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[I

    sput-object v0, Lj;->a:[[[I

    sget-object v0, Lj;->k:[I

    aput p0, v0, v4

    sget-object p0, Lj;->k:[I

    aput p1, p0, v3

    sput-boolean v3, Lj;->e:Z

    return-void
.end method

.method private static b(III)V
    .locals 2

    sget-object v0, Lj;->d:[I

    aget v0, v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    sget-object v0, Lj;->c:[I

    aget v0, v0, p0

    if-ge v0, p2, :cond_0

    return-void

    :cond_0
    sget-object p2, Lj;->b:[I

    aget p2, p2, p0

    if-ne p2, p1, :cond_1

    sget-object p2, Lj;->d:[I

    aget p2, p2, p0

    if-eqz p2, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lj;->h(I)V

    sget-object p2, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object p2, p2, p0

    if-nez p2, :cond_3

    sget-object p2, Lj;->a:[[B

    aget-object p2, p2, p1

    if-nez p2, :cond_2

    return-void

    :cond_2
    sget-object p2, Lj;->a:[Ljavax/microedition/media/Player;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    sget-object v1, Lj;->a:[[B

    aget-object v1, v1, p1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    sget-object v1, Lj;->a:[I

    aget v1, v1, p1

    invoke-static {v1}, La;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljavax/microedition/media/Manager;->createPlayer(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/microedition/media/Player;

    move-result-object v0

    aput-object v0, p2, p0

    :cond_3
    sget-object p2, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object p2, p2, p0

    if-nez p2, :cond_4

    return-void

    :cond_4
    sget-object p2, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object p2, p2, p0

    invoke-interface {p2}, Ljavax/microedition/media/Player;->realize()V

    sget-object p2, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object p2, p2, p0

    invoke-interface {p2}, Ljavax/microedition/media/Player;->prefetch()V

    sget-object p2, Lj;->d:[I

    const/4 v0, 0x1

    aput v0, p2, p0

    sget-object p2, Lj;->b:[I

    aput p1, p2, p0

    return-void
.end method

.method static b(IIIII)V
    .locals 19

    move/from16 v0, p1

    move/from16 v1, p2

    sget-object v2, Lj;->a:[[I

    const/4 v3, 0x0

    aget-object v2, v2, v3

    const/16 v4, 0xf

    aget v2, v2, v4

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_a

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, v3

    aget v2, v2, v4

    and-int/lit16 v2, v2, 0x100

    const/16 v4, 0x8

    const/4 v5, 0x7

    const/4 v6, 0x6

    if-eqz v2, :cond_5

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, v3

    const/4 v7, 0x5

    aget v7, v2, v7

    aget v6, v2, v6

    aget v5, v2, v5

    add-int/2addr v5, v7

    aget v2, v2, v4

    add-int/2addr v2, v6

    add-int v4, v0, p3

    add-int v8, v1, p4

    if-le v8, v6, :cond_4

    if-le v2, v1, :cond_4

    if-le v4, v7, :cond_4

    if-le v5, v0, :cond_4

    if-ge v0, v7, :cond_0

    sub-int v0, v7, v0

    sub-int v0, p3, v0

    move/from16 v18, v7

    move v7, v0

    move/from16 v0, v18

    goto :goto_0

    :cond_0
    move/from16 v7, p3

    :goto_0
    if-ge v1, v6, :cond_1

    sub-int v1, v6, v1

    sub-int v1, p4, v1

    move/from16 v18, v6

    move v6, v1

    move/from16 v1, v18

    goto :goto_1

    :cond_1
    move/from16 v6, p4

    :goto_1
    if-le v4, v5, :cond_2

    sub-int v7, v5, v0

    :cond_2
    if-le v8, v2, :cond_3

    sub-int v6, v2, v1

    :cond_3
    invoke-static {v3, v0, v1, v7, v6}, Lj;->d(IIIII)V

    :cond_4
    return-void

    :cond_5
    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, v3

    const/16 v7, 0x9

    aget v8, v2, v7

    sget-object v9, Lj;->k:[I

    const/4 v10, 0x3

    aget v9, v9, v10

    shl-int/2addr v8, v9

    const/16 v9, 0xa

    aget v11, v2, v9

    sget-object v12, Lj;->k:[I

    aget v12, v12, v6

    shl-int/2addr v11, v12

    aget v5, v2, v5

    add-int/2addr v5, v8

    aget v4, v2, v4

    add-int/2addr v4, v11

    add-int v12, v0, p3

    add-int v13, v1, p4

    if-le v13, v11, :cond_a

    if-le v4, v1, :cond_a

    if-le v12, v8, :cond_a

    if-le v5, v0, :cond_a

    sget-object v4, Lj;->k:[I

    aget v4, v4, v10

    shr-int/2addr v0, v4

    sget-object v4, Lj;->k:[I

    aget v4, v4, v6

    shr-int/2addr v1, v4

    add-int/lit8 v12, v12, -0x1

    sget-object v4, Lj;->k:[I

    aget v4, v4, v10

    shr-int v4, v12, v4

    add-int/lit8 v13, v13, -0x1

    sget-object v5, Lj;->k:[I

    aget v5, v5, v6

    shr-int v5, v13, v5

    aget v6, v2, v7

    if-ge v0, v6, :cond_6

    aget v0, v2, v7

    :cond_6
    move v12, v0

    aget v0, v2, v9

    if-ge v1, v0, :cond_7

    aget v1, v2, v9

    :cond_7
    move v13, v1

    const/16 v0, 0xb

    aget v1, v2, v0

    if-le v4, v1, :cond_8

    aget v4, v2, v0

    :cond_8
    const/16 v0, 0xc

    aget v1, v2, v0

    if-le v5, v1, :cond_9

    aget v5, v2, v0

    :cond_9
    sub-int v14, v4, v12

    sub-int v15, v5, v13

    sget-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object v0, v0, v3

    aget-object v10, v0, v3

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v11, 0x0

    invoke-static/range {v10 .. v17}, Lj;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    :cond_a
    return-void
.end method

.method private static b(IIIIII)V
    .locals 7

    sget-boolean v0, Lj;->b:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lj;->h:[I

    aget v0, v0, p0

    sget-object v1, Lj;->i:[I

    aget v1, v1, p0

    add-int/2addr v0, v1

    invoke-static {v0}, Lj;->c(I)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_4

    sub-int v5, v0, v3

    sub-int/2addr v5, v4

    invoke-static {v5}, Lj;->c(I)I

    move-result v5

    mul-int/lit8 v6, p0, 0x7

    mul-int/lit8 v6, v6, 0x5

    mul-int/lit8 v5, v5, 0x5

    add-int/2addr v6, v5

    sget-object v5, Lj;->g:[I

    aget v5, v5, v6

    if-ne v5, p1, :cond_3

    const/4 v5, 0x3

    if-eq p1, v5, :cond_1

    if-ne p1, v4, :cond_2

    :cond_1
    sget-object v4, Lj;->g:[I

    add-int/lit8 v5, v6, 0x2

    aget v4, v4, v5

    if-lt v4, p3, :cond_3

    :cond_2
    sget-object v4, Lj;->g:[I

    aput v2, v4, v6

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    mul-int/lit8 v1, p0, 0x7

    mul-int/lit8 v1, v1, 0x5

    mul-int/lit8 v0, v0, 0x5

    add-int/2addr v1, v0

    sget-object v0, Lj;->g:[I

    aput p1, v0, v1

    sget-object p1, Lj;->g:[I

    add-int/lit8 v0, v1, 0x1

    aput p2, p1, v0

    sget-object p1, Lj;->g:[I

    add-int/lit8 p2, v1, 0x2

    aput p3, p1, p2

    sget-object p1, Lj;->g:[I

    add-int/lit8 p2, v1, 0x3

    aput p4, p1, p2

    sget-object p1, Lj;->g:[I

    add-int/lit8 v1, v1, 0x4

    aput p5, p1, v1

    sget-object p1, Lj;->i:[I

    aget p2, p1, p0

    add-int/2addr p2, v4

    aput p2, p1, p0

    return-void
.end method

.method private static b(I[I)V
    .locals 4

    sget-object v0, Lj;->i:[I

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    sget-object v0, Lj;->i:[I

    aget v0, v0, p0

    if-lez v0, :cond_0

    sget-object v0, Lj;->h:[I

    aget v0, v0, p0

    mul-int/lit8 v2, p0, 0x7

    mul-int/lit8 v2, v2, 0x5

    mul-int/lit8 v0, v0, 0x5

    add-int/2addr v2, v0

    sget-object v0, Lj;->g:[I

    const/4 v3, 0x0

    invoke-static {v0, v2, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object p1, Lj;->h:[I

    sget-object v0, Lj;->h:[I

    aget v0, v0, p0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lj;->c(I)I

    move-result v0

    aput v0, p1, p0

    sget-object p1, Lj;->i:[I

    aget v0, p1, p0

    add-int/lit8 v0, v0, -0x1

    aput v0, p1, p0

    :cond_0
    return-void
.end method

.method public static b(I)Z
    .locals 2

    sget-object p0, Lj;->a:[[I

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const/16 v1, 0xf

    aget p0, p0, v1

    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_0

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/16 v1, 0xa

    aget p0, p0, v1

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    return v1

    :cond_0
    return v0
.end method

.method private static final c(I)I
    .locals 1

    :goto_0
    const/4 v0, 0x7

    if-lt p0, v0, :cond_0

    add-int/lit8 p0, p0, -0x7

    goto :goto_0

    :cond_0
    :goto_1
    if-gez p0, :cond_1

    add-int/lit8 p0, p0, 0x7

    goto :goto_1

    :cond_1
    return p0
.end method

.method static c()V
    .locals 1

    sget-object v0, Lj;->a:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    sget-object v0, Lj;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lj;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method static c(I)V
    .locals 3

    sget p0, Lj;->m:I

    new-array p0, p0, [Ljavax/microedition/media/Player;

    sput-object p0, Lj;->a:[Ljavax/microedition/media/Player;

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->b:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->c:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->d:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->e:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->f:[I

    sget p0, Lj;->m:I

    mul-int/lit8 p0, p0, 0x7

    mul-int/lit8 p0, p0, 0x5

    new-array p0, p0, [I

    sput-object p0, Lj;->g:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->h:[I

    sget p0, Lj;->m:I

    new-array p0, p0, [I

    sput-object p0, Lj;->i:[I

    const/4 p0, 0x6

    new-array p0, p0, [I

    sput-object p0, Lj;->j:[I

    const/4 p0, 0x0

    const/4 v0, 0x0

    :goto_0
    sget v1, Lj;->m:I

    if-ge v0, v1, :cond_0

    sget-object v1, Lj;->b:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    sget-object v1, Lj;->h:[I

    aput p0, v1, v0

    sget-object v1, Lj;->i:[I

    aput p0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/16 p0, 0x22

    sput p0, Lj;->o:I

    new-array p0, p0, [[B

    sput-object p0, Lj;->a:[[B

    sget p0, Lj;->o:I

    new-array p0, p0, [I

    sput-object p0, Lj;->a:[I

    const/16 p0, 0x64

    sput p0, Lj;->n:I

    const/4 p0, 0x1

    sput-boolean p0, Lj;->b:Z

    new-instance p0, Lj;

    invoke-direct {p0}, Lj;-><init>()V

    sput-object p0, Lj;->a:Lj;

    new-instance p0, Ljava/lang/Thread;

    sget-object v0, Lj;->a:Lj;

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object p0, Lj;->a:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final c(IIIII)V
    .locals 1

    sget-object v0, Lj;->a:[[[I

    aget-object p0, v0, p0

    sget v0, Lj;->u:I

    aget-object p0, p0, v0

    const/4 v0, 0x0

    aput p1, p0, v0

    const/4 p1, 0x1

    aput p2, p0, p1

    const/4 p2, 0x2

    aput p3, p0, p2

    const/4 p2, 0x3

    aput p4, p0, p2

    sget p0, Lj;->u:I

    add-int/2addr p0, p1

    sput p0, Lj;->u:I

    return-void
.end method

.method private static c(IIIIII)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lj;->b(IIIIII)V

    return-void
.end method

.method static d()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    :try_start_0
    sget v1, Lj;->m:I

    if-ge v0, v1, :cond_0

    invoke-static {v0}, Lj;->e(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-boolean v0, La;->s:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {}, Lj;->e()V

    :cond_1
    sget-boolean v0, La;->s:Z

    if-ne v0, v1, :cond_2

    invoke-static {}, Lj;->e()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method static d(I)V
    .locals 2

    sget-boolean v0, Lj;->b:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-gez p0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lj;->a:[[B

    const/4 v1, 0x0

    aput-object v1, v0, p0

    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method private static d(IIIII)V
    .locals 6

    sget-object v0, Lj;->a:[[Ljavax/microedition/lcdui/Graphics;

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, p0

    const/4 v3, 0x4

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lj;->a:[[I

    aget-object v2, v2, p0

    const/4 v3, 0x7

    aget v2, v2, v3

    sget-object v3, Lj;->a:[[I

    aget-object v3, v3, p0

    const/16 v4, 0x8

    aget v3, v3, v4

    sput v3, Le;->h:I

    rem-int/2addr p1, v2

    if-gez p1, :cond_0

    add-int/2addr p1, v2

    :cond_0
    rem-int/2addr p2, v3

    if-gez p2, :cond_1

    add-int/2addr p2, v3

    :cond_1
    add-int v4, p1, p3

    if-le v4, v2, :cond_3

    add-int p3, p2, p4

    if-le p3, v3, :cond_2

    sub-int v5, v4, v2

    sub-int/2addr p3, v3

    invoke-static {v0, v1, v1, v5, p3}, La;->d(Ljavax/microedition/lcdui/Graphics;IIII)V

    invoke-static {p0, v1, v1, v5, p3}, Lj;->c(IIIII)V

    sub-int p3, v3, p2

    goto :goto_0

    :cond_2
    move p3, p4

    :goto_0
    sub-int/2addr v4, v2

    invoke-static {v0, v1, p2, v4, p3}, La;->d(Ljavax/microedition/lcdui/Graphics;IIII)V

    invoke-static {p0, v1, p2, v4, p3}, Lj;->c(IIIII)V

    sub-int p3, v2, p1

    :cond_3
    add-int v2, p2, p4

    if-le v2, v3, :cond_4

    sub-int/2addr v2, v3

    invoke-static {v0, p1, v1, p3, v2}, La;->d(Ljavax/microedition/lcdui/Graphics;IIII)V

    invoke-static {p0, p1, v1, p3, v2}, Lj;->c(IIIII)V

    sub-int p4, v3, p2

    :cond_4
    invoke-static {v0, p1, p2, p3, p4}, La;->d(Ljavax/microedition/lcdui/Graphics;IIII)V

    invoke-static {p0, p1, p2, p3, p4}, Lj;->c(IIIII)V

    sget p0, La;->aU:I

    sput p0, Le;->h:I

    return-void
.end method

.method private static e()V
    .locals 11

    sget-boolean v0, Lj;->b:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lj;->d:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lj;->d:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget v3, Lj;->m:I

    if-ge v2, v3, :cond_a

    sget-object v3, Lj;->j:[I

    invoke-static {v2, v3}, Lj;->b(I[I)V

    sget-object v3, Lj;->j:[I

    const/4 v4, 0x5

    aget v3, v3, v4

    if-lez v3, :cond_9

    sget-object v3, Lj;->d:[I

    aget v3, v3, v2

    const/4 v5, 0x2

    if-ne v3, v5, :cond_5

    :try_start_0
    sget-boolean v3, Lj;->b:Z

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    sget v3, Lj;->m:I

    if-ge v2, v3, :cond_4

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    invoke-interface {v3}, Ljavax/microedition/media/Player;->getState()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v6, 0x190

    if-eq v3, v6, :cond_5

    goto :goto_1

    :catch_0
    move-exception v3

    :cond_4
    :goto_1
    sget-object v3, Lj;->d:[I

    aput v0, v3, v2

    :cond_5
    :goto_2
    sget-object v3, Lj;->j:[I

    aget v3, v3, v4

    if-lez v3, :cond_9

    :try_start_1
    sget-object v3, Lj;->j:[I

    aget v3, v3, v1

    const/4 v6, 0x3

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    sget-object v3, Lj;->d:[I

    aget v3, v3, v2

    if-ne v3, v6, :cond_8

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    if-eqz v3, :cond_8

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    invoke-interface {v3}, Ljavax/microedition/media/Player;->start()V

    sget-object v3, Lj;->d:[I

    aput v5, v3, v2

    goto/16 :goto_5

    :pswitch_1
    sget-object v3, Lj;->d:[I

    aget v3, v3, v2

    if-ne v3, v5, :cond_8

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    if-eqz v3, :cond_8

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    invoke-interface {v3}, Ljavax/microedition/media/Player;->stop()V

    sget-object v3, Lj;->d:[I

    aput v6, v3, v2

    goto/16 :goto_5

    :pswitch_2
    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    if-eqz v3, :cond_8

    sget-object v3, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v3, v3, v2

    invoke-interface {v3}, Ljavax/microedition/media/Player;->stop()V

    sget-object v3, Lj;->d:[I

    aput v0, v3, v2

    goto :goto_4

    :pswitch_3
    sget-object v3, Lj;->j:[I

    aget v3, v3, v0

    sget-object v7, Lj;->j:[I

    aget v7, v7, v5

    sget-object v8, Lj;->j:[I

    const/4 v9, 0x4

    aget v8, v8, v9

    sget-object v9, Lj;->j:[I

    aget v6, v9, v6

    sget-boolean v9, La;->s:Z

    if-nez v9, :cond_8

    invoke-static {v2, v3, v7}, Lj;->b(III)V

    sget-boolean v9, La;->s:Z

    if-nez v9, :cond_8

    sget-object v9, Lj;->d:[I

    aget v9, v9, v2

    if-ne v9, v0, :cond_8

    sget-object v9, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v9, v9, v2

    if-nez v9, :cond_6

    goto :goto_5

    :cond_6
    if-nez v8, :cond_7

    sget-object v9, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v9, v9, v2

    const/4 v10, -0x1

    invoke-interface {v9, v10}, Ljavax/microedition/media/Player;->setLoopCount(I)V

    goto :goto_3

    :cond_7
    sget-object v9, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v9, v9, v2

    invoke-interface {v9, v8}, Ljavax/microedition/media/Player;->setLoopCount(I)V

    :goto_3
    sget-object v9, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v9, v9, v2

    invoke-interface {v9}, Ljavax/microedition/media/Player;->start()V

    sget-object v9, Lj;->d:[I

    aput v5, v9, v2

    sget-object v9, Lj;->e:[I

    aput v6, v9, v2

    sget-object v6, Lj;->f:[I

    aput v8, v6, v2

    sget-object v6, Lj;->c:[I

    aput v7, v6, v2

    sget-object v6, Lj;->b:[I

    aput v3, v6, v2

    goto :goto_5

    :goto_4
    :pswitch_4
    invoke-static {v2}, Lj;->h(I)V

    goto :goto_5

    :pswitch_5
    sget-object v3, Lj;->j:[I

    aget v3, v3, v0

    sget-object v6, Lj;->j:[I

    aget v6, v6, v5

    invoke-static {v2, v3, v6}, Lj;->b(III)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception v3

    :cond_8
    :goto_5
    sget-object v3, Lj;->j:[I

    invoke-static {v2, v3}, Lj;->b(I[I)V

    goto/16 :goto_2

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_a
    sput-boolean v1, Lj;->d:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static final e(I)V
    .locals 6

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v1, 0x4

    const/4 v2, -0x1

    const/4 v3, -0x1

    move v0, p0

    invoke-static/range {v0 .. v5}, Lj;->c(IIIIII)V

    return-void
.end method

.method static f(I)V
    .locals 0

    sget-boolean p0, Lj;->b:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/16 p0, 0x64

    sput p0, Lj;->n:I

    return-void
.end method

.method static g(I)V
    .locals 3

    sget-boolean p0, Lj;->e:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object p0, Lj;->a:[[I

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const/16 v1, 0xf

    aget p0, p0, v1

    and-int/lit16 p0, p0, 0x100

    const/16 v1, 0x9

    if-eqz p0, :cond_1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/4 v0, 0x1

    aput v0, p0, v1

    return-void

    :cond_1
    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/4 v2, -0x1

    aput v2, p0, v1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/16 v1, 0xa

    aput v2, p0, v1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/16 v1, 0xb

    aput v2, p0, v1

    sget-object p0, Lj;->a:[[I

    aget-object p0, p0, v0

    const/16 v0, 0xc

    aput v2, p0, v0

    return-void
.end method

.method private static h(I)V
    .locals 2

    sget-boolean v0, Lj;->b:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v0, v0, p0

    if-eqz v0, :cond_1

    sget-object v0, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v0, v0, p0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->stop()V

    sget-object v0, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v0, v0, p0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->deallocate()V

    sget-object v0, Lj;->a:[Ljavax/microedition/media/Player;

    aget-object v0, v0, p0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->close()V

    sget-object v0, Lj;->a:[Ljavax/microedition/media/Player;

    const/4 v1, 0x0

    aput-object v1, v0, p0

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_1
    sget-object v0, Lj;->d:[I

    const/4 v1, 0x0

    aput v1, v0, p0

    sget-object v0, Lj;->b:[I

    const/4 v1, -0x1

    aput v1, v0, p0

    return-void
.end method


# virtual methods
.method final a()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lj;->a:I

    iput v0, p0, Lj;->b:I

    sget v1, Lj;->f:I

    iput v1, p0, Lj;->c:I

    iput v0, p0, Lj;->d:I

    const/4 v1, 0x0

    iput-object v1, p0, Lj;->a:Le;

    iput v0, p0, Lj;->g:I

    iput v0, p0, Lj;->h:I

    const/4 v0, 0x1

    iput v0, p0, Lj;->i:I

    const/4 v1, -0x1

    iput v1, p0, Lj;->e:I

    iput-boolean v0, p0, Lj;->a:Z

    iput v1, p0, Lj;->k:I

    iput v1, p0, Lj;->j:I

    return-void
.end method

.method final a(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/4 p1, 0x6

    :goto_0
    iput p1, p0, Lj;->g:I

    return-void

    :pswitch_1
    const/4 p1, 0x7

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x4

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x5

    iput p1, p0, Lj;->g:I

    goto :goto_1

    :pswitch_4
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x1

    goto :goto_0

    :pswitch_6
    const/4 p1, 0x2

    goto :goto_0

    :pswitch_7
    const/4 p1, 0x0

    goto :goto_0

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method final a(II)V
    .locals 2

    iget-boolean v0, p0, Lj;->a:Z

    if-nez v0, :cond_0

    iget v0, p0, Lj;->c:I

    if-eq p1, v0, :cond_4

    :cond_0
    iput p1, p0, Lj;->c:I

    iget p1, p0, Lj;->c:I

    const/4 v0, 0x0

    if-gez p1, :cond_1

    goto :goto_2

    :cond_1
    iget p1, p0, Lj;->c:I

    if-ltz p1, :cond_2

    iget-object p1, p0, Lj;->a:Le;

    iget v1, p0, Lj;->c:I

    invoke-virtual {p1, v1}, Le;->a(I)I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-le v1, p1, :cond_3

    sub-int/2addr v1, p1

    goto :goto_1

    :cond_3
    iput v1, p0, Lj;->d:I

    iput v0, p0, Lj;->h:I

    :goto_2
    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lj;->i:I

    iput-boolean v0, p0, Lj;->a:Z

    :cond_4
    return-void
.end method

.method final a(Le;)V
    .locals 1

    iput-object p1, p0, Lj;->a:Le;

    if-eqz p1, :cond_0

    sget p1, Lj;->f:I

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lj;->a(II)V

    return-void

    :cond_0
    sget p1, Lj;->f:I

    iput p1, p0, Lj;->c:I

    return-void
.end method

.method final a()Z
    .locals 1

    iget v0, p0, Lj;->c:I

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget v0, p0, Lj;->i:I

    if-gez v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    iget-boolean v0, p0, Lj;->a:Z

    return v0
.end method

.method final b()V
    .locals 13

    iget v0, p0, Lj;->c:I

    if-gez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lj;->a:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget v0, p0, Lj;->k:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_3

    const/16 v0, 0xb

    invoke-static {v0, v2}, La;->b(IZ)V

    iget v0, p0, Lj;->k:I

    invoke-static {v0}, La;->j(I)V

    iget v0, p0, Lj;->j:I

    if-ne v0, v3, :cond_2

    goto :goto_0

    :cond_2
    throw v1

    :cond_3
    iget v0, p0, Lj;->j:I

    if-ne v0, v3, :cond_5

    :goto_0
    iget v0, p0, Lj;->e:I

    iget-object v4, p0, Lj;->a:Le;

    if-eq v0, v3, :cond_4

    invoke-virtual {v4}, Le;->g()I

    move-result v0

    iget-object v1, p0, Lj;->a:Le;

    iget v2, p0, Lj;->e:I

    invoke-virtual {v1, v2}, Le;->e(I)V

    iget-object v3, p0, Lj;->a:Le;

    sget-object v4, La;->a:Ljavax/microedition/lcdui/Graphics;

    iget v5, p0, Lj;->c:I

    iget v6, p0, Lj;->d:I

    iget v7, p0, Lj;->a:I

    iget v8, p0, Lj;->b:I

    iget v9, p0, Lj;->g:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    iget-object v1, p0, Lj;->a:Le;

    invoke-virtual {v1, v0}, Le;->e(I)V

    goto :goto_1

    :cond_4
    sget-object v5, La;->a:Ljavax/microedition/lcdui/Graphics;

    iget v6, p0, Lj;->c:I

    iget v7, p0, Lj;->d:I

    iget v8, p0, Lj;->a:I

    iget v9, p0, Lj;->b:I

    iget v10, p0, Lj;->g:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v4 .. v12}, Le;->a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    :goto_1
    sget v0, La;->ba:I

    and-int/lit16 v0, v0, -0x3de1

    sput v0, La;->ba:I

    return-void

    :cond_5
    const/16 v0, 0xa

    invoke-static {v0, v2}, La;->b(IZ)V

    throw v1
.end method

.method final b(I)V
    .locals 4

    iget-boolean v0, p0, Lj;->a:Z

    if-nez v0, :cond_7

    iget v0, p0, Lj;->c:I

    if-gez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p0, Lj;->c:I

    const/4 v1, 0x0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lj;->a:Le;

    iget v2, p0, Lj;->c:I

    iget v3, p0, Lj;->d:I

    invoke-virtual {v0, v2, v3}, Le;->a(II)I

    move-result v0

    sget v2, Lj;->l:I

    mul-int v0, v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return-void

    :cond_2
    iget v2, p0, Lj;->h:I

    if-lt v2, v0, :cond_6

    iget v2, p0, Lj;->h:I

    sub-int/2addr v2, v0

    iput v2, p0, Lj;->h:I

    iget v0, p0, Lj;->d:I

    iget-object v2, p0, Lj;->a:Le;

    iget v3, p0, Lj;->c:I

    invoke-virtual {v2, v3}, Le;->a(I)I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v0, v2, :cond_3

    iget v0, p0, Lj;->d:I

    add-int/2addr v0, v3

    iput v0, p0, Lj;->d:I

    goto :goto_1

    :cond_3
    iget v0, p0, Lj;->i:I

    if-nez v0, :cond_4

    iput-boolean v3, p0, Lj;->a:Z

    goto :goto_1

    :cond_4
    iget v0, p0, Lj;->i:I

    if-lez v0, :cond_5

    iget v0, p0, Lj;->i:I

    sub-int/2addr v0, v3

    iput v0, p0, Lj;->i:I

    :cond_5
    iput v1, p0, Lj;->d:I

    :cond_6
    :goto_1
    iget v0, p0, Lj;->h:I

    add-int/2addr v0, p1

    iput v0, p0, Lj;->h:I

    :cond_7
    :goto_2
    return-void
.end method

.method public final run()V
    .locals 2

    :goto_0
    sget-object v0, Lj;->a:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-static {}, Lj;->e()V

    const-wide/16 v0, 0x28

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    return-void
.end method
