.class final Lcom/zellolab/research/ResearchVoiceBiquad;
.super Ljava/lang/Object;
.source "ResearchVoiceBiquad.java"


# static fields
.field static final HIGH:I = 0x1

.field static final HIGH_SHELF:I = 0x4

.field static final LOW:I = 0x0

.field static final LOW_SHELF:I = 0x3

.field static final PEAK:I = 0x2


# instance fields
.field private a1:D

.field private a2:D

.field private b0:D

.field private b1:D

.field private b2:D

.field private d0:D

.field private d1:D

.field private d2:D

.field private d3:D

.field private d4:D

.field private remaining:I

.field private t0:D

.field private t1:D

.field private t2:D

.field private t3:D

.field private t4:D

.field private z1:D

.field private z2:D


# direct methods
.method constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t0:D

    return-void
.end method


# virtual methods
.method configure(IDDDIZ)V
    .locals 27

    .line 9
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p8

    int-to-double v3, v2

    const-wide v5, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v5, v3

    move-wide/from16 v7, p2

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide/high16 v7, 0x402e000000000000L    # 15.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    const-wide v7, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v5, v7

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    .line 10
    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double v9, p6, v7

    div-double v9, v5, v9

    const-wide/high16 v11, 0x4044000000000000L    # 40.0

    div-double v11, p4, v11

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    mul-double/2addr v13, v7

    mul-double/2addr v13, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    div-double/2addr v13, v5

    .line 12
    const/4 v5, 0x1

    const-wide/high16 v15, -0x4000000000000000L    # -2.0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    if-nez v1, :cond_0

    sub-double v11, v17, v3

    div-double v6, v11, v7

    add-double v13, v9, v17

    mul-double/2addr v3, v15

    sub-double v17, v17, v9

    move-wide v15, v11

    move-wide v11, v6

    goto/16 :goto_0

    .line 13
    :cond_0
    if-ne v1, v5, :cond_1

    add-double v11, v3, v17

    div-double v6, v11, v7

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    sub-double/2addr v11, v3

    add-double v13, v9, v17

    mul-double/2addr v3, v15

    sub-double v17, v17, v9

    move-wide v15, v11

    move-wide v11, v6

    goto :goto_0

    .line 14
    :cond_1
    const/4 v6, 0x2

    if-ne v1, v6, :cond_2

    mul-double v6, v9, v11

    add-double v13, v6, v17

    mul-double/2addr v3, v15

    sub-double v6, v17, v6

    div-double/2addr v9, v11

    add-double v11, v9, v17

    sub-double v17, v17, v9

    move-wide v15, v11

    move-wide v11, v6

    move-wide v6, v13

    move-wide v13, v15

    move-wide v15, v3

    goto :goto_0

    .line 15
    :cond_2
    const/4 v6, 0x3

    if-ne v1, v6, :cond_3

    .line 16
    add-double v9, v11, v17

    sub-double v17, v11, v17

    mul-double v19, v17, v3

    sub-double v21, v9, v19

    add-double v23, v21, v13

    mul-double v23, v23, v11

    mul-double/2addr v7, v11

    mul-double/2addr v3, v9

    sub-double v25, v17, v3

    mul-double v6, v7, v25

    sub-double v21, v21, v13

    mul-double v11, v11, v21

    .line 17
    add-double v9, v9, v19

    add-double v19, v9, v13

    add-double v17, v17, v3

    mul-double v3, v17, v15

    sub-double v17, v9, v13

    move-wide v15, v6

    move-wide/from16 v13, v19

    move-wide/from16 v6, v23

    goto :goto_0

    .line 19
    :cond_3
    add-double v9, v11, v17

    sub-double v17, v11, v17

    mul-double v19, v17, v3

    add-double v21, v9, v19

    add-double v23, v21, v13

    mul-double v23, v23, v11

    mul-double/2addr v15, v11

    mul-double/2addr v3, v9

    add-double v25, v17, v3

    mul-double v15, v15, v25

    sub-double v21, v21, v13

    mul-double v11, v11, v21

    .line 20
    sub-double v9, v9, v19

    add-double v19, v9, v13

    sub-double v17, v17, v3

    mul-double v3, v17, v7

    sub-double v17, v9, v13

    move-wide/from16 v13, v19

    move-wide/from16 v6, v23

    .line 22
    :goto_0
    div-double/2addr v6, v13

    iput-wide v6, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t0:D

    div-double v6, v15, v13

    iput-wide v6, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t1:D

    div-double/2addr v11, v13

    iput-wide v11, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t2:D

    div-double/2addr v3, v13

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t3:D

    div-double v3, v17, v13

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t4:D

    .line 23
    if-eqz p9, :cond_4

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t0:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t1:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t2:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t3:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t4:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->z2:D

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->z1:D

    const/4 v1, 0x0

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    goto :goto_1

    .line 24
    :cond_4
    div-int/lit8 v1, v2, 0x64

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t0:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    sub-double/2addr v1, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->d0:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t1:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    sub-double/2addr v1, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->d1:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t2:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    sub-double/2addr v1, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->d2:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t3:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    sub-double/2addr v1, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->d3:D

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->t4:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    sub-double/2addr v1, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceBiquad;->d4:D

    .line 25
    :goto_1
    return-void
.end method

.method sample(F)F
    .locals 8

    .line 27
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->d0:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->d1:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->d2:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->d3:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->d4:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->remaining:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t0:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t1:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t2:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t3:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->t4:D

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    .line 28
    :cond_0
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b0:D

    float-to-double v2, p1

    mul-double/2addr v0, v2

    iget-wide v4, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z1:D

    add-double/2addr v0, v4

    iget-wide v4, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b1:D

    mul-double/2addr v4, v2

    iget-wide v6, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a1:D

    mul-double/2addr v6, v0

    sub-double/2addr v4, v6

    iget-wide v6, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z2:D

    add-double/2addr v4, v6

    iput-wide v4, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z1:D

    iget-wide v4, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->b2:D

    mul-double/2addr v4, v2

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->a2:D

    mul-double/2addr v2, v0

    sub-double/2addr v4, v2

    iput-wide v4, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z2:D

    .line 29
    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z1:D

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3bc79ca10c924223L    # 1.0E-20

    cmpg-double p1, v2, v4

    const-wide/16 v2, 0x0

    if-gez p1, :cond_1

    iput-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z1:D

    :cond_1
    iget-wide v6, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z2:D

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double p1, v6, v4

    if-gez p1, :cond_2

    iput-wide v2, p0, Lcom/zellolab/research/ResearchVoiceBiquad;->z2:D

    .line 30
    :cond_2
    double-to-float p1, v0

    return p1
.end method
