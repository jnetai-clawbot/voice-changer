.class final Lcom/zellolab/research/ResearchVoiceTuning;
.super Ljava/lang/Object;
.source "ResearchVoiceTuning.java"


# instance fields
.field private active:Z

.field private final air:Lcom/zellolab/research/ResearchVoiceBiquad;

.field private attack:F

.field private clock:I

.field private deess:F

.field private drive:F

.field private envelope:F

.field private gain:F

.field private highAlpha:F

.field private interval:I

.field private low:F

.field private makeup:F

.field private params:Lcom/zellolab/research/ResearchVoiceParameters;

.field private final pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

.field private pitchRatio:I

.field private pitchWet:F

.field private pitched:Z

.field private final presence:Lcom/zellolab/research/ResearchVoiceBiquad;

.field private rate:I

.field private ratio:F

.field private release:F

.field private smooth:F

.field private targetDrive:F

.field private targetGain:F

.field private targetMakeup:F

.field private threshold:F

.field private final warm:Lcom/zellolab/research/ResearchVoiceBiquad;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lcom/zellolab/research/ResearchVoicePitchEngine;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoicePitchEngine;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    .line 6
    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->warm:Lcom/zellolab/research/ResearchVoiceBiquad;

    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->presence:Lcom/zellolab/research/ResearchVoiceBiquad;

    new-instance v0, Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceBiquad;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->air:Lcom/zellolab/research/ResearchVoiceBiquad;

    .line 8
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetMakeup:F

    .line 10
    const/high16 v0, 0x10000

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchRatio:I

    return-void
.end method


# virtual methods
.method configure(ILcom/zellolab/research/ResearchVoiceParameters;Z)V
    .locals 16

    .line 14
    move-object/from16 v0, p0

    move/from16 v9, p1

    move-object/from16 v11, p2

    if-nez p3, :cond_0

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->rate:I

    if-ne v1, v9, :cond_0

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->same(Lcom/zellolab/research/ResearchVoiceParameters;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 15
    :cond_0
    iget-boolean v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchRatio:I

    .line 16
    iput v9, v0, Lcom/zellolab/research/ResearchVoiceTuning;->rate:I

    iput-object v11, v0, Lcom/zellolab/research/ResearchVoiceTuning;->params:Lcom/zellolab/research/ResearchVoiceParameters;

    const/4 v3, 0x1

    const/4 v12, 0x0

    if-eqz p3, :cond_2

    iget-boolean v4, v11, Lcom/zellolab/research/ResearchVoiceParameters;->neutral:Z

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move v4, v12

    goto :goto_1

    :cond_2
    iget-boolean v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->active:Z

    if-nez v4, :cond_3

    iget-boolean v4, v11, Lcom/zellolab/research/ResearchVoiceParameters;->neutral:Z

    if-nez v4, :cond_1

    :cond_3
    :goto_0
    move v4, v3

    :goto_1
    iput-boolean v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->active:Z

    invoke-virtual {v11, v12}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v4

    if-eqz v4, :cond_4

    move v4, v3

    goto :goto_2

    :cond_4
    move v4, v12

    :goto_2
    iput-boolean v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    .line 17
    iget-boolean v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    if-eqz v4, :cond_5

    iget v4, v11, Lcom/zellolab/research/ResearchVoiceParameters;->pitchRatio:I

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchRatio:I

    .line 18
    :cond_5
    const/4 v13, 0x0

    if-nez p3, :cond_9

    iget-boolean v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    if-eqz v4, :cond_9

    if-eqz v1, :cond_8

    const/high16 v1, 0x10000

    if-ge v2, v1, :cond_6

    move v2, v3

    goto :goto_3

    :cond_6
    move v2, v12

    :goto_3
    iget v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchRatio:I

    if-ge v4, v1, :cond_7

    move v1, v3

    goto :goto_4

    :cond_7
    move v1, v12

    :goto_4
    if-eq v2, v1, :cond_9

    :cond_8
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoicePitchEngine;->reset()V

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    .line 19
    :cond_9
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->warm:Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-virtual {v11, v3}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-double v5, v2

    const-wide v7, 0x3fe69fbe76c8b439L    # 0.707

    const/4 v2, 0x3

    const-wide/high16 v3, 0x406e000000000000L    # 240.0

    move/from16 v10, p3

    invoke-virtual/range {v1 .. v10}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->presence:Lcom/zellolab/research/ResearchVoiceBiquad;

    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-double v5, v2

    const-wide v7, 0x3fe999999999999aL    # 0.8

    const/4 v2, 0x2

    const-wide v3, 0x409c200000000000L    # 1800.0

    move/from16 v9, p1

    invoke-virtual/range {v1 .. v10}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    .line 20
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->air:Lcom/zellolab/research/ResearchVoiceBiquad;

    int-to-double v14, v9

    const-wide v2, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v2, v14

    const-wide v4, 0x40b0680000000000L    # 4200.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const/4 v2, 0x3

    invoke-virtual {v11, v2}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v2

    int-to-double v5, v2

    const-wide v7, 0x3fe69fbe76c8b439L    # 0.707

    const/4 v2, 0x4

    invoke-virtual/range {v1 .. v10}, Lcom/zellolab/research/ResearchVoiceBiquad;->configure(IDDDIZ)V

    .line 21
    const/4 v1, 0x6

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v1

    mul-int/2addr v1, v9

    int-to-double v1, v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    div-double v1, v5, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double v1, v7, v1

    double-to-float v1, v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->attack:F

    .line 22
    const/4 v1, 0x7

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v1

    mul-int/2addr v1, v9

    int-to-double v1, v1

    div-double/2addr v1, v3

    div-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    sub-double v1, v7, v1

    double-to-float v1, v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->release:F

    .line 23
    int-to-float v1, v9

    const v2, 0x3c23d70a    # 0.01f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v1, v2, v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->smooth:F

    const-wide v3, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v3, v14

    const-wide v5, 0x40b1940000000000L    # 4500.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const-wide v5, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    mul-double/2addr v3, v5

    div-double/2addr v3, v14

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    sub-double/2addr v7, v3

    double-to-float v1, v7

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->highAlpha:F

    .line 24
    const/4 v1, 0x4

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->threshold:F

    const/4 v1, 0x5

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v1, v3

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->ratio:F

    const/16 v1, 0x9

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v1, v3

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->deess:F

    .line 25
    const/16 v1, 0x8

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v4

    int-to-double v4, v4

    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->targetMakeup:F

    const/16 v4, 0xa

    invoke-virtual {v11, v4}, Lcom/zellolab/research/ResearchVoiceParameters;->get(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceTuning;->targetDrive:F

    .line 26
    div-int/lit16 v3, v9, 0x3e8

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->interval:I

    .line 27
    if-eqz p3, :cond_b

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoicePitchEngine;->reset()V

    iget-boolean v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    if-eqz v1, :cond_a

    move v1, v2

    goto :goto_5

    :cond_a
    move v1, v13

    :goto_5
    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceTuning;->low:F

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceTuning;->clock:I

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->targetMakeup:F

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->targetDrive:F

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    .line 28
    :cond_b
    return-void
.end method

.method pitch([SI)V
    .locals 8

    .line 30
    iget-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    const v1, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    return-void

    .line 31
    :cond_0
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    iget-boolean v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitched:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    sub-float/2addr v1, v3

    int-to-float v3, p2

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->rate:I

    int-to-float v4, v4

    const v5, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    .line 32
    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->rate:I

    iget v5, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchRatio:I

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->pitchWet:F

    const/high16 v2, 0x47000000    # 32768.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const v2, 0x8000

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v7, 0x0

    move-object v2, p1

    move v3, p2

    invoke-virtual/range {v1 .. v7}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 33
    return-void
.end method

.method sample(F)F
    .locals 9

    .line 35
    iget-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->active:Z

    if-nez v0, :cond_0

    return p1

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->air:Lcom/zellolab/research/ResearchVoiceBiquad;

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->presence:Lcom/zellolab/research/ResearchVoiceBiquad;

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceTuning;->warm:Lcom/zellolab/research/ResearchVoiceBiquad;

    invoke-virtual {v2, p1}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result p1

    invoke-virtual {v1, p1}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/zellolab/research/ResearchVoiceBiquad;->sample(F)F

    move-result p1

    .line 37
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    iget v2, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    sub-float v2, v0, v2

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->attack:F

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->release:F

    :goto_0
    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    .line 38
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->clock:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->clock:I

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->interval:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-lt v0, v1, :cond_4

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->clock:I

    iput v2, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    .line 40
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->ratio:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    float-to-double v0, v0

    const-wide v3, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpl-double v0, v0, v3

    if-lez v0, :cond_4

    .line 41
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v3, 0x4034000000000000L    # 20.0

    mul-double/2addr v0, v3

    iget v5, p0, Lcom/zellolab/research/ResearchVoiceTuning;->threshold:F

    float-to-double v5, v5

    sub-double/2addr v0, v5

    .line 42
    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    cmpl-double v7, v0, v5

    if-ltz v7, :cond_2

    iget v5, p0, Lcom/zellolab/research/ResearchVoiceTuning;->ratio:F

    div-float v5, v2, v5

    sub-float v5, v2, v5

    float-to-double v5, v5

    mul-double/2addr v0, v5

    goto :goto_1

    .line 43
    :cond_2
    const-wide/high16 v7, -0x3ff8000000000000L    # -3.0

    cmpl-double v7, v0, v7

    if-lez v7, :cond_3

    add-double/2addr v0, v5

    mul-double/2addr v0, v0

    const-wide/high16 v5, 0x4028000000000000L    # 12.0

    div-double/2addr v0, v5

    iget v5, p0, Lcom/zellolab/research/ResearchVoiceTuning;->ratio:F

    div-float v5, v2, v5

    sub-float v5, v2, v5

    float-to-double v5, v5

    mul-double/2addr v0, v5

    goto :goto_1

    :cond_3
    const-wide/16 v0, 0x0

    .line 44
    :goto_1
    neg-double v0, v0

    div-double/2addr v0, v3

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    .line 47
    :cond_4
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetGain:F

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->attack:F

    goto :goto_2

    :cond_5
    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->release:F

    :goto_2
    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    .line 48
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->low:F

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->low:F

    sub-float v1, p1, v1

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceTuning;->highAlpha:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->low:F

    .line 49
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->low:F

    sub-float v0, p1, v0

    .line 50
    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->deess:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_6

    .line 51
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v4, 0x3d0f5c29    # 0.035f

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->envelope:F

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    sub-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 52
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v1, v4

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->deess:F

    mul-float/2addr v1, v4

    const v4, 0x3f47ae14    # 0.78f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    sub-float/2addr p1, v0

    .line 54
    :cond_6
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetMakeup:F

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->smooth:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->targetDrive:F

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceTuning;->smooth:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    .line 55
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->gain:F

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceTuning;->makeup:F

    mul-float/2addr v0, v1

    mul-float/2addr p1, v0

    .line 56
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_7

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceTuning;->drive:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    add-float v1, v0, v2

    mul-float/2addr v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    mul-float/2addr p1, v0

    add-float/2addr p1, v2

    div-float p1, v1, p1

    .line 57
    :cond_7
    return p1
.end method
