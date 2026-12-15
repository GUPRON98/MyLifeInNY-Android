.class public Lcom/gameloft/mylifeinny/MainActivity$GameView;
.super Landroid/view/SurfaceView;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gameloft/mylifeinny/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GameView"
.end annotation


# instance fields
.field private final activity:Lcom/gameloft/mylifeinny/MainActivity;

.field private bitmapPaint:Landroid/graphics/Paint;

.field private blackPaint:Landroid/graphics/Paint;

.field private borderPaint:Landroid/graphics/Paint;

.field private cheatBgPaint:Landroid/graphics/Paint;

.field private cheatPressed:Z

.field private displayMode:I

.field private final drawMatrix:Landroid/graphics/Matrix;

.field private gameTouchPointerId:I

.field private final holder:Landroid/view/SurfaceHolder;

.field private innerBorderPaint:Landroid/graphics/Paint;

.field private final innerRect:Landroid/graphics/RectF;

.field private final rectCheatBtn:Landroid/graphics/RectF;

.field private final rectGame:Landroid/graphics/RectF;

.field private final rectSettingBtn:Landroid/graphics/RectF;

.field private renderThread:Ljava/lang/Thread;

.field private volatile running:Z

.field private settingBgPaint:Landroid/graphics/Paint;

.field private settingPressed:Z

.field private shinePaint:Landroid/graphics/Paint;

.field private final shineRect:Landroid/graphics/RectF;

.field private textPaint:Landroid/graphics/Paint;

.field private vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>(Lcom/gameloft/mylifeinny/MainActivity;)V
    .locals 3

    .line 487
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 460
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->running:Z

    .line 463
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawMatrix:Landroid/graphics/Matrix;

    .line 464
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    .line 466
    const/4 v1, 0x1

    iput v1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->displayMode:I

    .line 467
    const/4 v2, -0x1

    iput v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    .line 469
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    .line 470
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    .line 471
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerRect:Landroid/graphics/RectF;

    .line 472
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shineRect:Landroid/graphics/RectF;

    .line 483
    iput-boolean v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatPressed:Z

    .line 484
    iput-boolean v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingPressed:Z

    .line 488
    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->activity:Lcom/gameloft/mylifeinny/MainActivity;

    .line 489
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    iput-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    .line 490
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v2, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 492
    const-string v2, "ZUMA_PREFS_V1"

    invoke-virtual {p1, v2, v0}, Lcom/gameloft/mylifeinny/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 493
    const-string v2, "display_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->displayMode:I

    .line 496
    :try_start_0
    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Lcom/gameloft/mylifeinny/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->vibrator:Landroid/os/Vibrator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 497
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 499
    invoke-direct {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->initPaints()V

    .line 500
    return-void
.end method

.method private drawButtons(Landroid/graphics/Canvas;)V
    .locals 12

    .line 644
    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatBgPaint:Landroid/graphics/Paint;

    iget-boolean v5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatPressed:Z

    const-string v3, "\u26a1 CHEAT"

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawThemedPlaque(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Landroid/graphics/Paint;Z)V

    .line 645
    iget-object v8, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget-object v10, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingBgPaint:Landroid/graphics/Paint;

    iget-boolean v11, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingPressed:Z

    const-string v9, "\u2699 OPSI"

    move-object v6, p0

    move-object v7, v1

    invoke-direct/range {v6 .. v11}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawThemedPlaque(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Landroid/graphics/Paint;Z)V

    .line 646
    return-void
.end method

.method private drawThemedPlaque(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Landroid/graphics/Paint;Z)V
    .locals 5

    .line 649
    nop

    .line 650
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p1, p2, v0, v0, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 652
    nop

    .line 657
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shineRect:Landroid/graphics/RectF;

    .line 652
    const/high16 v1, 0x40000000    # 2.0f

    if-eqz p5, :cond_0

    .line 653
    invoke-virtual {p4, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 654
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    const p5, 0x44ffffff    # 2047.9999f

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 655
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shineRect:Landroid/graphics/RectF;

    iget-object p5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v0, v0, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 657
    :cond_0
    iget p5, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr p5, v1

    iget v2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v1

    iget v3, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p4, p5, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 658
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    const p5, 0x28ffffff

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 659
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shineRect:Landroid/graphics/RectF;

    iget-object p5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v0, v0, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 662
    :goto_0
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v0, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 663
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerRect:Landroid/graphics/RectF;

    iget p5, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr p5, v1

    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v1

    iget v2, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v1

    iget v3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v1

    invoke-virtual {p4, p5, v0, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 664
    iget-object p4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerRect:Landroid/graphics/RectF;

    const/high16 p5, 0x41000000    # 8.0f

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p5, p5, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 666
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p4

    iget-object p5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p5}, Landroid/graphics/Paint;->descent()F

    move-result p5

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    add-float/2addr p5, v0

    div-float/2addr p5, v1

    sub-float/2addr p4, p5

    .line 667
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object p5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 668
    return-void
.end method

.method private initPaints()V
    .locals 5

    .line 503
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->blackPaint:Landroid/graphics/Paint;

    .line 504
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->blackPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 505
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->blackPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 507
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->bitmapPaint:Landroid/graphics/Paint;

    .line 508
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 509
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 511
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatBgPaint:Landroid/graphics/Paint;

    .line 512
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 514
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingBgPaint:Landroid/graphics/Paint;

    .line 515
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 517
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->borderPaint:Landroid/graphics/Paint;

    .line 518
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->borderPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 519
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 520
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->borderPaint:Landroid/graphics/Paint;

    const v2, -0x22000001

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerBorderPaint:Landroid/graphics/Paint;

    .line 523
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerBorderPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 524
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerBorderPaint:Landroid/graphics/Paint;

    const v2, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 525
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->innerBorderPaint:Landroid/graphics/Paint;

    const v2, 0x66ffffff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 527
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    .line 528
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->shinePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 530
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    .line 531
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 532
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 533
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 534
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, -0x56000000

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 535
    return-void
.end method

.method private updateLayoutDimensions(II)V
    .locals 8

    .line 565
    if-lez p1, :cond_2

    if-gtz p2, :cond_0

    goto/16 :goto_1

    .line 570
    :cond_0
    iget v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->displayMode:I

    const/4 v1, 0x1

    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v3, 0x43700000    # 240.0f

    if-ne v0, v1, :cond_1

    .line 571
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float p2, p2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 573
    :cond_1
    int-to-float v0, p1

    div-float v1, v0, v3

    int-to-float p2, p2

    div-float v4, p2, v2

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 574
    mul-float v4, v1, v3

    .line 575
    mul-float v1, v1, v2

    .line 576
    sub-float/2addr v0, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    .line 577
    sub-float/2addr p2, v1

    div-float/2addr p2, v5

    .line 578
    iget-object v5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    add-float/2addr v4, v0

    add-float/2addr v1, p2

    invoke-virtual {v5, v0, p2, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 581
    :goto_0
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p2}, Landroid/graphics/Matrix;->reset()V

    .line 582
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v3

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v2

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 583
    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 585
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 586
    const/high16 v0, 0x42940000    # 74.0f

    mul-float v0, v0, p2

    .line 587
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float v1, v1, p2

    .line 588
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, p2

    .line 589
    const/high16 v3, 0x41000000    # 8.0f

    mul-float v3, v3, p2

    .line 590
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v4, v4, p2

    .line 592
    iget-object v5, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float v6, p1, v0

    sub-float/2addr v6, v2

    sub-float/2addr p1, v2

    add-float/2addr v1, v3

    invoke-virtual {v5, v6, v3, p1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 593
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v4

    sub-float/2addr v2, v0

    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v4

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 594
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->textPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41300000    # 11.0f

    mul-float p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 596
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatBgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v3, p2, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    const v6, -0x442688fa

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v5, -0x440a61f5

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 602
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingBgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v3, p2, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    const v6, -0x44fc965f

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v5, -0x44fd7b39

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 607
    return-void

    .line 565
    :cond_2
    :goto_1
    return-void
.end method

.method private vibrate(I)V
    .locals 3

    .line 671
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    .line 673
    :try_start_0
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->vibrator:Landroid/os/Vibrator;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 674
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 676
    :cond_0
    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    .line 680
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 681
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    .line 682
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 683
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    .line 684
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    .line 686
    iget-object v6, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x41000000    # 8.0f

    sub-float/2addr v6, v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    cmpl-float v6, v5, v6

    if-ltz v6, :cond_0

    iget-object v6, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v7

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_0

    iget-object v6, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    cmpl-float v6, v3, v6

    if-ltz v6, :cond_0

    iget-object v6, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectCheatBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v6, v7

    cmpg-float v6, v3, v6

    if-gtz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 688
    :goto_0
    iget-object v10, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    sub-float/2addr v10, v7

    cmpl-float v10, v5, v10

    if-ltz v10, :cond_1

    iget-object v10, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    add-float/2addr v10, v7

    cmpg-float v10, v5, v10

    if-gtz v10, :cond_1

    iget-object v10, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    sub-float/2addr v10, v7

    cmpl-float v10, v3, v10

    if-ltz v10, :cond_1

    iget-object v10, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectSettingBtn:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v10, v7

    cmpg-float v7, v3, v10

    if-gtz v7, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 691
    :goto_1
    const/16 v10, 0x14

    const/4 v11, 0x3

    const/4 v12, 0x6

    const/4 v13, 0x5

    if-eqz v6, :cond_6

    .line 692
    if-eqz v2, :cond_4

    if-ne v2, v13, :cond_2

    goto :goto_2

    .line 696
    :cond_2
    if-eq v2, v8, :cond_3

    if-eq v2, v12, :cond_3

    if-ne v2, v11, :cond_5

    .line 697
    :cond_3
    iput-boolean v9, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatPressed:Z

    goto :goto_3

    .line 693
    :cond_4
    :goto_2
    iput-boolean v8, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatPressed:Z

    .line 694
    invoke-direct {v0, v10}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->vibrate(I)V

    .line 695
    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->activity:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-virtual {v1}, Lcom/gameloft/mylifeinny/MainActivity;->showCheatDialog()V

    .line 699
    :cond_5
    :goto_3
    return v8

    .line 701
    :cond_6
    iput-boolean v9, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->cheatPressed:Z

    .line 704
    if-eqz v7, :cond_b

    .line 705
    if-eqz v2, :cond_9

    if-ne v2, v13, :cond_7

    goto :goto_4

    .line 709
    :cond_7
    if-eq v2, v8, :cond_8

    if-eq v2, v12, :cond_8

    if-ne v2, v11, :cond_a

    .line 710
    :cond_8
    iput-boolean v9, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingPressed:Z

    goto :goto_5

    .line 706
    :cond_9
    :goto_4
    iput-boolean v8, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingPressed:Z

    .line 707
    invoke-direct {v0, v10}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->vibrate(I)V

    .line 708
    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->activity:Lcom/gameloft/mylifeinny/MainActivity;

    invoke-virtual {v1}, Lcom/gameloft/mylifeinny/MainActivity;->showMenuDialog()V

    .line 712
    :cond_a
    :goto_5
    return v8

    .line 714
    :cond_b
    iput-boolean v9, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->settingPressed:Z

    .line 717
    sget-object v6, Ljavax/microedition/lcdui/Canvas;->currentInstance:Ljavax/microedition/lcdui/Canvas;

    .line 718
    if-eqz v6, :cond_12

    .line 722
    const/16 v10, 0x18f

    const/high16 v14, 0x43700000    # 240.0f

    const/16 v15, 0xef

    if-eqz v2, :cond_11

    if-ne v2, v13, :cond_c

    const/high16 v16, 0x43c80000    # 400.0f

    goto/16 :goto_7

    .line 729
    :cond_c
    const/4 v13, 0x2

    const/high16 v16, 0x43c80000    # 400.0f

    const/4 v7, -0x1

    if-ne v2, v13, :cond_e

    .line 730
    iget v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    if-eq v2, v7, :cond_12

    .line 731
    iget v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    .line 732
    if-ltz v2, :cond_d

    .line 733
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    iget-object v4, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    mul-float v3, v3, v14

    iget-object v4, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v15, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 734
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    mul-float v1, v1, v16

    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 735
    invoke-virtual {v6, v3, v1}, Ljavax/microedition/lcdui/Canvas;->dispatchPointerDragged(II)V

    .line 737
    :cond_d
    goto/16 :goto_8

    .line 738
    :cond_e
    if-eq v2, v8, :cond_10

    if-ne v2, v12, :cond_f

    goto :goto_6

    .line 745
    :cond_f
    if-ne v2, v11, :cond_12

    .line 746
    iget v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    if-ne v4, v1, :cond_12

    .line 747
    const/16 v1, 0x78

    const/16 v2, 0xc8

    invoke-virtual {v6, v1, v2}, Ljavax/microedition/lcdui/Canvas;->dispatchPointerReleased(II)V

    .line 748
    iput v7, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    goto :goto_8

    .line 739
    :cond_10
    :goto_6
    iget v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    if-ne v4, v1, :cond_12

    .line 740
    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v1

    mul-float v5, v5, v14

    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v5, v1

    float-to-int v1, v5

    invoke-static {v15, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 741
    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v2

    mul-float v3, v3, v16

    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v3, v2

    float-to-int v2, v3

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 742
    invoke-virtual {v6, v1, v2}, Ljavax/microedition/lcdui/Canvas;->dispatchPointerReleased(II)V

    .line 743
    iput v7, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    .line 744
    goto :goto_8

    .line 722
    :cond_11
    const/high16 v16, 0x43c80000    # 400.0f

    .line 723
    :goto_7
    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v1, v5, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 724
    iput v4, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->gameTouchPointerId:I

    .line 725
    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v1

    mul-float v5, v5, v14

    iget-object v1, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v5, v1

    float-to-int v1, v5

    invoke-static {v15, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 726
    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v2

    mul-float v3, v3, v16

    iget-object v2, v0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->rectGame:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v3, v2

    float-to-int v2, v3

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 727
    invoke-virtual {v6, v1, v2}, Ljavax/microedition/lcdui/Canvas;->dispatchPointerPressed(II)V

    .line 728
    nop

    .line 752
    :cond_12
    :goto_8
    return v8
.end method

.method public run()V
    .locals 8

    .line 611
    nop

    :goto_0
    iget-boolean v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->running:Z

    if-eqz v0, :cond_4

    .line 612
    nop

    .line 614
    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 615
    if-eqz v2, :cond_1

    .line 616
    :try_start_1
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->blackPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 618
    sget-object v0, Ljavax/microedition/lcdui/Canvas;->displayBitmap:Landroid/graphics/Bitmap;

    .line 619
    if-eqz v0, :cond_0

    .line 620
    sget-object v1, Ljavax/microedition/lcdui/Canvas;->swapLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 621
    :try_start_2
    iget-object v3, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 622
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0

    .line 625
    :cond_0
    :goto_1
    invoke-direct {p0, v2}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->drawButtons(Landroid/graphics/Canvas;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 627
    :catchall_1
    move-exception v0

    move-object v1, v2

    goto :goto_4

    .line 630
    :cond_1
    :goto_2
    if-eqz v2, :cond_2

    .line 632
    :try_start_4
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    .line 633
    :catchall_2
    move-exception v0

    :goto_3
    goto :goto_5

    .line 627
    :catchall_3
    move-exception v0

    .line 628
    :goto_4
    :try_start_5
    const-string v2, "MyLifeInNY"

    const-string v3, "Render loop error"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 630
    if-eqz v1, :cond_2

    .line 632
    :try_start_6
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    .line 638
    :cond_2
    :goto_5
    const-wide/16 v0, 0x10

    :try_start_7
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_0

    .line 639
    :goto_6
    goto :goto_7

    :catch_0
    move-exception v0

    goto :goto_6

    .line 640
    :goto_7
    goto :goto_0

    .line 630
    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_3

    .line 632
    :try_start_8
    iget-object v0, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_8

    .line 633
    :catchall_5
    move-exception v0

    :goto_8
    nop

    .line 635
    :cond_3
    throw v2

    .line 641
    :cond_4
    return-void
.end method

.method public setDisplayMode(I)V
    .locals 1

    .line 538
    iput p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->displayMode:I

    .line 539
    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->getHeight()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->updateLayoutDimensions(II)V

    .line 540
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 551
    invoke-direct {p0, p3, p4}, Lcom/gameloft/mylifeinny/MainActivity$GameView;->updateLayoutDimensions(II)V

    .line 552
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 544
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->running:Z

    .line 545
    new-instance p1, Ljava/lang/Thread;

    const-string v0, "Zuma_RenderThread"

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->renderThread:Ljava/lang/Thread;

    .line 546
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->renderThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 547
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 556
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->running:Z

    .line 558
    :try_start_0
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->renderThread:Ljava/lang/Thread;

    if-eqz p1, :cond_0

    .line 559
    iget-object p1, p0, Lcom/gameloft/mylifeinny/MainActivity$GameView;->renderThread:Ljava/lang/Thread;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 561
    :catch_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    .line 562
    return-void
.end method
