.class public final Lcom/zellolab/research/ResearchVoiceSession;
.super Ljava/lang/Object;
.source "ResearchVoiceSession.java"


# instance fields
.field private amount:F

.field private bandLow:F

.field private final block:[S

.field private final character:Lcom/zellolab/research/ResearchVoiceEffects;

.field private effect:I

.field private envelope:F

.field private final extra:Lcom/zellolab/research/ResearchVoiceEffects;

.field private final formant:Lcom/zellolab/research/ResearchVoiceFormant;

.field private formantActive:Z

.field private formantPitch:F

.field private frames:J

.field private gain:F

.field private highAlpha:F

.field private final histogram:[J

.field private limited:J

.field private low:F

.field private lowAlpha:F

.field private maximumNanos:J

.field private mode:I

.field private nanos:J

.field private final original:[F

.field private overruns:J

.field private peak:F

.field private phase:D

.field private final pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

.field private final privacy:Lcom/zellolab/research/ResearchVoicePrivacy;

.field private rate:I

.field private final repaired:Lcom/zellolab/research/ResearchVoiceCharacter;

.field private samples:J

.field private seed:I

.field private strength:F

.field private targetAmount:F

.field private targetGain:F

.field private targetStrength:F

.field private final tuning:Lcom/zellolab/research/ResearchVoiceTuning;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lcom/zellolab/research/ResearchVoicePitchEngine;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoicePitchEngine;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    .line 6
    new-instance v0, Lcom/zellolab/research/ResearchVoiceFormant;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceFormant;-><init>()V

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formant:Lcom/zellolab/research/ResearchVoiceFormant;

    .line 8
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formantPitch:F

    .line 9
    new-instance v1, Lcom/zellolab/research/ResearchVoicePrivacy;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoicePrivacy;-><init>()V

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->privacy:Lcom/zellolab/research/ResearchVoicePrivacy;

    .line 10
    new-instance v1, Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoiceEffects;-><init>()V

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->character:Lcom/zellolab/research/ResearchVoiceEffects;

    new-instance v1, Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoiceEffects;-><init>()V

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->extra:Lcom/zellolab/research/ResearchVoiceEffects;

    .line 11
    new-instance v1, Lcom/zellolab/research/ResearchVoiceCharacter;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoiceCharacter;-><init>()V

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->repaired:Lcom/zellolab/research/ResearchVoiceCharacter;

    .line 12
    new-instance v1, Lcom/zellolab/research/ResearchVoiceTuning;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoiceTuning;-><init>()V

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->tuning:Lcom/zellolab/research/ResearchVoiceTuning;

    .line 13
    const/16 v1, 0x80

    new-array v1, v1, [J

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->histogram:[J

    .line 14
    const/16 v1, 0x100

    new-array v2, v1, [S

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    .line 15
    new-array v1, v1, [F

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->original:[F

    .line 16
    const/4 v1, -0x1

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    .line 17
    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    const v1, 0x3ecccccd    # 0.4f

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    .line 61
    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->targetStrength:F

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->targetGain:F

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->targetAmount:F

    return-void
.end method

.method private static clamp(III)I
    .locals 0

    .line 62
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private percentile(I)J
    .locals 7

    .line 135
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->frames:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-wide v2

    :cond_0
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->frames:J

    int-to-long v4, p1

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x63

    add-long/2addr v0, v4

    const-wide/16 v4, 0x64

    div-long/2addr v0, v4

    .line 136
    const/4 p1, 0x0

    :goto_0
    iget-object v4, p0, Lcom/zellolab/research/ResearchVoiceSession;->histogram:[J

    array-length v4, v4

    if-ge p1, v4, :cond_3

    iget-object v4, p0, Lcom/zellolab/research/ResearchVoiceSession;->histogram:[J

    aget-wide v5, v4, p1

    add-long/2addr v2, v5

    cmp-long v4, v2, v0

    if-ltz v4, :cond_2

    const/16 v0, 0x7f

    if-ne p1, v0, :cond_1

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    goto :goto_1

    :cond_1
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    add-int/lit8 p1, p1, 0x1

    int-to-long v2, p1

    const-wide/32 v4, 0x3d090

    mul-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_1
    return-wide v0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 137
    :cond_3
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    return-wide v0
.end method

.method private pitchBlock(I)V
    .locals 14

    .line 123
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v1, 0x29

    if-ne v0, v1, :cond_1

    .line 124
    iget-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formantActive:Z

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceSession;->formant:Lcom/zellolab/research/ResearchVoiceFormant;

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    iget-object v3, p0, Lcom/zellolab/research/ResearchVoiceSession;->original:[F

    iget v5, p0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    iget v6, p0, Lcom/zellolab/research/ResearchVoiceSession;->formantPitch:F

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Lcom/zellolab/research/ResearchVoiceFormant;->process([S[FIIF)V

    goto/16 :goto_5

    .line 125
    :cond_0
    move v9, p1

    iget-object v7, p0, Lcom/zellolab/research/ResearchVoiceSession;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    iget-object v8, p0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    iget v10, p0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    const/16 v12, 0x6ccd

    const/4 v13, -0x1

    const v11, 0xee14

    invoke-virtual/range {v7 .. v13}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    goto/16 :goto_5

    .line 126
    :cond_1
    move v9, p1

    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x17

    const/4 v1, 0x1

    if-lt p1, v0, :cond_d

    .line 127
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1a

    const/high16 v2, 0x10000

    if-ne p1, v0, :cond_2

    const p1, 0xe148

    :goto_0
    move v11, p1

    goto/16 :goto_3

    :cond_2
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1b

    if-ne p1, v0, :cond_3

    const p1, 0xee14

    goto :goto_0

    :cond_3
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1c

    if-ne p1, v0, :cond_4

    const p1, 0x128f6

    goto :goto_0

    .line 128
    :cond_4
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1d

    if-ne p1, v0, :cond_5

    const p1, 0xc7ae

    :goto_1
    move v11, p1

    goto :goto_3

    :cond_5
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1e

    if-ne p1, v0, :cond_6

    const p1, 0x1199a

    goto :goto_1

    :cond_6
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x1f

    if-ne p1, v0, :cond_7

    const p1, 0xf0a4

    goto :goto_1

    .line 129
    :cond_7
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x20

    if-ne p1, v0, :cond_8

    const p1, 0xe666

    :goto_2
    move v11, p1

    goto :goto_3

    :cond_8
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x21

    if-ne p1, v0, :cond_9

    const p1, 0xb333

    goto :goto_2

    :cond_9
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x27

    if-ne p1, v0, :cond_a

    const p1, 0x14000

    goto :goto_2

    :cond_a
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0x28

    if-ne p1, v0, :cond_b

    const p1, 0xdc29

    goto :goto_2

    :cond_b
    move v11, v2

    .line 130
    :goto_3
    if-eq v11, v2, :cond_e

    iget-object v7, p0, Lcom/zellolab/research/ResearchVoiceSession;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    iget-object v8, p0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    iget v10, p0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    if-ge v11, v2, :cond_c

    const/4 v1, -0x1

    :cond_c
    move v13, v1

    const/16 v12, 0x6ccd

    invoke-virtual/range {v7 .. v13}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    goto :goto_4

    .line 131
    :cond_d
    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-eq p1, v1, :cond_e

    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_e

    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_e

    iget p1, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v0, 0xc

    if-eq p1, v0, :cond_e

    iget-object v7, p0, Lcom/zellolab/research/ResearchVoiceSession;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    iget-object v8, p0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    iget v10, p0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    iget v11, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    iget v12, p0, Lcom/zellolab/research/ResearchVoiceSession;->seed:I

    invoke-virtual/range {v7 .. v12}, Lcom/zellolab/research/ResearchVoicePitchEngine;->process([SIIII)V

    goto :goto_5

    :cond_e
    :goto_4
    nop

    .line 132
    :goto_5
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    return-void
.end method

.method public configure(IIIIIII)V
    .locals 9

    .line 25
    nop

    .line 26
    invoke-static {p1}, Lcom/zellolab/research/ResearchVoiceParameters;->factory(I)Lcom/zellolab/research/ResearchVoiceParameters;

    move-result-object v8

    .line 25
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lcom/zellolab/research/ResearchVoiceSession;->configure(IIIIIIILcom/zellolab/research/ResearchVoiceParameters;)V

    .line 27
    return-void
.end method

.method public configure(IIIIIIILcom/zellolab/research/ResearchVoiceParameters;)V
    .locals 18

    .line 30
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    const/16 v6, 0x1f40

    if-lt v1, v6, :cond_0

    const v6, 0x17700

    if-gt v1, v6, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x3e80

    .line 31
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/zellolab/research/ResearchVoiceCatalog;->valid(I)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    move/from16 v6, p1

    goto :goto_1

    :cond_1
    move v6, v7

    .line 32
    :goto_1
    const/16 v8, 0xa

    move/from16 v9, p4

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 33
    iget v9, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/4 v10, 0x1

    if-ne v6, v9, :cond_3

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    if-ne v1, v9, :cond_3

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceSession;->seed:I

    if-eq v2, v9, :cond_2

    goto :goto_2

    :cond_2
    move v9, v7

    goto :goto_3

    :cond_3
    :goto_2
    move v9, v10

    .line 34
    :goto_3
    if-eqz v9, :cond_11

    .line 35
    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->formant:Lcom/zellolab/research/ResearchVoiceFormant;

    invoke-virtual {v11}, Lcom/zellolab/research/ResearchVoiceFormant;->release()V

    const/16 v11, 0x29

    if-ne v6, v11, :cond_4

    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->formant:Lcom/zellolab/research/ResearchVoiceFormant;

    invoke-virtual {v11, v1}, Lcom/zellolab/research/ResearchVoiceFormant;->acquire(I)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_4

    :cond_4
    move v10, v7

    :goto_4
    iput-boolean v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->formantActive:Z

    .line 36
    iput v6, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->seed:I

    const/4 v10, 0x0

    iput v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    iput v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->bandLow:F

    iput v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    const-wide/16 v10, 0x0

    iput-wide v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    .line 37
    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->pitch:Lcom/zellolab/research/ResearchVoicePitchEngine;

    invoke-virtual {v10}, Lcom/zellolab/research/ResearchVoicePitchEngine;->reset()V

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->privacy:Lcom/zellolab/research/ResearchVoicePrivacy;

    invoke-virtual {v10, v2}, Lcom/zellolab/research/ResearchVoicePrivacy;->configure(I)V

    .line 38
    const/16 v2, 0x20

    const/16 v10, 0x26

    if-eq v6, v2, :cond_a

    const/16 v2, 0x21

    if-ne v6, v2, :cond_5

    goto :goto_6

    :cond_5
    const/16 v2, 0x25

    if-eq v6, v2, :cond_9

    if-ne v6, v10, :cond_6

    goto :goto_5

    :cond_6
    const/16 v2, 0x27

    if-ne v6, v2, :cond_7

    const/4 v2, 0x3

    goto :goto_7

    :cond_7
    const/16 v2, 0x28

    if-ne v6, v2, :cond_8

    const/16 v2, 0x8

    goto :goto_7

    :cond_8
    move v2, v7

    goto :goto_7

    :cond_9
    :goto_5
    const/16 v2, 0x9

    goto :goto_7

    :cond_a
    :goto_6
    const/4 v2, 0x2

    .line 39
    :goto_7
    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->character:Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-virtual {v11, v1, v2}, Lcom/zellolab/research/ResearchVoiceEffects;->reset(II)V

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->character:Lcom/zellolab/research/ResearchVoiceEffects;

    if-ne v6, v10, :cond_b

    const v11, 0x3f333333    # 0.7f

    goto :goto_8

    :cond_b
    const v11, 0x3ef5c28f    # 0.48f

    :goto_8
    invoke-virtual {v2, v11}, Lcom/zellolab/research/ResearchVoiceEffects;->amount(F)V

    .line 40
    const/16 v2, 0x23

    const/16 v11, 0x24

    if-ne v6, v11, :cond_c

    const/16 v12, 0x1c2

    goto :goto_9

    :cond_c
    if-ne v6, v2, :cond_d

    const/16 v12, 0x15e

    goto :goto_9

    :cond_d
    const/16 v12, 0x118

    :goto_9
    int-to-double v12, v12

    const-wide v14, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    mul-double/2addr v12, v14

    move-wide/from16 p1, v14

    int-to-double v14, v1

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    sub-double v12, v16, v12

    double-to-float v12, v12

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->highAlpha:F

    .line 41
    if-ne v6, v10, :cond_e

    const/16 v2, 0x28a

    goto :goto_a

    :cond_e
    if-ne v6, v2, :cond_f

    const/16 v2, 0x898

    goto :goto_a

    :cond_f
    if-ne v6, v11, :cond_10

    const/16 v2, 0xa8c

    goto :goto_a

    :cond_10
    const/16 v2, 0xc80

    :goto_a
    int-to-double v10, v2

    mul-double v10, v10, p1

    div-double/2addr v10, v14

    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    sub-double v10, v16, v10

    double-to-float v2, v10

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->lowAlpha:F

    .line 43
    :cond_11
    if-nez v9, :cond_12

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->effect:I

    if-eq v8, v2, :cond_13

    :cond_12
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->extra:Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-virtual {v2, v1, v8}, Lcom/zellolab/research/ResearchVoiceEffects;->reset(II)V

    .line 44
    :cond_13
    iput v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->effect:I

    .line 45
    const/16 v2, 0x7d

    const/16 v8, 0x32

    const/16 v10, 0x64

    const/high16 v11, 0x42c80000    # 100.0f

    if-eqz v9, :cond_14

    .line 46
    invoke-static {v3, v7, v10}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v11

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    .line 47
    invoke-static {v4, v8, v2}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v11

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    .line 48
    invoke-static {v5, v7, v10}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v11

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    .line 50
    :cond_14
    invoke-static {v3, v7, v10}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v11

    iput v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetStrength:F

    .line 51
    invoke-static {v4, v8, v2}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v11

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetGain:F

    .line 52
    invoke-static {v5, v7, v10}, Lcom/zellolab/research/ResearchVoiceSession;->clamp(III)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v11

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetAmount:F

    .line 53
    if-nez p8, :cond_15

    invoke-static {v6}, Lcom/zellolab/research/ResearchVoiceParameters;->factory(I)Lcom/zellolab/research/ResearchVoiceParameters;

    move-result-object v2

    goto :goto_b

    :cond_15
    move-object/from16 v2, p8

    .line 54
    :goto_b
    iget v3, v2, Lcom/zellolab/research/ResearchVoiceParameters;->pitchRatio:I

    int-to-float v3, v3

    const/high16 v4, 0x47800000    # 65536.0f

    div-float/2addr v3, v4

    iput v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->formantPitch:F

    .line 55
    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->repaired:Lcom/zellolab/research/ResearchVoiceCharacter;

    invoke-virtual {v3, v6, v1, v2, v9}, Lcom/zellolab/research/ResearchVoiceCharacter;->configure(IILcom/zellolab/research/ResearchVoiceParameters;Z)V

    .line 56
    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->tuning:Lcom/zellolab/research/ResearchVoiceTuning;

    invoke-virtual {v3, v1, v2, v9}, Lcom/zellolab/research/ResearchVoiceTuning;->configure(ILcom/zellolab/research/ResearchVoiceParameters;Z)V

    .line 57
    return-void
.end method

.method public formantRunning()Z
    .locals 2

    .line 60
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v1, 0x29

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formantActive:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public metrics()[J
    .locals 22

    .line 139
    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->frames:J

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->samples:J

    iget-wide v5, v0, Lcom/zellolab/research/ResearchVoiceSession;->nanos:J

    iget-wide v7, v0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    iget-wide v9, v0, Lcom/zellolab/research/ResearchVoiceSession;->overruns:J

    iget-wide v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->limited:J

    iget v13, v0, Lcom/zellolab/research/ResearchVoiceSession;->peak:F

    const v14, 0x461c4000    # 10000.0f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    int-to-long v13, v13

    const/16 v15, 0x32

    invoke-direct {v0, v15}, Lcom/zellolab/research/ResearchVoiceSession;->percentile(I)J

    move-result-wide v15

    move-wide/from16 v17, v1

    const/16 v1, 0x5f

    invoke-direct {v0, v1}, Lcom/zellolab/research/ResearchVoiceSession;->percentile(I)J

    move-result-wide v1

    move-wide/from16 v19, v1

    const/16 v1, 0x63

    invoke-direct {v0, v1}, Lcom/zellolab/research/ResearchVoiceSession;->percentile(I)J

    move-result-wide v1

    const/16 v0, 0xa

    new-array v0, v0, [J

    const/16 v21, 0x0

    aput-wide v17, v0, v21

    const/16 v17, 0x1

    aput-wide v3, v0, v17

    const/4 v3, 0x2

    aput-wide v5, v0, v3

    const/4 v3, 0x3

    aput-wide v7, v0, v3

    const/4 v3, 0x4

    aput-wide v9, v0, v3

    const/4 v3, 0x5

    aput-wide v11, v0, v3

    const/4 v3, 0x6

    aput-wide v13, v0, v3

    const/4 v3, 0x7

    aput-wide v15, v0, v3

    const/16 v3, 0x8

    aput-wide v19, v0, v3

    const/16 v3, 0x9

    aput-wide v1, v0, v3

    return-object v0
.end method

.method public process([SII)[S
    .locals 22

    .line 65
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    if-eqz v1, :cond_1b

    if-nez v3, :cond_0

    goto/16 :goto_a

    .line 66
    :cond_0
    if-ltz v2, :cond_1a

    if-ltz v3, :cond_1a

    array-length v4, v1

    sub-int/2addr v4, v3

    if-gt v2, v4, :cond_1a

    .line 67
    iget v4, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-gtz v4, :cond_1

    return-object v1

    .line 68
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 69
    move v6, v2

    :goto_0
    add-int v7, v2, v3

    if-ge v6, v7, :cond_18

    .line 70
    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    array-length v10, v10

    sub-int/2addr v7, v6

    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 71
    const/4 v11, 0x0

    :goto_1
    const/high16 v12, 0x47000000    # 32768.0f

    if-ge v11, v7, :cond_2

    iget-object v13, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    add-int v14, v6, v11

    aget-short v14, v1, v14

    aput-short v14, v13, v11

    iget-object v13, v0, Lcom/zellolab/research/ResearchVoiceSession;->original:[F

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    aget-short v14, v14, v11

    int-to-float v14, v14

    div-float/2addr v14, v12

    aput v14, v13, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 73
    :cond_2
    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceSession;->pitchBlock(I)V

    .line 74
    iget v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v13, 0x29

    if-ne v11, v13, :cond_3

    iget-boolean v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->formantActive:Z

    if-nez v11, :cond_4

    :cond_3
    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceSession;->tuning:Lcom/zellolab/research/ResearchVoiceTuning;

    iget-object v13, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    invoke-virtual {v11, v13, v7}, Lcom/zellolab/research/ResearchVoiceTuning;->pitch([SI)V

    .line 75
    :cond_4
    const/4 v11, 0x0

    :goto_2
    if-ge v11, v7, :cond_17

    .line 76
    iget-object v13, v0, Lcom/zellolab/research/ResearchVoiceSession;->original:[F

    aget v13, v13, v11

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    aget-short v14, v14, v11

    int-to-float v14, v14

    div-float/2addr v14, v12

    .line 77
    iget v15, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const-wide/16 v16, 0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eq v15, v8, :cond_5

    iget v15, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/4 v10, 0x4

    if-eq v15, v10, :cond_5

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v15, 0x16

    if-ne v10, v15, :cond_7

    :cond_5
    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->privacy:Lcom/zellolab/research/ResearchVoicePrivacy;

    iget v15, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-eq v12, v8, :cond_6

    move v8, v9

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    :goto_3
    invoke-virtual {v10, v14, v15, v8}, Lcom/zellolab/research/ResearchVoicePrivacy;->sample(FIZ)F

    move-result v14

    .line 78
    :cond_7
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v10, 0x1e

    const/16 v12, 0x1d

    if-eq v8, v9, :cond_8

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-eq v8, v12, :cond_8

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v8, v10, :cond_b

    .line 79
    :cond_8
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v8, v12, :cond_9

    const-wide/high16 v8, 0x404c000000000000L    # 56.0

    goto :goto_4

    :cond_9
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v8, v10, :cond_a

    const-wide v8, 0x405c400000000000L    # 113.0

    goto :goto_4

    :cond_a
    const-wide/high16 v8, 0x4052000000000000L    # 72.0

    .line 80
    :goto_4
    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v2

    const v2, 0x3e8f5c29    # 0.28f

    add-float/2addr v1, v2

    mul-float/2addr v14, v1

    .line 81
    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    const-wide v18, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v8, v8, v18

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    move-wide/from16 v20, v1

    int-to-double v1, v10

    div-double/2addr v8, v1

    add-double v1, v20, v8

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    .line 82
    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    cmpl-double v1, v1, v18

    if-ltz v1, :cond_b

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    sub-double v1, v1, v18

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->phase:D

    .line 84
    :cond_b
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const v2, 0x3e75c28f    # 0.24f

    const/16 v8, 0x19

    const/high16 v9, 0x3f800000    # 1.0f

    if-ne v1, v8, :cond_f

    .line 85
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    sub-float v10, v14, v10

    const v12, 0x3d75c28f    # 0.06f

    mul-float/2addr v10, v12

    add-float/2addr v1, v10

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    .line 86
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v10, 0x18

    if-ne v1, v10, :cond_c

    const v1, 0x3f51eb85    # 0.82f

    mul-float/2addr v14, v1

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    mul-float/2addr v1, v2

    :goto_5
    add-float/2addr v14, v1

    goto :goto_6

    :cond_c
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v1, v8, :cond_d

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    sub-float v1, v14, v1

    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v8

    goto :goto_5

    .line 87
    :cond_d
    :goto_6
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    sub-float/2addr v8, v10

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    cmpl-float v10, v10, v12

    if-lez v10, :cond_e

    const v10, 0x3d23d70a    # 0.04f

    goto :goto_7

    :cond_e
    const v10, 0x3a83126f    # 0.001f

    :goto_7
    mul-float/2addr v8, v10

    add-float/2addr v1, v8

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    .line 88
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->envelope:F

    const v8, 0x4019999a    # 2.4f

    mul-float/2addr v1, v8

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float v1, v9, v1

    mul-float/2addr v14, v1

    .line 90
    :cond_f
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v8, 0x26

    const/16 v10, 0x24

    if-eq v1, v10, :cond_10

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v1, v8, :cond_14

    .line 91
    :cond_10
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    sub-float v12, v14, v12

    iget v15, v0, Lcom/zellolab/research/ResearchVoiceSession;->highAlpha:F

    mul-float/2addr v12, v15

    add-float/2addr v1, v12

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    .line 92
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v1, v8, :cond_11

    goto :goto_8

    :cond_11
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    sub-float/2addr v14, v1

    .line 93
    :goto_8
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->bandLow:F

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->bandLow:F

    sub-float/2addr v14, v8

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->lowAlpha:F

    mul-float/2addr v14, v8

    add-float/2addr v1, v14

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->bandLow:F

    .line 94
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->bandLow:F

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v12, 0x23

    if-ne v8, v12, :cond_12

    const v8, 0x40066666    # 2.1f

    goto :goto_9

    :cond_12
    const/high16 v8, 0x3fa00000    # 1.25f

    :goto_9
    mul-float/2addr v1, v8

    .line 95
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v8, v12, :cond_13

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v12, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v12

    add-float/2addr v8, v9

    div-float/2addr v1, v8

    :cond_13
    move v14, v1

    .line 96
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    if-ne v1, v10, :cond_14

    const/high16 v1, 0x42a00000    # 80.0f

    mul-float/2addr v14, v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-float v8, v8

    div-float v14, v8, v1

    .line 98
    :cond_14
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    const/16 v8, 0x25

    if-ne v1, v8, :cond_15

    .line 99
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    sub-float/2addr v14, v8

    mul-float/2addr v14, v2

    add-float/2addr v1, v14

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    .line 100
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    const v2, 0x3f91eb85    # 1.14f

    mul-float/2addr v1, v2

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->low:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v8, 0x3e800000    # 0.25f

    mul-float/2addr v2, v8

    add-float/2addr v2, v9

    div-float v14, v1, v2

    .line 102
    :cond_15
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->character:Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-virtual {v1, v14}, Lcom/zellolab/research/ResearchVoiceEffects;->sample(F)F

    move-result v1

    .line 103
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->tuning:Lcom/zellolab/research/ResearchVoiceTuning;

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->repaired:Lcom/zellolab/research/ResearchVoiceCharacter;

    invoke-virtual {v8, v1}, Lcom/zellolab/research/ResearchVoiceCharacter;->sample(F)F

    move-result v1

    invoke-virtual {v2, v1}, Lcom/zellolab/research/ResearchVoiceTuning;->sample(F)F

    move-result v1

    .line 105
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    int-to-float v2, v2

    const v8, 0x3c23d70a    # 0.01f

    mul-float/2addr v2, v8

    div-float v2, v9, v2

    .line 106
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetStrength:F

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    sub-float/2addr v10, v12

    mul-float/2addr v10, v2

    add-float/2addr v8, v10

    iput v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    .line 107
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetGain:F

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    sub-float/2addr v10, v12

    mul-float/2addr v10, v2

    add-float/2addr v8, v10

    iput v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceSession;->targetAmount:F

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    sub-float/2addr v10, v12

    mul-float/2addr v10, v2

    add-float/2addr v8, v10

    iput v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    .line 108
    sub-float/2addr v1, v13

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->strength:F

    mul-float/2addr v1, v2

    add-float/2addr v13, v1

    .line 109
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->extra:Lcom/zellolab/research/ResearchVoiceEffects;

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->amount:F

    invoke-virtual {v1, v2}, Lcom/zellolab/research/ResearchVoiceEffects;->amount(F)V

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->extra:Lcom/zellolab/research/ResearchVoiceEffects;

    invoke-virtual {v1, v13}, Lcom/zellolab/research/ResearchVoiceEffects;->sample(F)F

    move-result v1

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceSession;->gain:F

    mul-float/2addr v1, v2

    .line 110
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 111
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->peak:F

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v0, Lcom/zellolab/research/ResearchVoiceSession;->peak:F

    .line 112
    const v8, 0x3f59999a    # 0.85f

    cmpl-float v10, v2, v8

    if-lez v10, :cond_16

    iget-wide v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->limited:J

    add-long v12, v12, v16

    iput-wide v12, v0, Lcom/zellolab/research/ResearchVoiceSession;->limited:J

    sub-float/2addr v2, v8

    const v10, 0x3df5c28f    # 0.12f

    div-float v10, v2, v10

    add-float/2addr v10, v9

    div-float/2addr v2, v10

    add-float/2addr v2, v8

    invoke-static {v2, v1}, Ljava/lang/Math;->copySign(FF)F

    move-result v1

    .line 113
    :cond_16
    add-int v2, v6, v11

    const v8, 0x46fffe00    # 32767.0f

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v8, 0x7fff

    invoke-static {v8, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v8, -0x8000

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-short v1, v1

    aput-short v1, p1, v2

    .line 75
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/high16 v12, 0x47000000    # 32768.0f

    goto/16 :goto_2

    .line 69
    :cond_17
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->block:[S

    array-length v1, v1

    add-int/2addr v6, v1

    move-object/from16 v1, p1

    move/from16 v2, p2

    goto/16 :goto_0

    .line 116
    :cond_18
    const-wide/16 v16, 0x1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long/2addr v1, v4

    .line 117
    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceSession;->frames:J

    add-long v4, v4, v16

    iput-wide v4, v0, Lcom/zellolab/research/ResearchVoiceSession;->frames:J

    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceSession;->samples:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, v0, Lcom/zellolab/research/ResearchVoiceSession;->samples:J

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->nanos:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->nanos:J

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->maximumNanos:J

    .line 118
    iget-object v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->histogram:[J

    const-wide/32 v4, 0x3d090

    div-long v4, v1, v4

    const-wide/16 v8, 0x7f

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    aget-wide v8, v3, v4

    add-long v8, v8, v16

    aput-wide v8, v3, v4

    .line 119
    const-wide/32 v3, 0x3b9aca00

    mul-long/2addr v6, v3

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceSession;->rate:I

    int-to-long v3, v3

    div-long/2addr v6, v3

    cmp-long v1, v1, v6

    if-lez v1, :cond_19

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->overruns:J

    add-long v1, v1, v16

    iput-wide v1, v0, Lcom/zellolab/research/ResearchVoiceSession;->overruns:J

    .line 120
    :cond_19
    return-object p1

    .line 66
    :cond_1a
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 65
    :cond_1b
    :goto_a
    return-object p1
.end method

.method public resetStream()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formant:Lcom/zellolab/research/ResearchVoiceFormant;

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceFormant;->release()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->formantActive:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceSession;->mode:I

    return-void
.end method
