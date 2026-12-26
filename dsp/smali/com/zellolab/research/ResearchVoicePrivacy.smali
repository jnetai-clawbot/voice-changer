.class final Lcom/zellolab/research/ResearchVoicePrivacy;
.super Ljava/lang/Object;
.source "ResearchVoicePrivacy.java"


# static fields
.field private static final LPC_ORDER:I = 0xa

.field private static final ROOT_ITERATIONS:I = 0x12


# instance fields
.field private final analysis:[S

.field private final correlation:[D

.field private cursor:I

.field private final inputHistory:[D

.field private final lpc:[D

.field private final lpcNext:[D

.field private final nextImag:[D

.field private final nextReal:[D

.field private final outputHistory:[D

.field private final polyImag:[D

.field private final polyNextImag:[D

.field private final polyNextReal:[D

.field private final polyReal:[D

.field private privacyReady:Z

.field private profileSeed:I

.field private final rootImag:[D

.field private final rootReal:[D

.field private final warped:[D


# direct methods
.method constructor <init>()V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/16 v0, 0x780

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->analysis:[S

    .line 9
    const/16 v0, 0xb

    new-array v1, v0, [D

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    .line 10
    new-array v1, v0, [D

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    .line 11
    new-array v1, v0, [D

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    .line 12
    new-array v1, v0, [D

    iput-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    .line 13
    const/16 v1, 0xa

    new-array v2, v1, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    .line 14
    new-array v2, v1, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    .line 15
    new-array v2, v1, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextReal:[D

    .line 16
    new-array v2, v1, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextImag:[D

    .line 17
    new-array v2, v0, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    .line 18
    new-array v2, v0, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    .line 19
    new-array v2, v0, [D

    iput-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextReal:[D

    .line 20
    new-array v0, v0, [D

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextImag:[D

    .line 21
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->inputHistory:[D

    .line 22
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->outputHistory:[D

    .line 25
    return-void
.end method

.method private isFinite(D)Z
    .locals 1

    .line 176
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private privacyAlpha(Z)D
    .locals 4

    .line 86
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->profileSeed:I

    ushr-int/lit8 v0, v0, 0x8

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-double v0, v0

    const-wide v2, 0x40efffe000000000L    # 65535.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    .line 87
    if-eqz p1, :cond_0

    const-wide v2, 0x3fb47ae147ae147bL    # 0.08

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    goto :goto_0

    :cond_0
    const-wide v2, 0x3fa999999999999aL    # 0.05

    mul-double/2addr v0, v2

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    :goto_0
    add-double/2addr v0, v2

    return-wide v0
.end method

.method private reset()V
    .locals 4

    .line 180
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 181
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 182
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->inputHistory:[D

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 183
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->outputHistory:[D

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 184
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    const/4 v1, 0x0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    aput-wide v2, v0, v1

    .line 185
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    aput-wide v2, v0, v1

    .line 186
    iput-boolean v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->privacyReady:Z

    .line 187
    return-void
.end method

.method private shift([DD)V
    .locals 3

    .line 171
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-lez v0, :cond_0

    add-int/lit8 v1, v0, -0x1

    aget-wide v1, p1, v1

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 172
    :cond_0
    const/4 v0, 0x0

    aput-wide p2, p1, v0

    .line 173
    return-void
.end method

.method private updatePrivacyCoefficients([SIZ)Z
    .locals 20

    .line 43
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 44
    const/4 v1, 0x0

    move v4, v1

    :goto_0
    const/16 v5, 0xa

    if-gt v4, v5, :cond_1

    .line 45
    nop

    .line 46
    move-wide v6, v2

    move v5, v4

    :goto_1
    move/from16 v8, p2

    if-ge v5, v8, :cond_0

    .line 47
    aget-short v9, p1, v5

    int-to-double v9, v9

    const-wide/high16 v11, 0x40e0000000000000L    # 32768.0

    div-double/2addr v9, v11

    sub-int v13, v5, v4

    aget-short v13, p1, v13

    int-to-double v13, v13

    div-double/2addr v13, v11

    mul-double/2addr v9, v13

    add-double/2addr v6, v9

    .line 46
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 49
    :cond_0
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    aput-wide v6, v5, v4

    .line 44
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 51
    :cond_1
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    aget-wide v6, v4, v1

    const-wide v8, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpg-double v4, v6, v8

    if-gez v4, :cond_2

    return v1

    .line 53
    :cond_2
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    invoke-static {v4, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 54
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    aput-wide v3, v2, v1

    .line 55
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    aget-wide v6, v2, v1

    .line 56
    const/4 v2, 0x1

    move v8, v2

    :goto_2
    if-gt v8, v5, :cond_8

    .line 57
    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    aget-wide v10, v9, v8

    .line 58
    move v9, v2

    :goto_3
    if-ge v9, v8, :cond_3

    .line 59
    iget-object v12, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    aget-wide v13, v12, v9

    iget-object v12, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->correlation:[D

    sub-int v15, v8, v9

    aget-wide v15, v12, v15

    mul-double/2addr v13, v15

    add-double/2addr v10, v13

    .line 58
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 61
    :cond_3
    neg-double v9, v10

    const-wide v11, 0x3d719799812dea11L    # 1.0E-12

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v13

    div-double/2addr v9, v13

    .line 62
    const-wide v13, 0x3fee147ae147ae14L    # 0.94

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    const-wide v13, -0x4011eb851eb851ecL    # -0.94

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    .line 63
    move v13, v2

    :goto_4
    if-ge v13, v8, :cond_4

    .line 64
    iget-object v14, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    iget-object v15, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    aget-wide v16, v15, v13

    iget-object v15, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    sub-int v18, v8, v13

    aget-wide v18, v15, v18

    mul-double v18, v18, v9

    add-double v16, v16, v18

    aput-wide v16, v14, v13

    .line 63
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 66
    :cond_4
    move v13, v2

    :goto_5
    if-ge v13, v8, :cond_5

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    iget-object v15, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v16, v15, v13

    aput-wide v16, v14, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 67
    :cond_5
    iget-object v13, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    aput-wide v9, v13, v8

    .line 68
    mul-double/2addr v9, v9

    sub-double v9, v3, v9

    mul-double/2addr v6, v9

    .line 69
    cmpg-double v9, v6, v11

    if-lez v9, :cond_7

    invoke-direct {v0, v6, v7}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_6

    .line 56
    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 69
    :cond_7
    :goto_6
    return v1

    .line 72
    :cond_8
    move/from16 v6, p3

    invoke-direct {v0, v6}, Lcom/zellolab/research/ResearchVoicePrivacy;->privacyAlpha(Z)D

    move-result-wide v6

    .line 73
    iget-object v8, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    invoke-direct {v0, v8, v6, v7}, Lcom/zellolab/research/ResearchVoicePrivacy;->warpRoots([DD)Z

    move-result v6

    if-nez v6, :cond_9

    return v1

    .line 74
    :cond_9
    iget-boolean v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->privacyReady:Z

    if-eqz v6, :cond_a

    const-wide v6, 0x3fd1eb851eb851ecL    # 0.28

    goto :goto_7

    :cond_a
    move-wide v6, v3

    .line 75
    :goto_7
    move v8, v1

    :goto_8
    if-gt v8, v5, :cond_d

    .line 76
    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    aget-wide v11, v10, v8

    sub-double v13, v3, v6

    mul-double/2addr v11, v13

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpcNext:[D

    aget-wide v15, v10, v8

    mul-double/2addr v15, v6

    add-double/2addr v11, v15

    aput-wide v11, v9, v8

    .line 77
    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    aget-wide v11, v10, v8

    mul-double/2addr v11, v13

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v13, v10, v8

    mul-double/2addr v13, v6

    add-double/2addr v11, v13

    aput-wide v11, v9, v8

    .line 78
    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    aget-wide v10, v9, v8

    invoke-direct {v0, v10, v11}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v9

    if-eqz v9, :cond_c

    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    aget-wide v10, v9, v8

    invoke-direct {v0, v10, v11}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v9

    if-eqz v9, :cond_c

    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    aget-wide v10, v9, v8

    .line 79
    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x4034000000000000L    # 20.0

    cmpl-double v9, v9, v11

    if-lez v9, :cond_b

    goto :goto_9

    .line 75
    :cond_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 79
    :cond_c
    :goto_9
    return v1

    .line 81
    :cond_d
    iput-boolean v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->privacyReady:Z

    .line 82
    return v2
.end method

.method private warpRoots([DD)Z
    .locals 32

    .line 91
    move-object/from16 v0, p0

    .line 92
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 93
    int-to-double v3, v2

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v5

    .line 94
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide v8, 0x3feb851eb851eb85L    # 0.86

    mul-double/2addr v6, v8

    aput-wide v6, v5, v2

    .line 95
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v8, v3

    aput-wide v8, v5, v2

    .line 92
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 98
    :cond_0
    move v2, v1

    :goto_1
    const/16 v4, 0x12

    const-wide/16 v7, 0x0

    if-ge v2, v4, :cond_7

    .line 99
    move v4, v1

    :goto_2
    if-ge v4, v3, :cond_6

    .line 100
    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    aget-wide v11, v10, v4

    .line 101
    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    aget-wide v13, v10, v4

    .line 102
    nop

    .line 103
    nop

    .line 104
    move-wide/from16 v17, v7

    const/4 v10, 0x1

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    :goto_3
    if-gt v10, v3, :cond_1

    .line 105
    mul-double v19, v15, v11

    mul-double v21, v17, v13

    sub-double v19, v19, v21

    aget-wide v21, p1, v10

    add-double v19, v19, v21

    .line 106
    mul-double/2addr v15, v13

    mul-double v17, v17, v11

    add-double v17, v15, v17

    .line 107
    nop

    .line 108
    nop

    .line 104
    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v15, v19

    goto :goto_3

    .line 110
    :cond_1
    nop

    .line 111
    nop

    .line 112
    move v10, v1

    move-wide/from16 v21, v7

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    :goto_4
    if-ge v10, v3, :cond_3

    .line 113
    if-ne v10, v4, :cond_2

    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    const/16 v25, 0x1

    goto :goto_5

    .line 114
    :cond_2
    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    aget-wide v25, v5, v10

    sub-double v5, v11, v25

    .line 115
    const/16 v25, 0x1

    iget-object v9, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    aget-wide v26, v9, v10

    sub-double v26, v13, v26

    .line 116
    mul-double v28, v19, v5

    mul-double v30, v21, v26

    sub-double v28, v28, v30

    .line 117
    mul-double v19, v19, v26

    mul-double v21, v21, v5

    add-double v21, v19, v21

    .line 118
    nop

    .line 119
    move-wide/from16 v19, v28

    .line 112
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 121
    :cond_3
    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    const/16 v25, 0x1

    mul-double v5, v19, v19

    mul-double v9, v21, v21

    add-double/2addr v5, v9

    .line 122
    const-wide v9, 0x3bc79ca10c924223L    # 1.0E-20

    cmpg-double v9, v5, v9

    if-ltz v9, :cond_5

    invoke-direct {v0, v5, v6}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_6

    .line 123
    :cond_4
    mul-double v9, v15, v19

    mul-double v26, v17, v21

    add-double v9, v9, v26

    div-double/2addr v9, v5

    .line 124
    mul-double v17, v17, v19

    mul-double v15, v15, v21

    sub-double v17, v17, v15

    div-double v17, v17, v5

    .line 125
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextReal:[D

    sub-double/2addr v11, v9

    aput-wide v11, v5, v4

    .line 126
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextImag:[D

    sub-double v13, v13, v17

    aput-wide v13, v5, v4

    .line 99
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    .line 122
    :cond_5
    :goto_6
    return v1

    .line 128
    :cond_6
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextReal:[D

    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    invoke-static {v4, v1, v5, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->nextImag:[D

    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    invoke-static {v4, v1, v5, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 98
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 132
    :cond_7
    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    const/16 v25, 0x1

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    invoke-static {v2, v7, v8}, Ljava/util/Arrays;->fill([DD)V

    .line 133
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    invoke-static {v2, v7, v8}, Ljava/util/Arrays;->fill([DD)V

    .line 134
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aput-wide v23, v2, v1

    .line 135
    nop

    .line 136
    move v2, v1

    move v4, v2

    :goto_7
    if-ge v2, v3, :cond_c

    .line 137
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootReal:[D

    aget-wide v9, v5, v2

    .line 138
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->rootImag:[D

    aget-wide v11, v5, v2

    .line 139
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    .line 140
    invoke-direct {v0, v5, v6}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v13

    if-eqz v13, :cond_b

    const-wide/high16 v13, 0x4020000000000000L    # 8.0

    cmpl-double v13, v5, v13

    if-lez v13, :cond_8

    move v15, v1

    goto/16 :goto_9

    .line 141
    :cond_8
    const-wide v13, 0x3fef851eb851eb85L    # 0.985

    cmpl-double v15, v5, v13

    if-lez v15, :cond_9

    .line 142
    div-double/2addr v13, v5

    mul-double/2addr v9, v13

    .line 143
    mul-double/2addr v11, v13

    .line 145
    :cond_9
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v5

    .line 146
    nop

    .line 147
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    move/from16 v16, v2

    move-wide/from16 v1, p2

    invoke-static {v13, v14, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v13

    .line 146
    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->copySign(DD)D

    move-result-wide v5

    .line 148
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    .line 149
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v11, v9

    .line 150
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v9, v5

    .line 152
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextReal:[D

    invoke-static {v5, v7, v8}, Ljava/util/Arrays;->fill([DD)V

    .line 153
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextImag:[D

    invoke-static {v5, v7, v8}, Ljava/util/Arrays;->fill([DD)V

    .line 154
    const/4 v5, 0x0

    :goto_8
    if-gt v5, v4, :cond_a

    .line 155
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextReal:[D

    aget-wide v13, v6, v5

    iget-object v7, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v19, v7, v5

    add-double v13, v13, v19

    aput-wide v13, v6, v5

    .line 156
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextImag:[D

    aget-wide v7, v6, v5

    iget-object v13, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    aget-wide v19, v13, v5

    add-double v7, v7, v19

    aput-wide v7, v6, v5

    .line 157
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextReal:[D

    add-int/lit8 v7, v5, 0x1

    aget-wide v13, v6, v7

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v19, v8, v5

    mul-double v19, v19, v11

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    aget-wide v21, v8, v5

    mul-double v21, v21, v9

    sub-double v19, v19, v21

    sub-double v13, v13, v19

    aput-wide v13, v6, v7

    .line 158
    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextImag:[D

    aget-wide v13, v6, v7

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v19, v8, v5

    mul-double v19, v19, v9

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    aget-wide v21, v8, v5

    mul-double v21, v21, v11

    add-double v19, v19, v21

    sub-double v13, v13, v19

    aput-wide v13, v6, v7

    .line 154
    move v5, v7

    const-wide/16 v7, 0x0

    goto :goto_8

    .line 160
    :cond_a
    add-int/lit8 v4, v4, 0x1

    .line 161
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextReal:[D

    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    const/16 v7, 0xb

    const/4 v15, 0x0

    invoke-static {v5, v15, v6, v15, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 162
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyNextImag:[D

    iget-object v6, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    invoke-static {v5, v15, v6, v15, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 136
    add-int/lit8 v5, v16, 0x1

    move v2, v5

    move v1, v15

    const-wide/16 v7, 0x0

    goto/16 :goto_7

    .line 140
    :cond_b
    move v15, v1

    :goto_9
    return v15

    .line 164
    :cond_c
    const/4 v1, 0x0

    :goto_a
    if-gt v1, v3, :cond_f

    .line 165
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyReal:[D

    aget-wide v4, v2, v1

    invoke-direct {v0, v4, v5}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoicePrivacy;->polyImag:[D

    aget-wide v4, v2, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3fb47ae147ae147bL    # 0.08

    cmpl-double v2, v4, v6

    if-lez v2, :cond_d

    goto :goto_b

    .line 164
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 165
    :cond_e
    :goto_b
    const/4 v15, 0x0

    return v15

    .line 167
    :cond_f
    return v25
.end method


# virtual methods
.method configure(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->profileSeed:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->cursor:I

    invoke-direct {p0}, Lcom/zellolab/research/ResearchVoicePrivacy;->reset()V

    return-void
.end method

.method sample(FIZ)F
    .locals 9

    .line 28
    div-int/lit8 p2, p2, 0x32

    .line 29
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->analysis:[S

    iget v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->cursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->cursor:I

    const/high16 v2, 0x47000000    # 32768.0f

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0x7fff

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, -0x8000

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-short v2, v2

    aput-short v2, v0, v1

    .line 30
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->cursor:I

    if-ne v0, p2, :cond_0

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->analysis:[S

    invoke-direct {p0, v0, p2, p3}, Lcom/zellolab/research/ResearchVoicePrivacy;->updatePrivacyCoefficients([SIZ)Z

    const/4 p2, 0x0

    iput p2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->cursor:I

    .line 31
    :cond_0
    iget-boolean p2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->privacyReady:Z

    if-nez p2, :cond_1

    return p1

    .line 32
    :cond_1
    float-to-double p1, p1

    .line 33
    const/4 v0, 0x1

    move-wide v2, p1

    move v1, v0

    :goto_0
    const/16 v4, 0xa

    if-gt v1, v4, :cond_2

    iget-object v4, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->lpc:[D

    aget-wide v5, v4, v1

    iget-object v4, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->inputHistory:[D

    add-int/lit8 v7, v1, -0x1

    aget-wide v7, v4, v7

    mul-double/2addr v5, v7

    add-double/2addr v2, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 34
    :cond_2
    nop

    .line 35
    nop

    :goto_1
    if-gt v0, v4, :cond_3

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->warped:[D

    aget-wide v5, v1, v0

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->outputHistory:[D

    add-int/lit8 v7, v0, -0x1

    aget-wide v7, v1, v7

    mul-double/2addr v5, v7

    sub-double/2addr v2, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 36
    :cond_3
    invoke-direct {p0, v2, v3}, Lcom/zellolab/research/ResearchVoicePrivacy;->isFinite(D)Z

    move-result v0

    if-nez v0, :cond_4

    move-wide v2, p1

    .line 37
    :cond_4
    const-wide v0, 0x3ff2666666666666L    # 1.15

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v2, -0x400d99999999999aL    # -1.15

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 38
    iget-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->inputHistory:[D

    invoke-direct {p0, v2, p1, p2}, Lcom/zellolab/research/ResearchVoicePrivacy;->shift([DD)V

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoicePrivacy;->outputHistory:[D

    invoke-direct {p0, v2, v0, v1}, Lcom/zellolab/research/ResearchVoicePrivacy;->shift([DD)V

    .line 39
    if-eqz p3, :cond_5

    const-wide v2, 0x3fec28f5c28f5c29L    # 0.88

    goto :goto_2

    :cond_5
    const-wide v2, 0x3fe51eb851eb851fL    # 0.66

    .line 40
    :goto_2
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v2

    mul-double/2addr p1, v4

    mul-double/2addr v0, v2

    add-double/2addr p1, v0

    double-to-float p1, p1

    return p1
.end method
