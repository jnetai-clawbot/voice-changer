.class final Lcom/zellolab/research/ResearchVoiceCharacter;
.super Ljava/lang/Object;
.source "ResearchVoiceCharacter.java"


# instance fields
.field private available:I

.field private bits:I

.field private final captured:[F

.field private depth:F

.field private gap:I

.field private grain:I

.field private grainAt:I

.field private grainSize:I

.field private grainStart:I

.field private final high:Lcom/zellolab/research/ResearchVoiceBiquad;

.field private final history:[F

.field private final low:Lcom/zellolab/research/ResearchVoiceBiquad;

.field private mix:F

.field private mode:I

.field private params:Lcom/zellolab/research/ResearchVoiceParameters;

.field private phase:D

.field private rate:I

.field private repeat:I

.field private repeats:I

.field private final resonance:Lcom/zellolab/research/ResearchVoiceBiquad;

.field private smooth:F

.field private speed:F

.field private targetMix:F

.field private wait:I

.field private write:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->high:Lcom/zellolab/research/ResearchVoiceBiquad;

    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->low:Lcom/zellolab/research/ResearchVoiceBiquad;

    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->resonance:Lcom/zellolab/research/ResearchVoiceBiquad;

    .line 8
    const v0, 0x8000

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    .line 9
    const/16 v0, 0x2d00

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->captured:[F

    return-void
.end method

.method static repaired(I)Z
    .locals 1

    .line 14
    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/16 v0, 0x17

    if-eq p0, v0, :cond_1

    const/16 v0, 0x18

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x22

    if-eq p0, v0, :cond_1

    const/16 v0, 0x23

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private tap(D)F
    .locals 4

    .line 30
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    int-to-double v0, v0

    sub-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    int-to-double v2, p1

    sub-double/2addr v0, v2

    double-to-float p2, v0

    .line 31
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    and-int/lit16 v1, p1, 0x7fff

    aget v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    add-int/lit8 p1, p1, 0x1

    and-int/lit16 p1, p1, 0x7fff

    aget p1, v1, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method configure(IILcom/zellolab/research/ResearchVoiceParameters;Z)V
    .locals 18

    .line 16
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v9, p2

    move-object/from16 v12, p3

    if-nez p4, :cond_0

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    if-ne v2, v1, :cond_0

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->rate:I

    if-ne v2, v9, :cond_0

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->same(Lcom/zellolab/research/ResearchVoiceParameters;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 17
    :cond_0
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    const/4 v3, 0x1

    const/4 v13, 0x0

    const/16 v4, 0xf

    const/16 v5, 0xe

    if-eqz v2, :cond_2

    invoke-virtual {v12, v5}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    iget-object v6, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-virtual {v6, v5}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v6

    if-ne v2, v6, :cond_2

    invoke-virtual {v12, v4}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    iget-object v6, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-virtual {v6, v4}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v6

    if-eq v2, v6, :cond_1

    goto :goto_0

    :cond_1
    move v14, v13

    goto :goto_1

    :cond_2
    :goto_0
    move v14, v3

    .line 18
    :goto_1
    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    iput v9, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->rate:I

    iput-object v12, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    int-to-float v2, v9

    const v6, 0x3c23d70a    # 0.01f

    mul-float/2addr v2, v6

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v6, v2

    iput v6, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->smooth:F

    const/16 v2, 0xb

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v2, v6

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->targetMix:F

    .line 19
    const/16 v2, 0xc

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v6

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->speed:F

    const/16 v2, 0xd

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-float v2, v2

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->depth:F

    invoke-virtual {v12, v5}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    mul-int/2addr v2, v9

    div-int/lit16 v2, v2, 0x3e8

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainSize:I

    .line 20
    invoke-virtual {v12, v4}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeats:I

    const/16 v2, 0x10

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x5

    rsub-int v2, v2, 0x28a

    mul-int/2addr v2, v9

    div-int/lit16 v2, v2, 0x3e8

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->gap:I

    const/16 v2, 0x11

    invoke-virtual {v12, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->bits:I

    .line 21
    const/16 v2, 0x22

    const/16 v15, 0x23

    if-eq v1, v2, :cond_6

    if-ne v1, v15, :cond_3

    goto :goto_3

    .line 25
    :cond_3
    const/16 v2, 0x17

    if-eq v1, v2, :cond_4

    const/16 v3, 0x18

    if-ne v1, v3, :cond_a

    :cond_4
    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->high:Lcom/zellolab/research/ResearchVoiceBiquad;

    if-ne v1, v2, :cond_5

    const-wide v1, 0x4051800000000000L    # 70.0

    goto :goto_2

    :cond_5
    const-wide v1, 0x4055400000000000L    # 85.0

    :goto_2
    const-wide/16 v5, 0x0

    const-wide v7, 0x3fe69fbe76c8b439L    # 0.707

    move-wide/from16 v16, v1

    move-object v1, v3

    move-wide/from16 v3, v16

    const/4 v2, 0x1

    move/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    goto :goto_7

    .line 22
    :cond_6
    :goto_3
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->high:Lcom/zellolab/research/ResearchVoiceBiquad;

    if-ne v1, v15, :cond_7

    const-wide v3, 0x4077c00000000000L    # 380.0

    goto :goto_4

    :cond_7
    const-wide v3, 0x4072c00000000000L    # 300.0

    :goto_4
    move-wide v4, v3

    const-wide/16 v6, 0x0

    const-wide v8, 0x3fe69fbe76c8b439L    # 0.707

    const/4 v3, 0x1

    move/from16 v10, p2

    move/from16 v11, p4

    invoke-virtual/range {v2 .. v11}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    .line 23
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->low:Lcom/zellolab/research/ResearchVoiceBiquad;

    const/16 v3, 0x13

    invoke-virtual {v12, v3}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v3

    int-to-double v4, v3

    const/4 v3, 0x0

    invoke-virtual/range {v2 .. v11}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    .line 24
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->resonance:Lcom/zellolab/research/ResearchVoiceBiquad;

    const/16 v3, 0x12

    invoke-virtual {v12, v3}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v3

    int-to-double v3, v3

    if-ne v1, v15, :cond_8

    const-wide/high16 v5, 0x4020000000000000L    # 8.0

    goto :goto_5

    :cond_8
    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    :goto_5
    if-ne v1, v15, :cond_9

    const-wide v7, 0x400199999999999aL    # 2.2

    goto :goto_6

    :cond_9
    const-wide v7, 0x3ff199999999999aL    # 1.1

    :goto_6
    move-object v1, v2

    const/4 v2, 0x2

    move/from16 v9, p2

    move/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    .line 26
    :cond_a
    :goto_7
    if-eqz p4, :cond_b

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainStart:I

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->available:I

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->gap:I

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->targetMix:F

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    goto :goto_8

    .line 27
    :cond_b
    if-eqz v14, :cond_c

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->gap:I

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    .line 28
    :cond_c
    :goto_8
    return-void
.end method

.method sample(F)F
    .locals 21

    .line 34
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    invoke-static {v2}, Lcom/zellolab/research/ResearchVoiceCharacter;->repaired(I)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 35
    :cond_0
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0x17

    if-eq v2, v3, :cond_b

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0x18

    if-ne v2, v3, :cond_1

    goto/16 :goto_3

    .line 36
    :cond_1
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->targetMix:F

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    sub-float/2addr v3, v4

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->smooth:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    .line 37
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0x22

    if-eq v2, v3, :cond_a

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0x23

    if-ne v2, v3, :cond_2

    goto/16 :goto_2

    .line 41
    :cond_2
    nop

    .line 42
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0x1f

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v2, v3, :cond_5

    .line 43
    nop

    .line 44
    const/4 v2, 0x0

    :goto_0
    if-ge v7, v6, :cond_3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->rate:I

    int-to-double v9, v3

    mul-int/lit8 v3, v7, 0x7

    add-int/lit8 v3, v3, 0x11

    int-to-double v11, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->depth:F

    float-to-double v13, v3

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v15, 0x3f800000    # 1.0f

    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    move/from16 v16, v3

    move-wide/from16 v17, v4

    int-to-double v3, v7

    const-wide v19, 0x4000c152382d574aL    # 2.09439510239

    mul-double v3, v3, v19

    add-double v4, v17, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v13, v3

    add-double/2addr v11, v13

    mul-double/2addr v9, v11

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v9, v3

    invoke-direct {v0, v9, v10}, Lcom/zellolab/research/ResearchVoiceCharacter;->tap(D)F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 45
    :cond_3
    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x40400000    # 3.0f

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    iget v5, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->speed:F

    float-to-double v5, v5

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v5, v9

    iget v7, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->rate:I

    int-to-double v11, v7

    div-double/2addr v5, v11

    add-double/2addr v3, v5

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    cmpl-double v3, v3, v9

    if-ltz v3, :cond_4

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    sub-double/2addr v3, v9

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->phase:D

    .line 46
    :cond_4
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    sub-float v5, v15, v3

    mul-float v3, v1, v5

    iget v5, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    mul-float/2addr v5, v4

    div-float v5, v5, v16

    mul-float/2addr v2, v5

    add-float/2addr v3, v2

    .line 47
    goto/16 :goto_1

    :cond_5
    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x40400000    # 3.0f

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mode:I

    const/16 v3, 0xc

    if-ne v2, v3, :cond_8

    .line 48
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    if-nez v2, :cond_6

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    if-lez v2, :cond_6

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    sub-int/2addr v2, v8

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    .line 49
    :cond_6
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    if-nez v2, :cond_7

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    if-gtz v2, :cond_7

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->available:I

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainSize:I

    if-lt v2, v3, :cond_7

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    if-lez v2, :cond_7

    .line 50
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainSize:I

    sub-int/2addr v2, v3

    and-int/lit16 v2, v2, 0x7fff

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainStart:I

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainSize:I

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeats:I

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    iput v7, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    .line 51
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    array-length v3, v3

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainStart:I

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 52
    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainStart:I

    iget-object v5, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->captured:[F

    invoke-static {v3, v4, v5, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    if-ge v2, v3, :cond_7

    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->captured:[F

    iget v5, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    sub-int/2addr v5, v2

    invoke-static {v3, v7, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    :cond_7
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    if-lez v2, :cond_8

    .line 56
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->captured:[F

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    aget v2, v2, v3

    .line 57
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->bits:I

    sub-int/2addr v3, v8

    shl-int v3, v8, v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    .line 58
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->rate:I

    mul-int/2addr v3, v6

    div-int/lit16 v3, v3, 0x3e8

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 59
    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    int-to-float v4, v4

    int-to-float v3, v3

    div-float/2addr v4, v3

    iget v5, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    sub-int/2addr v5, v8

    iget v6, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v15, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 60
    mul-float v4, v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v3, v5

    sub-float v3, v16, v3

    mul-float/2addr v4, v3

    .line 61
    sub-float/2addr v2, v1

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    mul-float/2addr v2, v3

    mul-float/2addr v2, v4

    add-float v3, v1, v2

    .line 62
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    add-int/2addr v2, v8

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grain:I

    if-lt v2, v4, :cond_9

    iput v7, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->grainAt:I

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    sub-int/2addr v2, v8

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->repeat:I

    if-nez v2, :cond_9

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->gap:I

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->wait:I

    goto :goto_1

    .line 66
    :cond_8
    move v3, v1

    :cond_9
    :goto_1
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->history:[F

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    aput v1, v2, v4

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    add-int/2addr v1, v8

    and-int/lit16 v1, v1, 0x7fff

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->write:I

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->available:I

    add-int/2addr v1, v8

    const v2, 0x8000

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->available:I

    .line 67
    return v3

    .line 38
    :cond_a
    :goto_2
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->resonance:Lcom/zellolab/research/ResearchVoiceBiquad;

    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->low:Lcom/zellolab/research/ResearchVoiceBiquad;

    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->high:Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-virtual {v4, v1}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result v2

    .line 39
    sub-float/2addr v2, v1

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->mix:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    return v1

    .line 35
    :cond_b
    :goto_3
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceCharacter;->high:Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-virtual {v2, v1}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result v1

    return v1
.end method
