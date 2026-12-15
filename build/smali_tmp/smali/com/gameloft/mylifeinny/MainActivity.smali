.class public Lcom/gameloft/mylifeinny/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gameloft/mylifeinny/MainActivity$GameView;
    }
.end annotation


# static fields
.field private static final PREFS_NAME:Ljava/lang/String; = "ZUMA_PREFS_V1"

.field private static final TAG:Ljava/lang/String; = "MyLifeInNY"


# instance fields
.field private displayMode:I

.field private gameView:Lcom/gameloft/mylifeinny/MainActivity$GameView;

.field private midlet:Ljavax/microedition/midlet/MIDlet;

.field private orientationMode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 42
    const/4 v0, 0x1

    iput v0, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    .line 44
    iput v0, p0, Lcom/gameloft/mylifeinny/MainActivity;->displayMode:I

    return-void
.end method

.method static synthetic access$000(Lcom/gameloft/mylifeinny/MainActivity;)Ljavax/microedition/midlet/MIDlet;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/gameloft/mylifeinny/MainActivity;->midlet:Ljavax/microedition/midlet/MIDlet;

    return-object p0
.end method

.method static synthetic access$002(Lcom/gameloft/mylifeinny/MainActivity;Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/midlet/MIDlet;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->midlet:Ljavax/microedition/midlet/MIDlet;

    return-object p1
.end method

.method static synthetic access$100(Lcom/gameloft/mylifeinny/MainActivity;)I
    .locals 0

    .line 35
    iget p0, p0, Lcom/gameloft/mylifeinny/MainActivity;->displayMode:I

    return p0
.end method

.method static synthetic access$102(Lcom/gameloft/mylifeinny/MainActivity;I)I
    .locals 0

    .line 35
    iput p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->displayMode:I

    return p1
.end method

.method static synthetic access$200(Lcom/gameloft/mylifeinny/MainActivity;)I
    .locals 0

    .line 35
    iget p0, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    return p0
.end method

.method static synthetic access$202(Lcom/gameloft/mylifeinny/MainActivity;I)I
    .locals 0

    .line 35
    iput p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    return p1
.end method

.method static synthetic access$300(Lcom/gameloft/mylifeinny/MainActivity;)Lcom/gameloft/mylifeinny/MainActivity$GameView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/gameloft/mylifeinny/MainActivity;->gameView:Lcom/gameloft/mylifeinny/MainActivity$GameView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/gameloft/mylifeinny/MainActivity;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->cheatSetLives(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/gameloft/mylifeinny/MainActivity;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->cheatAddScore(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/gameloft/mylifeinny/MainActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/gameloft/mylifeinny/MainActivity;->cheatSultanMode()V

    return-void
.end method

.method static synthetic access$700(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/gameloft/mylifeinny/MainActivity;->findIntField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/gameloft/mylifeinny/MainActivity;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->tapKey(I)V

    return-void
.end method

.method private cheatAddScore(I)V
    .locals 2

    .line 273
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gameloft/mylifeinny/MainActivity$5;

    invoke-direct {v1, p0, p1}, Lcom/gameloft/mylifeinny/MainActivity$5;-><init>(Lcom/gameloft/mylifeinny/MainActivity;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 287
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 288
    return-void
.end method

.method private cheatSetLives(I)V
    .locals 2

    .line 255
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gameloft/mylifeinny/MainActivity$4;

    invoke-direct {v1, p0, p1}, Lcom/gameloft/mylifeinny/MainActivity$4;-><init>(Lcom/gameloft/mylifeinny/MainActivity;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 269
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 270
    return-void
.end method

.method private cheatSultanMode()V
    .locals 2

    .line 291
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gameloft/mylifeinny/MainActivity$6;

    invoke-direct {v1, p0}, Lcom/gameloft/mylifeinny/MainActivity$6;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 307
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 308
    return-void
.end method

.method private findIntField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 245
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 246
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_0

    .line 247
    const/4 p1, 0x1

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 248
    return-object v2

    .line 245
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 251
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private hideSystemUI()V
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 128
    nop

    .line 129
    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 137
    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 1

    .line 311
    new-instance v0, Lcom/gameloft/mylifeinny/MainActivity$7;

    invoke-direct {v0, p0, p1}, Lcom/gameloft/mylifeinny/MainActivity$7;-><init>(Lcom/gameloft/mylifeinny/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/gameloft/mylifeinny/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 317
    return-void
.end method

.method private tapKey(I)V
    .locals 2

    .line 349
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gameloft/mylifeinny/MainActivity$9;

    invoke-direct {v1, p0, p1}, Lcom/gameloft/mylifeinny/MainActivity$9;-><init>(Lcom/gameloft/mylifeinny/MainActivity;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 363
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 364
    return-void
.end method

.method private translateKeyCode(I)I
    .locals 5

    .line 391
    const/16 v0, 0x38

    const/16 v1, 0x36

    const/16 v2, 0x35

    const/16 v3, 0x34

    const/16 v4, 0x32

    sparse-switch p1, :sswitch_data_0

    .line 429
    const/4 p1, 0x0

    return p1

    .line 412
    :sswitch_0
    const/4 p1, -0x6

    return p1

    .line 416
    :sswitch_1
    const/4 p1, -0x7

    return p1

    .line 408
    :sswitch_2
    return v2

    .line 403
    :sswitch_3
    return v1

    .line 400
    :sswitch_4
    return v3

    .line 397
    :sswitch_5
    return v0

    .line 394
    :sswitch_6
    return v4

    .line 428
    :sswitch_7
    const/16 p1, 0x23

    return p1

    .line 427
    :sswitch_8
    const/16 p1, 0x2a

    return p1

    .line 426
    :sswitch_9
    const/16 p1, 0x39

    return p1

    .line 425
    :sswitch_a
    return v0

    .line 424
    :sswitch_b
    const/16 p1, 0x37

    return p1

    .line 423
    :sswitch_c
    return v1

    .line 422
    :sswitch_d
    return v2

    .line 421
    :sswitch_e
    return v3

    .line 420
    :sswitch_f
    const/16 p1, 0x33

    return p1

    .line 419
    :sswitch_10
    return v4

    .line 418
    :sswitch_11
    const/16 p1, 0x31

    return p1

    .line 417
    :sswitch_12
    const/16 p1, 0x30

    return p1

    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_12
        0x8 -> :sswitch_11
        0x9 -> :sswitch_10
        0xa -> :sswitch_f
        0xb -> :sswitch_e
        0xc -> :sswitch_d
        0xd -> :sswitch_c
        0xe -> :sswitch_b
        0xf -> :sswitch_a
        0x10 -> :sswitch_9
        0x11 -> :sswitch_8
        0x12 -> :sswitch_7
        0x13 -> :sswitch_6
        0x14 -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_3
        0x17 -> :sswitch_2
        0x1d -> :sswitch_4
        0x20 -> :sswitch_3
        0x21 -> :sswitch_1
        0x2d -> :sswitch_0
        0x2f -> :sswitch_5
        0x33 -> :sswitch_6
        0x3e -> :sswitch_2
        0x42 -> :sswitch_2
        0x52 -> :sswitch_0
        0x60 -> :sswitch_2
        0x61 -> :sswitch_1
        0x63 -> :sswitch_0
        0x6f -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method public applyOrientation(I)V
    .locals 2

    .line 108
    iput p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    .line 109
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 110
    invoke-virtual {p0, v0}, Lcom/gameloft/mylifeinny/MainActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 111
    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 112
    invoke-virtual {p0, v1}, Lcom/gameloft/mylifeinny/MainActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 114
    :cond_1
    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->setRequestedOrientation(I)V

    .line 116
    :goto_0
    const-string p1, "ZUMA_PREFS_V1"

    invoke-virtual {p0, p1, v0}, Lcom/gameloft/mylifeinny/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    .line 117
    const-string v1, "orientation_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 118
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 153
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->showMenuDialog()V

    .line 154
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 48
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    const-string p1, "ZUMA_PREFS_V1"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/gameloft/mylifeinny/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 51
    const-string v1, "orientation_mode"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    .line 52
    const-string v1, "display_mode"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->displayMode:I

    .line 53
    iget p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->orientationMode:I

    invoke-virtual {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->applyOrientation(I)V

    .line 55
    invoke-virtual {p0, v2}, Lcom/gameloft/mylifeinny/MainActivity;->requestWindowFeature(I)Z

    .line 56
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x400

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 58
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 60
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_0

    .line 61
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 65
    :cond_0
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Ljavax/microedition/lcdui/ResourceLoader;->appContext:Landroid/content/Context;

    .line 66
    const-string p1, "microedition.locale"

    const-string v1, "en"

    invoke-static {p1, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    const-string p1, "microedition.platform"

    const-string v1, "SamsungS8000"

    invoke-static {p1, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 70
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "rms"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 72
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 73
    if-eqz p1, :cond_2

    .line 74
    array-length v1, p1

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v2, p1, v0

    .line 75
    new-instance v3, Ljava/io/File;

    const-string v4, "1.rec"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    .line 77
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 82
    :catchall_0
    move-exception p1

    :cond_2
    nop

    .line 84
    new-instance p1, Lcom/gameloft/mylifeinny/MainActivity$GameView;

    invoke-direct {p1, p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->gameView:Lcom/gameloft/mylifeinny/MainActivity$GameView;

    .line 85
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity;->gameView:Lcom/gameloft/mylifeinny/MainActivity$GameView;

    invoke-virtual {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->setContentView(Landroid/view/View;)V

    .line 88
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/gameloft/mylifeinny/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/gameloft/mylifeinny/MainActivity$1;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 104
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 105
    return-void
.end method

.method protected onDestroy()V
    .locals 6

    .line 141
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 142
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity;->midlet:Ljavax/microedition/midlet/MIDlet;

    if-eqz v0, :cond_0

    .line 144
    :try_start_0
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity;->midlet:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "destroyApp"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 145
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 146
    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity;->midlet:Ljavax/microedition/midlet/MIDlet;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 147
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 149
    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 368
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 369
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity;->showMenuDialog()V

    .line 370
    return v1

    .line 372
    :cond_0
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->translateKeyCode(I)I

    move-result v0

    .line 373
    if-eqz v0, :cond_1

    .line 374
    invoke-virtual {p0, v0, v1}, Lcom/gameloft/mylifeinny/MainActivity;->sendKeyToGame(IZ)V

    .line 375
    return v1

    .line 377
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 382
    invoke-direct {p0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->translateKeyCode(I)I

    move-result v0

    .line 383
    if-eqz v0, :cond_0

    .line 384
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/gameloft/mylifeinny/MainActivity;->sendKeyToGame(IZ)V

    .line 385
    const/4 p1, 0x1

    return p1

    .line 387
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 0

    .line 122
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 123
    invoke-direct {p0}, Lcom/gameloft/mylifeinny/MainActivity;->hideSystemUI()V

    .line 124
    return-void
.end method

.method public sendKeyToGame(IZ)V
    .locals 3

    .line 434
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->currentInstance:Ljavax/microedition/lcdui/Canvas;

    .line 435
    if-eqz v0, :cond_0

    .line 436
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/gameloft/mylifeinny/MainActivity$10;

    invoke-direct {v2, p0, p2, v0, p1}, Lcom/gameloft/mylifeinny/MainActivity$10;-><init>(Lcom/gameloft/mylifeinny/MainActivity;ZLjavax/microedition/lcdui/Canvas;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 449
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 451
    :cond_0
    return-void
.end method

.method public showCheatDialog()V
    .locals 1

    .line 211
    new-instance v0, Lcom/gameloft/mylifeinny/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/gameloft/mylifeinny/MainActivity$3;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/gameloft/mylifeinny/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 242
    return-void
.end method

.method public showKeysDialog()V
    .locals 1

    .line 320
    new-instance v0, Lcom/gameloft/mylifeinny/MainActivity$8;

    invoke-direct {v0, p0}, Lcom/gameloft/mylifeinny/MainActivity$8;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/gameloft/mylifeinny/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 346
    return-void
.end method

.method public showMenuDialog()V
    .locals 1

    .line 157
    new-instance v0, Lcom/gameloft/mylifeinny/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/gameloft/mylifeinny/MainActivity$2;-><init>(Lcom/gameloft/mylifeinny/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/gameloft/mylifeinny/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 208
    return-void
.end method
