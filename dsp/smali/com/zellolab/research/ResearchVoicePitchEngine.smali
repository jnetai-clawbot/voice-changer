.class final Lcom/zellolab/research/ResearchVoicePitchEngine;
.super Ljava/lang/Object;
.source "ResearchVoicePitchEngine.java"


# static fields
.field private static final BUFFER_MASK:I = 0x7fff

.field private static final BUFFER_SIZE:I = 0x8000

.field private static final PHASE_BITS:I = 0x14

.field private static final PHASE_HALF:I = 0x80000

.field private static final PHASE_MASK:I = 0xfffff

.field private static final PHASE_ONE:I = 0x100000


# instance fields
.field private final echoBuffer:[S

.field private echoIndex:I

.field private effectPhase:I

.field private filterLast:I

.field private filterLow:I

.field private held:I

.field private holdCount:I

.field private final pitchBuffer:[S

.field private pitchPhase:I

.field private primed:I

.field private radioBurst:I

.field private radioEnvelope:I

.field private radioNoise:I

.field private radioOpen:Z

.field private toneLow:I

.field private writeIndex:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const v0, 0x8000

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchBuffer:[S

    .line 22
    const/16 v0, 0x4000

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    .line 34
    const v0, 0x41c64e6d

    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioNoise:I

    .line 38
    return-void
.end method

.method private delayQ20(IIIZ)I
    .locals 0

    .line 183
    if-eqz p4, :cond_0

    const/high16 p4, 0x100000

    sub-int p3, p4, p3

    .line 184
    :cond_0
    shl-int/lit8 p1, p1, 0x14

    mul-int/2addr p2, p3

    add-int/2addr p1, p2

    return p1
.end method

.method private echo([SII)V
    .locals 6

    .line 214
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 p3, p3, 0x7

    const/16 v1, 0x258

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 215
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoIndex:I

    .line 216
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_2

    .line 217
    sub-int v3, v0, p3

    .line 218
    if-gez v3, :cond_0

    iget-object v4, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    array-length v4, v4

    add-int/2addr v3, v4

    .line 219
    :cond_0
    aget-short v4, p1, v2

    .line 220
    iget-object v5, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    aget-short v3, v5, v3

    mul-int/lit8 v3, v3, 0x7

    div-int/lit8 v3, v3, 0x19

    add-int/2addr v3, v4

    .line 221
    invoke-direct {p0, v3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v3

    aput-short v3, p1, v2

    .line 222
    iget-object v3, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    int-to-short v4, v4

    aput-short v4, v3, v0

    .line 223
    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    array-length v3, v3

    if-lt v0, v3, :cond_1

    move v0, v1

    .line 216
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 225
    :cond_2
    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoIndex:I

    .line 226
    return-void
.end method

.method private glitch([SI)V
    .locals 5

    .line 295
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->held:I

    .line 296
    iget v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->holdCount:I

    .line 297
    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_1

    .line 298
    aget-short v3, p1, v2

    .line 299
    const/4 v4, 0x4

    if-gtz v1, :cond_0

    .line 300
    nop

    .line 301
    move v0, v3

    move v1, v4

    .line 303
    :cond_0
    mul-int/2addr v3, v4

    add-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x5

    invoke-direct {p0, v3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v3

    aput-short v3, p1, v2

    .line 304
    add-int/lit8 v1, v1, -0x1

    .line 297
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 306
    :cond_1
    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->held:I

    .line 307
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->holdCount:I

    .line 308
    return-void
.end method

.method private radio([SII)V
    .locals 11

    .line 229
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLow:I

    .line 230
    iget v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLast:I

    .line 231
    iget v2, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioEnvelope:I

    .line 232
    iget v3, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioNoise:I

    .line 233
    iget v4, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioBurst:I

    .line 234
    iget-boolean v5, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioOpen:Z

    .line 235
    div-int/lit8 p3, p3, 0x64

    const/16 v6, 0x18

    invoke-static {v6, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 236
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, p2, :cond_7

    .line 237
    aget-short v8, p1, v7

    .line 238
    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v9

    .line 239
    sub-int/2addr v9, v2

    if-eqz v5, :cond_0

    const/16 v10, 0x60

    goto :goto_1

    :cond_0
    const/16 v10, 0x20

    :goto_1
    div-int/2addr v9, v10

    add-int/2addr v2, v9

    .line 240
    const/4 v9, 0x1

    if-eqz v5, :cond_1

    const/16 v10, 0xdc

    if-le v2, v10, :cond_2

    goto :goto_2

    :cond_1
    const/16 v10, 0x168

    if-le v2, v10, :cond_2

    :goto_2
    goto :goto_3

    :cond_2
    move v9, v6

    .line 241
    :goto_3
    if-eq v9, v5, :cond_3

    .line 242
    nop

    .line 243
    move v4, p3

    move v5, v9

    .line 245
    :cond_3
    sub-int v9, v8, v0

    div-int/lit8 v9, v9, 0xc

    add-int/2addr v0, v9

    .line 246
    sub-int v9, v8, v0

    .line 247
    sub-int v1, v9, v1

    .line 248
    nop

    .line 249
    mul-int/lit8 v8, v8, 0x5

    mul-int/lit8 v10, v9, 0x2

    add-int/2addr v8, v10

    add-int/2addr v8, v1

    div-int/lit8 v8, v8, 0x8

    .line 250
    div-int/lit16 v8, v8, 0x100

    mul-int/lit16 v8, v8, 0x100

    .line 251
    if-lez v4, :cond_6

    .line 252
    const v1, 0x41c64e6d

    mul-int/2addr v3, v1

    add-int/lit16 v3, v3, 0x3039

    .line 255
    and-int/lit8 v1, v3, 0xf

    if-nez v1, :cond_5

    .line 256
    mul-int/lit8 v1, v4, 0xa

    add-int/lit16 v1, v1, 0xb4

    const/16 v10, 0x44c

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 257
    const/high16 v10, 0x10000

    and-int/2addr v10, v3

    if-nez v10, :cond_4

    neg-int v1, v1

    :cond_4
    add-int/2addr v8, v1

    .line 259
    :cond_5
    add-int/lit8 v4, v4, -0x1

    .line 261
    :cond_6
    mul-int/lit8 v8, v8, 0x9

    div-int/lit8 v8, v8, 0x8

    invoke-direct {p0, v8}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v1

    aput-short v1, p1, v7

    .line 236
    add-int/lit8 v7, v7, 0x1

    move v1, v9

    goto :goto_0

    .line 263
    :cond_7
    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLow:I

    .line 264
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLast:I

    .line 265
    iput v2, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioEnvelope:I

    .line 266
    iput v3, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioNoise:I

    .line 267
    iput v4, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioBurst:I

    .line 268
    iput-boolean v5, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioOpen:Z

    .line 269
    return-void
.end method

.method private radioBlend([SI)V
    .locals 4

    .line 272
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLow:I

    .line 273
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    .line 274
    aget-short v2, p1, v1

    .line 275
    sub-int v3, v2, v0

    div-int/lit8 v3, v3, 0xa

    add-int/2addr v0, v3

    .line 276
    sub-int v3, v2, v0

    .line 277
    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x5

    invoke-direct {p0, v2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v2

    aput-short v2, p1, v1

    .line 273
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 279
    :cond_0
    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLow:I

    .line 280
    return-void
.end method

.method private readInterpolated(II)I
    .locals 6

    .line 188
    int-to-long v0, p1

    const/16 p1, 0x14

    shl-long/2addr v0, p1

    int-to-long v2, p2

    sub-long/2addr v0, v2

    .line 189
    shr-long v2, v0, p1

    long-to-int p2, v2

    and-int/lit16 p2, p2, 0x7fff

    .line 190
    long-to-int v0, v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    .line 191
    iget-object v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchBuffer:[S

    aget-short v1, v1, p2

    .line 192
    iget-object v2, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchBuffer:[S

    add-int/lit8 p2, p2, 0x1

    and-int/lit16 p2, p2, 0x7fff

    aget-short p2, v2, p2

    .line 193
    sub-int/2addr p2, v1

    int-to-long v2, p2

    int-to-long v4, v0

    mul-long/2addr v2, v4

    shr-long p1, v2, p1

    long-to-int p1, p1

    add-int/2addr v1, p1

    return v1
.end method

.method private softClip(I)S
    .locals 2

    .line 311
    if-gez p1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 312
    :goto_0
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 313
    const/16 v1, 0x6590

    if-le p1, v1, :cond_1

    add-int/lit16 p1, p1, -0x6590

    div-int/lit8 p1, p1, 0x4

    add-int/2addr p1, v1

    .line 314
    :cond_1
    const/16 v1, 0x7fff

    if-le p1, v1, :cond_2

    move p1, v1

    .line 315
    :cond_2
    mul-int/2addr v0, p1

    int-to-short p1, v0

    return p1
.end method

.method private synth([SII)V
    .locals 5

    .line 283
    div-int/lit8 p3, p3, 0x54

    const/16 v0, 0x20

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 284
    iget v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->effectPhase:I

    .line 285
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_2

    .line 286
    aget-short v3, p1, v2

    .line 287
    div-int/lit8 v4, p3, 0x2

    if-ge v0, v4, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    neg-int v4, v3

    .line 288
    :goto_1
    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x5

    invoke-direct {p0, v3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v3

    aput-short v3, p1, v2

    .line 289
    add-int/lit8 v0, v0, 0x1

    if-lt v0, p3, :cond_1

    move v0, v1

    .line 285
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 291
    :cond_2
    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->effectPhase:I

    .line 292
    return-void
.end method

.method private tremolo([SIIII)V
    .locals 4

    .line 201
    const/4 v0, 0x1

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    div-int/2addr p3, p4

    const/16 p4, 0x20

    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 202
    iget p4, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->effectPhase:I

    .line 203
    const/16 v0, 0x19

    invoke-static {v0, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    const/4 v0, 0x0

    invoke-static {v0, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    .line 204
    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 205
    div-int/lit8 v2, p3, 0x2

    sub-int/2addr v2, p4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 206
    rsub-int/lit8 v3, p5, 0x64

    mul-int/2addr v2, p5

    mul-int/lit8 v2, v2, 0x2

    div-int/2addr v2, p3

    add-int/2addr v3, v2

    .line 207
    aget-short v2, p1, v1

    mul-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x64

    invoke-direct {p0, v2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v2

    aput-short v2, p1, v1

    .line 208
    add-int/lit8 p4, p4, 0x1

    if-lt p4, p3, :cond_0

    move p4, v0

    .line 204
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 210
    :cond_1
    iput p4, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->effectPhase:I

    .line 211
    return-void
.end method

.method private triangleWeight(I)I
    .locals 1

    .line 197
    const/high16 v0, 0x80000

    if-ge p1, v0, :cond_0

    shl-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x100000

    sub-int/2addr v0, p1

    shl-int/lit8 p1, v0, 0x1

    :goto_0
    return p1
.end method


# virtual methods
.method pitch([SIIIII)V
    .locals 22

    .line 133
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    div-int/lit8 v5, v1, 0x32

    const/16 v6, 0x780

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/16 v6, 0xa0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 134
    div-int/lit16 v1, v1, 0x3e8

    const/16 v6, 0x18

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 135
    add-int v6, v1, v5

    add-int/lit8 v6, v6, 0x4

    .line 136
    const/high16 v7, 0x10000

    sub-int v8, v2, v7

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 137
    int-to-long v8, v8

    const/16 v10, 0x14

    shl-long/2addr v8, v10

    const-wide/32 v11, 0x10000

    int-to-long v13, v5

    mul-long/2addr v13, v11

    div-long/2addr v8, v13

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    .line 139
    const/4 v9, 0x0

    if-lt v2, v7, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v9

    .line 140
    :goto_0
    iget v7, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchPhase:I

    .line 141
    iget v11, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->writeIndex:I

    .line 142
    iget v12, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->primed:I

    .line 143
    iget v13, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->toneLow:I

    .line 145
    nop

    :goto_1
    move/from16 v14, p2

    if-ge v9, v14, :cond_4

    .line 146
    aget-short v15, p1, v9

    .line 147
    move/from16 p3, v10

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchBuffer:[S

    move/from16 v16, v8

    int-to-short v8, v15

    aput-short v8, v10, v11

    .line 148
    nop

    .line 149
    const v8, 0xfffff

    if-ge v12, v6, :cond_1

    .line 150
    add-int/lit8 v12, v12, 0x1

    move/from16 v17, v1

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 p4, v8

    move v8, v2

    goto :goto_2

    .line 152
    :cond_1
    const/high16 v10, 0x80000

    add-int/2addr v10, v7

    and-int/2addr v10, v8

    .line 153
    move/from16 p4, v8

    invoke-direct {v0, v1, v5, v7, v2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->delayQ20(IIIZ)I

    move-result v8

    .line 154
    invoke-direct {v0, v1, v5, v10, v2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->delayQ20(IIIZ)I

    move-result v10

    .line 155
    invoke-direct {v0, v11, v8}, Lcom/zellolab/research/ResearchVoicePitchEngine;->readInterpolated(II)I

    move-result v8

    .line 156
    invoke-direct {v0, v11, v10}, Lcom/zellolab/research/ResearchVoicePitchEngine;->readInterpolated(II)I

    move-result v10

    .line 157
    move/from16 v17, v1

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoicePitchEngine;->triangleWeight(I)I

    move-result v1

    .line 158
    move/from16 v18, v5

    move/from16 v19, v6

    int-to-long v5, v8

    move-wide/from16 v20, v5

    int-to-long v5, v1

    mul-long v5, v5, v20

    move/from16 v20, v1

    move v8, v2

    int-to-long v1, v10

    const/high16 v10, 0x100000

    sub-int v10, v10, v20

    move-wide/from16 v20, v1

    int-to-long v1, v10

    mul-long v1, v1, v20

    add-long/2addr v5, v1

    shr-long v1, v5, p3

    long-to-int v1, v1

    .line 160
    int-to-long v5, v15

    const v2, 0x8000

    sub-int/2addr v2, v3

    move-wide/from16 v20, v5

    int-to-long v5, v2

    mul-long v5, v5, v20

    int-to-long v1, v1

    move-wide/from16 v20, v1

    int-to-long v1, v3

    mul-long v1, v1, v20

    add-long/2addr v5, v1

    const/16 v1, 0xf

    shr-long v1, v5, v1

    long-to-int v15, v1

    .line 164
    :goto_2
    sub-int v1, v15, v13

    div-int/lit8 v1, v1, 0x7

    add-int/2addr v13, v1

    .line 165
    if-lez v4, :cond_2

    .line 166
    sub-int v1, v15, v13

    mul-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x6

    add-int/2addr v15, v1

    goto :goto_3

    .line 167
    :cond_2
    if-gez v4, :cond_3

    .line 168
    neg-int v1, v4

    .line 169
    rsub-int/lit8 v2, v1, 0x4

    mul-int/2addr v15, v2

    mul-int/2addr v1, v13

    add-int/2addr v15, v1

    div-int/lit8 v15, v15, 0x4

    .line 171
    :cond_3
    :goto_3
    invoke-direct {v0, v15}, Lcom/zellolab/research/ResearchVoicePitchEngine;->softClip(I)S

    move-result v1

    aput-short v1, p1, v9

    .line 172
    add-int/lit8 v11, v11, 0x1

    and-int/lit16 v11, v11, 0x7fff

    .line 173
    add-int v7, v7, v16

    and-int v7, v7, p4

    .line 145
    add-int/lit8 v9, v9, 0x1

    move/from16 v10, p3

    move v2, v8

    move/from16 v8, v16

    move/from16 v1, v17

    move/from16 v5, v18

    move/from16 v6, v19

    goto/16 :goto_1

    .line 176
    :cond_4
    iput v11, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->writeIndex:I

    .line 177
    iput v12, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->primed:I

    .line 178
    iput v7, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchPhase:I

    .line 179
    iput v13, v0, Lcom/zellolab/research/ResearchVoicePitchEngine;->toneLow:I

    .line 180
    return-void
.end method

.method process([SIIII)V
    .locals 15

    .line 60
    packed-switch p4, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    .line 123
    :pswitch_1
    and-int/lit8 v0, p5, 0x1

    if-nez v0, :cond_0

    const v0, 0xf333

    goto :goto_0

    :cond_0
    const v0, 0x10ccd

    :goto_0
    move v5, v0

    .line 124
    const/16 v6, 0x3333

    const/4 v7, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-virtual/range {v1 .. v7}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 125
    goto/16 :goto_1

    .line 117
    :pswitch_2
    const/16 v13, 0x70a4

    const/4 v14, -0x2

    const v12, 0xc28f

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 118
    invoke-direct/range {p0 .. p2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioBlend([SI)V

    .line 119
    goto/16 :goto_1

    .line 114
    :pswitch_3
    const/16 v13, 0x4b85

    const/4 v14, 0x0

    const v12, 0x1199a

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 115
    goto/16 :goto_1

    .line 111
    :pswitch_4
    const/16 v13, 0x50a4

    const/4 v14, 0x1

    const v12, 0x12e14

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 112
    goto/16 :goto_1

    .line 107
    :pswitch_5
    const/16 v13, 0x68f6

    const/4 v14, -0x2

    const v12, 0xc7ae

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 108
    goto/16 :goto_1

    .line 104
    :pswitch_6
    const/16 v13, 0x628f

    const/4 v14, -0x1

    const v12, 0xdc29

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 105
    goto/16 :goto_1

    .line 101
    :pswitch_7
    const/16 v13, 0x570a

    const/4 v14, 0x0

    const v12, 0xf0a4

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 102
    goto/16 :goto_1

    .line 98
    :pswitch_8
    const/16 v13, 0x6b85

    const/4 v14, 0x2

    const v12, 0x13852

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 99
    goto/16 :goto_1

    .line 95
    :pswitch_9
    const/16 v13, 0x651f

    const/4 v14, 0x1

    const v12, 0x12666

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 96
    goto/16 :goto_1

    .line 92
    :pswitch_a
    const/16 v13, 0x5d71

    const/4 v14, 0x0

    const v12, 0x1147b

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 93
    goto/16 :goto_1

    .line 89
    :pswitch_b
    invoke-direct/range {p0 .. p2}, Lcom/zellolab/research/ResearchVoicePitchEngine;->glitch([SI)V

    .line 90
    goto/16 :goto_1

    .line 86
    :pswitch_c
    invoke-direct/range {p0 .. p3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->synth([SII)V

    .line 87
    goto/16 :goto_1

    .line 83
    :pswitch_d
    invoke-direct/range {p0 .. p3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->radio([SII)V

    .line 84
    goto/16 :goto_1

    .line 80
    :pswitch_e
    invoke-direct/range {p0 .. p3}, Lcom/zellolab/research/ResearchVoicePitchEngine;->echo([SII)V

    .line 81
    goto/16 :goto_1

    .line 77
    :pswitch_f
    const/16 v13, 0x628f

    const/4 v14, -0x1

    const v12, 0xca3d

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 78
    goto :goto_1

    .line 74
    :pswitch_10
    const/16 v13, 0x67ae

    const/4 v14, 0x2

    const v12, 0x151ec

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 75
    goto :goto_1

    .line 70
    :pswitch_11
    const/16 v13, 0x6f5c

    const/4 v14, -0x2

    const v12, 0xae14

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 71
    const/4 v12, 0x4

    const/16 v13, 0xd

    invoke-direct/range {v8 .. v13}, Lcom/zellolab/research/ResearchVoicePitchEngine;->tremolo([SIIII)V

    .line 72
    goto :goto_1

    .line 66
    :pswitch_12
    const/16 v13, 0x5c29

    const/4 v14, 0x1

    const v12, 0x11eb8

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 67
    const/16 v12, 0x11

    const/16 v13, 0x8

    invoke-direct/range {v8 .. v13}, Lcom/zellolab/research/ResearchVoicePitchEngine;->tremolo([SIIII)V

    .line 68
    goto :goto_1

    .line 62
    :pswitch_13
    const/16 v13, 0x6ccd

    const/4 v14, -0x2

    const v12, 0xbd71

    move-object v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {v8 .. v14}, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitch([SIIIII)V

    .line 63
    const/4 v12, 0x5

    const/16 v13, 0xa

    invoke-direct/range {v8 .. v13}, Lcom/zellolab/research/ResearchVoicePitchEngine;->tremolo([SIIII)V

    .line 64
    nop

    .line 129
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_13
        :pswitch_0
        :pswitch_0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method reset()V
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchBuffer:[S

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([SS)V

    .line 42
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoBuffer:[S

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([SS)V

    .line 43
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->writeIndex:I

    .line 44
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->primed:I

    .line 45
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->pitchPhase:I

    .line 46
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->toneLow:I

    .line 47
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLow:I

    .line 48
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->filterLast:I

    .line 49
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->effectPhase:I

    .line 50
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->held:I

    .line 51
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->holdCount:I

    .line 52
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->echoIndex:I

    .line 53
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioEnvelope:I

    .line 54
    const v0, 0x41c64e6d

    iput v0, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioNoise:I

    .line 55
    iput v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioBurst:I

    .line 56
    iput-boolean v1, p0, Lcom/zellolab/research/ResearchVoicePitchEngine;->radioOpen:Z

    .line 57
    return-void
.end method
