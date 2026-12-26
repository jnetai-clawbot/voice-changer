.class final Lcom/zellolab/research/ResearchVoiceEffects;
.super Ljava/lang/Object;
.source "ResearchVoiceEffects.java"


# instance fields
.field private amount:F

.field private final apX:[F

.field private final apY:[F

.field private final comb:[[F

.field private final cursor:[I

.field private final damp:[F

.field private final delay:[F

.field private effect:I

.field private phase:D

.field private rate:I

.field private write:I


# direct methods
.method constructor <init>()V
    .locals 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/high16 v0, 0x10000

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    .line 8
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x4000

    aput v2, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x4

    aput v2, v0, v1

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->comb:[[F

    .line 9
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->cursor:[I

    .line 10
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->damp:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->apX:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->apY:[F

    .line 11
    const/16 v0, 0x3e80

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    .line 13
    const v0, 0x3ecccccd    # 0.4f

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    return-void
.end method

.method private tap(D)F
    .locals 4

    .line 22
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    int-to-double v0, v0

    sub-double/2addr v0, p1

    .line 23
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    .line 24
    int-to-double v2, p1

    sub-double/2addr v0, v2

    double-to-float p2, v0

    .line 25
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    const v1, 0xffff

    and-int v2, p1, v1

    aget v0, v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    add-int/lit8 p1, p1, 0x1

    and-int/2addr p1, v1

    aget p1, v2, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method amount(F)V
    .locals 1

    .line 20
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    return-void
.end method

.method reset(II)V
    .locals 3

    .line 15
    iput p1, p0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    iput p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    .line 16
    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    const/4 v0, 0x0

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([FF)V

    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->cursor:[I

    invoke-static {p2, p1}, Ljava/util/Arrays;->fill([II)V

    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->damp:[F

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([FF)V

    .line 17
    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->apX:[F

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([FF)V

    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->apY:[F

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([FF)V

    .line 18
    iget-object p2, p0, Lcom/zellolab/research/ResearchVoiceEffects;->comb:[[F

    array-length v1, p2

    :goto_0
    if-ge p1, v1, :cond_0

    aget-object v2, p2, p1

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([FF)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 19
    :cond_0
    return-void
.end method

.method sample(F)F
    .locals 18

    .line 28
    move-object/from16 v0, p0

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-nez v1, :cond_0

    return p1

    .line 29
    :cond_0
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/16 v2, 0xa

    const/16 v3, 0x9

    const/4 v4, 0x7

    const/4 v5, 0x6

    if-ne v1, v5, :cond_1

    const-wide v6, 0x3fceb851eb851eb8L    # 0.24

    goto :goto_0

    :cond_1
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v1, v4, :cond_2

    const-wide v6, 0x3fea8f5c28f5c28fL    # 0.83

    goto :goto_0

    :cond_2
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v1, v3, :cond_3

    const-wide v6, 0x4014cccccccccccdL    # 5.2

    goto :goto_0

    :cond_3
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v1, v2, :cond_4

    const-wide v6, 0x3fe4cccccccccccdL    # 0.65

    goto :goto_0

    :cond_4
    const-wide v6, 0x401199999999999aL    # 4.4

    .line 30
    :goto_0
    iget-wide v8, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v1, v8

    .line 31
    iget-wide v8, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v6, v10

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    int-to-double v12, v12

    div-double/2addr v6, v12

    add-double/2addr v8, v6

    iput-wide v8, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    .line 32
    iget-wide v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    cmpl-double v6, v6, v10

    if-ltz v6, :cond_5

    iget-wide v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    sub-double/2addr v6, v10

    iput-wide v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    .line 33
    :cond_5
    nop

    .line 34
    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    if-lt v6, v11, :cond_d

    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/4 v12, 0x3

    if-gt v6, v12, :cond_d

    .line 36
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/4 v2, 0x2

    if-ne v1, v11, :cond_6

    const v1, 0x3f333333    # 0.7f

    goto :goto_1

    :cond_6
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v1, v2, :cond_7

    const v1, 0x3fb9999a    # 1.45f

    goto :goto_1

    :cond_7
    move v1, v10

    .line 37
    :goto_1
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v3, v11, :cond_8

    const v2, 0x3f0a3d71    # 0.54f

    goto :goto_2

    :cond_8
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v3, v2, :cond_9

    const v2, 0x3f3ae148    # 0.73f

    goto :goto_2

    :cond_9
    const v2, 0x3f28f5c3    # 0.66f

    .line 38
    :goto_2
    nop

    .line 39
    move v3, v8

    :goto_3
    if-ge v3, v9, :cond_c

    .line 40
    iget v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    int-to-double v4, v4

    int-to-double v13, v3

    const-wide v15, 0x3f802de00d1b7176L    # 0.0079

    mul-double/2addr v13, v15

    const-wide v15, 0x3f9e69ad42c3c9efL    # 0.0297

    add-double/2addr v13, v15

    mul-double/2addr v4, v13

    float-to-double v13, v1

    mul-double/2addr v4, v13

    double-to-int v4, v4

    const/16 v5, 0x3fff

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 41
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoiceEffects;->cursor:[I

    aget v5, v5, v3

    .line 42
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->comb:[[F

    aget-object v6, v6, v3

    aget v6, v6, v5

    .line 43
    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceEffects;->damp:[F

    aget v13, v11, v3

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoiceEffects;->damp:[F

    aget v14, v14, v3

    sub-float v14, v6, v14

    iget v15, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v15, v12, :cond_a

    const v15, 0x3f11eb85    # 0.57f

    goto :goto_4

    :cond_a
    const v15, 0x3e9eb852    # 0.31f

    :goto_4
    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    aput v13, v11, v3

    .line 44
    iget-object v11, v0, Lcom/zellolab/research/ResearchVoiceEffects;->comb:[[F

    aget-object v11, v11, v3

    const v13, 0x3e99999a    # 0.3f

    mul-float v13, v13, p1

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoiceEffects;->damp:[F

    aget v14, v14, v3

    mul-float/2addr v14, v2

    add-float/2addr v13, v14

    aput v13, v11, v5

    .line 45
    add-float/2addr v7, v6

    .line 46
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->cursor:[I

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v4, :cond_b

    move v5, v8

    :cond_b
    aput v5, v6, v3

    .line 39
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 48
    :cond_c
    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v7, v1

    .line 49
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v2

    sub-float/2addr v10, v1

    mul-float v1, p1, v10

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v7, v2

    add-float/2addr v1, v7

    return v1

    .line 50
    :cond_d
    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const v12, 0x3f1eb852    # 0.62f

    const v13, 0x3e3851ec    # 0.18f

    const v14, 0xffff

    if-eq v6, v9, :cond_19

    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/4 v15, 0x5

    if-ne v6, v15, :cond_e

    goto/16 :goto_a

    .line 55
    :cond_e
    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/high16 v15, 0x3f000000    # 0.5f

    if-eq v6, v5, :cond_13

    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-eq v6, v4, :cond_13

    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v6, v3, :cond_f

    goto :goto_6

    .line 63
    :cond_f
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_10

    .line 64
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v1, v15

    add-float/2addr v1, v15

    mul-float/2addr v2, v1

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v1

    sub-float/2addr v10, v2

    mul-float v1, p1, v10

    return v1

    .line 65
    :cond_10
    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v3, v2, :cond_12

    .line 66
    mul-float/2addr v1, v15

    add-float/2addr v1, v15

    mul-float/2addr v1, v12

    add-float/2addr v1, v13

    .line 67
    move/from16 v2, p1

    :goto_5
    if-ge v8, v9, :cond_11

    .line 68
    neg-float v3, v1

    mul-float/2addr v3, v2

    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->apX:[F

    aget v4, v4, v8

    add-float/2addr v3, v4

    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->apY:[F

    aget v4, v4, v8

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 69
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->apX:[F

    aput v2, v4, v8

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->apY:[F

    aput v3, v2, v8

    .line 67
    add-int/lit8 v8, v8, 0x1

    move v2, v3

    goto :goto_5

    .line 71
    :cond_11
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v1, v15

    sub-float/2addr v10, v1

    mul-float v1, p1, v10

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v2, v3

    mul-float/2addr v2, v15

    add-float/2addr v1, v2

    return v1

    .line 73
    :cond_12
    return p1

    .line 56
    :cond_13
    :goto_6
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v2, v5, :cond_14

    const-wide v8, 0x4000cccccccccccdL    # 2.1

    float-to-double v1, v1

    mul-double/2addr v1, v8

    const-wide/high16 v8, 0x4004000000000000L    # 2.5

    add-double/2addr v1, v8

    goto :goto_8

    :cond_14
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    const/high16 v6, 0x40a00000    # 5.0f

    if-ne v2, v4, :cond_15

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v6

    add-float/2addr v1, v2

    goto :goto_7

    :cond_15
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    :goto_7
    float-to-double v1, v1

    .line 57
    :goto_8
    iget v6, v0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    int-to-double v8, v6

    mul-double/2addr v8, v1

    const-wide v1, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v1

    invoke-direct {v0, v8, v9}, Lcom/zellolab/research/ResearchVoiceEffects;->tap(D)F

    move-result v6

    .line 58
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v8, v4, :cond_16

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    int-to-double v8, v4

    iget-wide v12, v0, Lcom/zellolab/research/ResearchVoiceEffects;->phase:D

    const-wide v16, 0x3ffb333333333333L    # 1.7

    add-double v12, v12, v16

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide/high16 v16, 0x4010000000000000L    # 4.0

    mul-double v12, v12, v16

    const-wide/high16 v16, 0x4037000000000000L    # 23.0

    add-double v12, v12, v16

    mul-double/2addr v8, v12

    div-double/2addr v8, v1

    invoke-direct {v0, v8, v9}, Lcom/zellolab/research/ResearchVoiceEffects;->tap(D)F

    move-result v1

    add-float/2addr v6, v1

    mul-float/2addr v6, v15

    .line 59
    :cond_16
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v4, v5, :cond_17

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float v7, v6, v4

    :cond_17
    add-float v7, p1, v7

    aput v7, v1, v2

    .line 60
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    add-int/2addr v1, v11

    and-int/2addr v1, v14

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    .line 61
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v1, v3, :cond_18

    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    goto :goto_9

    :cond_18
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    .line 62
    :goto_9
    sub-float/2addr v10, v1

    mul-float v2, p1, v10

    mul-float/2addr v6, v1

    add-float/2addr v2, v6

    return v2

    .line 51
    :cond_19
    :goto_a
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceEffects;->rate:I

    int-to-double v1, v1

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v3, v9, :cond_1a

    const-wide v3, 0x3fd23d70a3d70a3dL    # 0.285

    goto :goto_b

    :cond_1a
    const-wide v3, 0x3fb5c28f5c28f5c3L    # 0.085

    :goto_b
    mul-double/2addr v1, v3

    invoke-direct {v0, v1, v2}, Lcom/zellolab/research/ResearchVoiceEffects;->tap(D)F

    move-result v1

    .line 52
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->delay:[F

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceEffects;->effect:I

    if-ne v4, v9, :cond_1b

    const v4, 0x3ec28f5c    # 0.38f

    goto :goto_c

    :cond_1b
    const v4, 0x3da3d70a    # 0.08f

    :goto_c
    mul-float/2addr v4, v1

    add-float v4, p1, v4

    aput v4, v2, v3

    .line 53
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    add-int/2addr v2, v11

    and-int/2addr v2, v14

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->write:I

    .line 54
    iget v2, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v2, v13

    sub-float/2addr v10, v2

    mul-float v2, p1, v10

    iget v3, v0, Lcom/zellolab/research/ResearchVoiceEffects;->amount:F

    mul-float/2addr v1, v3

    mul-float/2addr v1, v12

    add-float/2addr v2, v1

    return v2
.end method
