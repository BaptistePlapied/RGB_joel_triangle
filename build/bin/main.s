	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 2	sdk_version 15, 2
	.globl	_render                         ; -- Begin function render
	.p2align	2
_render:                                ; @render
Lfunc_begin0:
	.file	1 "/Users/baptisteplapied/PrPj/PjCTe/LilPjC/\342\210\206_RGB" "src/main.c"
	.loc	1 86 0                          ; src/main.c:86:0
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-16]
	stur	w1, [x29, #-20]
	stur	w2, [x29, #-24]
	stur	x3, [x29, #-32]
Ltmp0:
	.loc	1 87 24 prologue_end            ; src/main.c:87:24
	ldur	x0, [x29, #-16]
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x1, l_.str@PAGE
	add	x1, x1, l_.str@PAGEOFF
	.loc	1 87 18                         ; src/main.c:87:18
	bl	_fopen
	.loc	1 87 11                         ; src/main.c:87:11
	str	x0, [sp, #40]
Ltmp1:
	.loc	1 88 9 is_stmt 1                ; src/main.c:88:9
	ldr	x8, [sp, #40]
	.loc	1 88 14 is_stmt 0               ; src/main.c:88:14
	subs	x8, x8, #0
	cset	w8, ne
Ltmp2:
	.loc	1 88 9                          ; src/main.c:88:9
	tbnz	w8, #0, LBB0_2
	b	LBB0_1
LBB0_1:
Ltmp3:
	.loc	1 0 0                           ; src/main.c:0:0
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	.loc	1 89 9 is_stmt 1                ; src/main.c:89:9
	bl	_printf
	mov	w8, #0
	.loc	1 90 9                          ; src/main.c:90:9
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-1]
	b	LBB0_7
Ltmp4:
LBB0_2:
	.loc	1 92 13                         ; src/main.c:92:13
	ldr	x0, [sp, #40]
	.loc	1 92 36 is_stmt 0               ; src/main.c:92:36
	ldur	w8, [x29, #-20]
                                        ; implicit-def: $x10
	mov	x10, x8
	.loc	1 92 39                         ; src/main.c:92:39
	ldur	w9, [x29, #-24]
                                        ; implicit-def: $x8
	mov	x8, x9
	.loc	1 92 5                          ; src/main.c:92:5
	mov	x9, sp
	str	x10, [x9]
	str	x8, [x9, #8]
	mov	x8, #255
	str	x8, [x9, #16]
	.loc	1 0 0                           ; src/main.c:0:0
	adrp	x1, l_.str.2@PAGE
	add	x1, x1, l_.str.2@PAGEOFF
	.loc	1 92 5                          ; src/main.c:92:5
	bl	_fprintf
Ltmp5:
	.loc	1 93 14 is_stmt 1               ; src/main.c:93:14
	str	wzr, [sp, #36]
	.loc	1 93 10 is_stmt 0               ; src/main.c:93:10
	b	LBB0_3
LBB0_3:                                 ; =>This Inner Loop Header: Depth=1
Ltmp6:
	.loc	1 93 21                         ; src/main.c:93:21
	ldr	w8, [sp, #36]
	.loc	1 93 25                         ; src/main.c:93:25
	ldur	w9, [x29, #-20]
	.loc	1 93 29                         ; src/main.c:93:29
	ldur	w10, [x29, #-24]
	.loc	1 93 27                         ; src/main.c:93:27
	mul	w9, w9, w10
	.loc	1 93 23                         ; src/main.c:93:23
	subs	w8, w8, w9
	cset	w8, ge
Ltmp7:
	.loc	1 93 5                          ; src/main.c:93:5
	tbnz	w8, #0, LBB0_6
	b	LBB0_4
LBB0_4:                                 ;   in Loop: Header=BB0_3 Depth=1
Ltmp8:
	.loc	1 94 17 is_stmt 1               ; src/main.c:94:17
	ldr	x0, [sp, #40]
	.loc	1 94 36 is_stmt 0               ; src/main.c:94:36
	ldur	x8, [x29, #-32]
	ldrsw	x9, [sp, #36]
	mov	x10, #3
	mul	x9, x9, x10
	ldrb	w12, [x8, x9]
	ldur	x8, [x29, #-32]
	ldrsw	x9, [sp, #36]
	mul	x9, x9, x10
	add	x8, x8, x9
	ldrb	w11, [x8, #1]
	ldur	x8, [x29, #-32]
	ldrsw	x9, [sp, #36]
	mul	x9, x9, x10
	add	x8, x8, x9
	ldrb	w10, [x8, #2]
	.loc	1 94 9                          ; src/main.c:94:9
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x12
	str	x8, [x9]
                                        ; implicit-def: $x8
	mov	x8, x11
	str	x8, [x9, #8]
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9, #16]
	.loc	1 0 0                           ; src/main.c:0:0
	adrp	x1, l_.str.3@PAGE
	add	x1, x1, l_.str.3@PAGEOFF
	.loc	1 94 9                          ; src/main.c:94:9
	bl	_fprintf
	.loc	1 95 5 is_stmt 1                ; src/main.c:95:5
	b	LBB0_5
Ltmp9:
LBB0_5:                                 ;   in Loop: Header=BB0_3 Depth=1
	.loc	1 93 33                         ; src/main.c:93:33
	ldr	w8, [sp, #36]
	add	w8, w8, #1
	str	w8, [sp, #36]
	.loc	1 93 5 is_stmt 0                ; src/main.c:93:5
	b	LBB0_3
Ltmp10:
LBB0_6:
	.loc	1 96 12 is_stmt 1               ; src/main.c:96:12
	ldr	x0, [sp, #40]
	.loc	1 96 5 is_stmt 0                ; src/main.c:96:5
	bl	_fclose
	mov	w8, #1
	.loc	1 97 5 is_stmt 1                ; src/main.c:97:5
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-1]
	b	LBB0_7
LBB0_7:
	.loc	1 98 1                          ; src/main.c:98:1
	ldurb	w8, [x29, #-1]
	and	w0, w8, #0x1
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
Ltmp11:
Lfunc_end0:
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3                               ; -- Begin function render_img_triangle
lCPI1_0:
	.quad	0x4010c152382d7365              ; double 4.1887902047863905
lCPI1_1:
	.quad	0x4000c152382d7365              ; double 2.0943951023931953
lCPI1_2:
	.quad	0x401921fb54442d18              ; double 6.2831853071795862
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_render_img_triangle
	.p2align	2
_render_img_triangle:                   ; @render_img_triangle
Lfunc_begin1:
	.loc	1 113 0                         ; src/main.c:113:0
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	sub	sp, sp, #304
	stur	x0, [x29, #-256]                ; 8-byte Folded Spill
Ltmp12:
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Ltmp13:
	;DEBUG_VALUE: render_img_triangle:info <- [$x0+0]
	.loc	1 115 29 prologue_end           ; src/main.c:115:29
	ldr	x8, [x0]
	.loc	1 115 17 is_stmt 0              ; src/main.c:115:17
	stur	x8, [x29, #-104]
	.loc	1 116 24 is_stmt 1              ; src/main.c:116:24
	ldr	w8, [x0, #8]
	.loc	1 116 15 is_stmt 0              ; src/main.c:116:15
	stur	w8, [x29, #-108]
	.loc	1 117 24 is_stmt 1              ; src/main.c:117:24
	ldr	w8, [x0, #12]
	.loc	1 117 15 is_stmt 0              ; src/main.c:117:15
	stur	w8, [x29, #-112]
	.loc	1 118 28 is_stmt 1              ; src/main.c:118:28
	ldr	w8, [x0, #16]
	.loc	1 118 15 is_stmt 0              ; src/main.c:118:15
	stur	w8, [x29, #-116]
	.loc	1 119 25 is_stmt 1              ; src/main.c:119:25
	ldr	s0, [x0, #20]
	.loc	1 119 11 is_stmt 0              ; src/main.c:119:11
	stur	s0, [x29, #-120]
	.loc	1 120 24 is_stmt 1              ; src/main.c:120:24
	ldr	s0, [x0, #24]
	.loc	1 120 11 is_stmt 0              ; src/main.c:120:11
	stur	s0, [x29, #-124]
	.loc	1 121 26 is_stmt 1              ; src/main.c:121:26
	ldr	s0, [x0, #28]
	.loc	1 121 11 is_stmt 0              ; src/main.c:121:11
	stur	s0, [x29, #-128]
	.loc	1 122 22 is_stmt 1              ; src/main.c:122:22
	ldrh	w8, [x0, #32]
	sturh	w8, [x29, #-132]
	ldrb	w8, [x0, #34]
	sturb	w8, [x29, #-130]
	.loc	1 123 22                        ; src/main.c:123:22
	add	x8, x0, #35
	ldrh	w8, [x8]
	sturh	w8, [x29, #-136]
	ldrb	w8, [x0, #37]
	sturb	w8, [x29, #-134]
	.loc	1 124 22                        ; src/main.c:124:22
	ldrh	w8, [x0, #38]
	sturh	w8, [x29, #-140]
	ldrb	w8, [x0, #40]
	sturb	w8, [x29, #-138]
Ltmp14:
	.loc	1 126 9                         ; src/main.c:126:9
	ldur	s0, [x29, #-120]
	fcvt	d0, s0
	.loc	1 126 30 is_stmt 0              ; src/main.c:126:30
	ldur	s1, [x29, #-108]
	.loc	1 126 23                        ; src/main.c:126:23
	scvtf	s1, s1
	fmov	s3, #2.00000000
	.loc	1 126 32                        ; src/main.c:126:32
	fdiv	s1, s1, s3
	.loc	1 126 23                        ; src/main.c:126:23
	fcvt	d1, s1
	.loc	1 126 44                        ; src/main.c:126:44
	ldur	s2, [x29, #-112]
	.loc	1 126 37                        ; src/main.c:126:37
	scvtf	s2, s2
	.loc	1 126 46                        ; src/main.c:126:46
	fdiv	s2, s2, s3
	.loc	1 126 37                        ; src/main.c:126:37
	fcvt	d2, s2
	.loc	1 126 18                        ; src/main.c:126:18
	fminnm	d1, d1, d2
	.loc	1 126 16                        ; src/main.c:126:16
	fcmp	d0, d1
	cset	w8, le
Ltmp15:
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 126 9                         ; src/main.c:126:9
	tbnz	w8, #0, LBB1_2
	b	LBB1_1
Ltmp16:
LBB1_1:
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 127 30 is_stmt 1              ; src/main.c:127:30
	ldur	s0, [x29, #-108]
	.loc	1 127 23 is_stmt 0              ; src/main.c:127:23
	scvtf	s0, s0
	fmov	s2, #2.00000000
	.loc	1 127 32                        ; src/main.c:127:32
	fdiv	s0, s0, s2
	.loc	1 127 23                        ; src/main.c:127:23
	fcvt	d0, s0
	.loc	1 127 44                        ; src/main.c:127:44
	ldur	s1, [x29, #-112]
	.loc	1 127 37                        ; src/main.c:127:37
	scvtf	s1, s1
	.loc	1 127 46                        ; src/main.c:127:46
	fdiv	s1, s1, s2
	.loc	1 127 37                        ; src/main.c:127:37
	fcvt	d1, s1
	.loc	1 127 18                        ; src/main.c:127:18
	fminnm	d0, d0, d1
	fcvt	s0, d0
	.loc	1 127 16                        ; src/main.c:127:16
	stur	s0, [x29, #-120]
	.loc	1 128 5 is_stmt 1               ; src/main.c:128:5
	b	LBB1_2
Ltmp17:
LBB1_2:
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 130 30                        ; src/main.c:130:30
	ldur	s0, [x29, #-128]
	fcvt	d1, s0
	adrp	x8, lCPI1_2@PAGE
	ldr	d0, [x8, lCPI1_2@PAGEOFF]
	.loc	1 130 28 is_stmt 0              ; src/main.c:130:28
	fdiv	d0, d0, d1
	.loc	1 130 16                        ; src/main.c:130:16
	fcvt	s0, d0
	.loc	1 130 11                        ; src/main.c:130:11
	stur	s0, [x29, #-144]
	.loc	1 131 15 is_stmt 1              ; src/main.c:131:15
	ldur	w8, [x29, #-108]
	.loc	1 131 19 is_stmt 0              ; src/main.c:131:19
	ldur	w9, [x29, #-112]
	.loc	1 131 17                        ; src/main.c:131:17
	mul	w8, w8, w9
	.loc	1 131 23                        ; src/main.c:131:23
	ldur	w9, [x29, #-116]
	.loc	1 131 21                        ; src/main.c:131:21
	mul	w8, w8, w9
	.loc	1 131 31                        ; src/main.c:131:31
	ldur	w9, [x29, #-116]
	.loc	1 131 29                        ; src/main.c:131:29
	mul	w9, w8, w9
	.loc	1 131 5                         ; src/main.c:131:5
	mov	x8, x9
	mov	x10, sp
	stur	x10, [x29, #-152]
	mov	x11, #15
	mov	w10, #3
	umaddl	x9, w9, w10, x11
	and	x9, x9, #0xfffffffffffffff0
	sub	x10, x29, #16
	stur	x9, [x10, #-256]                ; 8-byte Folded Spill
	adrp	x16, ___chkstk_darwin@GOTPAGE
	ldr	x16, [x16, ___chkstk_darwin@GOTPAGEOFF]
	blr	x16
	sub	x9, x29, #16
	ldur	x10, [x9, #-256]                ; 8-byte Folded Reload
	mov	x9, sp
	subs	x9, x9, x10
	mov	sp, x9
	sub	x10, x29, #8
	stur	x9, [x10, #-256]                ; 8-byte Folded Spill
Ltmp18:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	stur	x8, [x29, #-160]
Ltmp19:
	;DEBUG_VALUE: render_img_triangle:frame <- [$x9+0]
	.loc	1 134 14 is_stmt 1              ; src/main.c:134:14
	stur	wzr, [x29, #-168]
Ltmp20:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 134 10 is_stmt 0              ; src/main.c:134:10
	b	LBB1_3
Ltmp21:
LBB1_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_5 Depth 2
                                        ;       Child Loop BB1_7 Depth 3
                                        ;         Child Loop BB1_21 Depth 4
                                        ;           Child Loop BB1_23 Depth 5
                                        ;         Child Loop BB1_12 Depth 4
                                        ;           Child Loop BB1_14 Depth 5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 134 21                        ; src/main.c:134:21
	ldur	s0, [x29, #-168]
	scvtf	s0, s0
	.loc	1 134 25                        ; src/main.c:134:25
	ldur	s1, [x29, #-128]
	.loc	1 134 23                        ; src/main.c:134:23
	fcmp	s0, s1
	cset	w8, pl
Ltmp22:
	.loc	1 134 5                         ; src/main.c:134:5
	tbnz	w8, #0, LBB1_36
	b	LBB1_4
Ltmp23:
LBB1_4:                                 ;   in Loop: Header=BB1_3 Depth=1
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 136 25 is_stmt 1              ; src/main.c:136:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	movi	d1, #0000000000000000
	sub	x8, x29, #48
	stur	d1, [x8, #-256]                 ; 8-byte Folded Spill
	.loc	1 136 31 is_stmt 0              ; src/main.c:136:31
	fadd	d0, d0, d1
	.loc	1 136 25                        ; src/main.c:136:25
	fcvt	s0, d0
	.loc	1 136 20                        ; src/main.c:136:20
	bl	_cosf
	sub	x8, x29, #48
	ldur	d1, [x8, #-256]                 ; 8-byte Folded Reload
	.loc	1 136 53                        ; src/main.c:136:53
	ldur	s2, [x29, #-120]
	.loc	1 136 69                        ; src/main.c:136:69
	ldur	s3, [x29, #-108]
	.loc	1 136 62                        ; src/main.c:136:62
	scvtf	s3, s3
	fmov	s4, #2.00000000
	sub	x8, x29, #20
	stur	s4, [x8, #-256]                 ; 4-byte Folded Spill
	.loc	1 136 71                        ; src/main.c:136:71
	fdiv	s3, s3, s4
	.loc	1 136 60                        ; src/main.c:136:60
	fmadd	s0, s0, s2, s3
	.loc	1 136 15                        ; src/main.c:136:15
	stur	s0, [x29, #-172]
	.loc	1 137 25 is_stmt 1              ; src/main.c:137:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	.loc	1 137 31 is_stmt 0              ; src/main.c:137:31
	fadd	d0, d0, d1
	.loc	1 137 25                        ; src/main.c:137:25
	fcvt	s0, d0
	.loc	1 137 20                        ; src/main.c:137:20
	bl	_sinf
	sub	x8, x29, #20
	ldur	s3, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 137 53                        ; src/main.c:137:53
	ldur	s1, [x29, #-120]
	.loc	1 137 69                        ; src/main.c:137:69
	ldur	s2, [x29, #-112]
	.loc	1 137 62                        ; src/main.c:137:62
	scvtf	s2, s2
	.loc	1 137 71                        ; src/main.c:137:71
	fdiv	s2, s2, s3
	.loc	1 137 60                        ; src/main.c:137:60
	fmadd	s0, s0, s1, s2
	.loc	1 137 15                        ; src/main.c:137:15
	stur	s0, [x29, #-176]
	.loc	1 138 25 is_stmt 1              ; src/main.c:138:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	adrp	x8, lCPI1_1@PAGE
	ldr	d1, [x8, lCPI1_1@PAGEOFF]
	sub	x8, x29, #40
	stur	d1, [x8, #-256]                 ; 8-byte Folded Spill
	.loc	1 138 31 is_stmt 0              ; src/main.c:138:31
	fadd	d0, d0, d1
	.loc	1 138 25                        ; src/main.c:138:25
	fcvt	s0, d0
	.loc	1 138 20                        ; src/main.c:138:20
	bl	_cosf
	sub	x8, x29, #40
	ldur	d1, [x8, #-256]                 ; 8-byte Folded Reload
	sub	x8, x29, #20
	ldur	s4, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 138 53                        ; src/main.c:138:53
	ldur	s2, [x29, #-120]
	.loc	1 138 69                        ; src/main.c:138:69
	ldur	s3, [x29, #-108]
	.loc	1 138 62                        ; src/main.c:138:62
	scvtf	s3, s3
	.loc	1 138 71                        ; src/main.c:138:71
	fdiv	s3, s3, s4
	.loc	1 138 60                        ; src/main.c:138:60
	fmadd	s0, s0, s2, s3
	.loc	1 138 15                        ; src/main.c:138:15
	stur	s0, [x29, #-180]
	.loc	1 139 25 is_stmt 1              ; src/main.c:139:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	.loc	1 139 31 is_stmt 0              ; src/main.c:139:31
	fadd	d0, d0, d1
	.loc	1 139 25                        ; src/main.c:139:25
	fcvt	s0, d0
	.loc	1 139 20                        ; src/main.c:139:20
	bl	_sinf
	sub	x8, x29, #20
	ldur	s3, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 139 53                        ; src/main.c:139:53
	ldur	s1, [x29, #-120]
	.loc	1 139 69                        ; src/main.c:139:69
	ldur	s2, [x29, #-112]
	.loc	1 139 62                        ; src/main.c:139:62
	scvtf	s2, s2
	.loc	1 139 71                        ; src/main.c:139:71
	fdiv	s2, s2, s3
	.loc	1 139 60                        ; src/main.c:139:60
	fmadd	s0, s0, s1, s2
	.loc	1 139 15                        ; src/main.c:139:15
	stur	s0, [x29, #-184]
	.loc	1 140 25 is_stmt 1              ; src/main.c:140:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	adrp	x8, lCPI1_0@PAGE
	ldr	d1, [x8, lCPI1_0@PAGEOFF]
	sub	x8, x29, #32
	stur	d1, [x8, #-256]                 ; 8-byte Folded Spill
	.loc	1 140 31 is_stmt 0              ; src/main.c:140:31
	fadd	d0, d0, d1
	.loc	1 140 25                        ; src/main.c:140:25
	fcvt	s0, d0
	.loc	1 140 20                        ; src/main.c:140:20
	bl	_cosf
	sub	x8, x29, #32
	ldur	d1, [x8, #-256]                 ; 8-byte Folded Reload
	sub	x8, x29, #20
	ldur	s4, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 140 53                        ; src/main.c:140:53
	ldur	s2, [x29, #-120]
	.loc	1 140 69                        ; src/main.c:140:69
	ldur	s3, [x29, #-108]
	.loc	1 140 62                        ; src/main.c:140:62
	scvtf	s3, s3
	.loc	1 140 71                        ; src/main.c:140:71
	fdiv	s3, s3, s4
	.loc	1 140 60                        ; src/main.c:140:60
	fmadd	s0, s0, s2, s3
	.loc	1 140 15                        ; src/main.c:140:15
	stur	s0, [x29, #-188]
	.loc	1 141 25 is_stmt 1              ; src/main.c:141:25
	ldur	s0, [x29, #-124]
	fcvt	d0, s0
	.loc	1 141 31 is_stmt 0              ; src/main.c:141:31
	fadd	d0, d0, d1
	.loc	1 141 25                        ; src/main.c:141:25
	fcvt	s0, d0
	.loc	1 141 20                        ; src/main.c:141:20
	bl	_sinf
	sub	x8, x29, #20
	ldur	s3, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 141 53                        ; src/main.c:141:53
	ldur	s1, [x29, #-120]
	.loc	1 141 69                        ; src/main.c:141:69
	ldur	s2, [x29, #-112]
	.loc	1 141 62                        ; src/main.c:141:62
	scvtf	s2, s2
	.loc	1 141 71                        ; src/main.c:141:71
	fdiv	s2, s2, s3
	.loc	1 141 60                        ; src/main.c:141:60
	fmadd	s0, s0, s1, s2
	.loc	1 141 15                        ; src/main.c:141:15
	stur	s0, [x29, #-192]
	.loc	1 143 18 is_stmt 1              ; src/main.c:143:18
	ldur	s1, [x29, #-144]
	.loc	1 143 15 is_stmt 0              ; src/main.c:143:15
	ldur	s0, [x29, #-124]
	fadd	s0, s0, s1
	stur	s0, [x29, #-124]
	movi	d0, #0000000000000000
Ltmp24:
	.loc	1 146 20 is_stmt 1              ; src/main.c:146:20
	stur	s0, [x29, #-196]
	.loc	1 146 14 is_stmt 0              ; src/main.c:146:14
	b	LBB1_5
Ltmp25:
LBB1_5:                                 ;   Parent Loop BB1_3 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB1_7 Depth 3
                                        ;         Child Loop BB1_21 Depth 4
                                        ;           Child Loop BB1_23 Depth 5
                                        ;         Child Loop BB1_12 Depth 4
                                        ;           Child Loop BB1_14 Depth 5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 146 27                        ; src/main.c:146:27
	ldur	s0, [x29, #-196]
	.loc	1 146 31                        ; src/main.c:146:31
	ldur	s1, [x29, #-112]
	scvtf	s1, s1
	.loc	1 146 29                        ; src/main.c:146:29
	fcmp	s0, s1
	cset	w8, pl
Ltmp26:
	.loc	1 146 9                         ; src/main.c:146:9
	tbnz	w8, #0, LBB1_32
	b	LBB1_6
Ltmp27:
LBB1_6:                                 ;   in Loop: Header=BB1_5 Depth=2
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 9                           ; src/main.c:0:9
	movi	d0, #0000000000000000
Ltmp28:
	.loc	1 147 24 is_stmt 1              ; src/main.c:147:24
	stur	s0, [x29, #-200]
	.loc	1 147 18 is_stmt 0              ; src/main.c:147:18
	b	LBB1_7
Ltmp29:
LBB1_7:                                 ;   Parent Loop BB1_3 Depth=1
                                        ;     Parent Loop BB1_5 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB1_21 Depth 4
                                        ;           Child Loop BB1_23 Depth 5
                                        ;         Child Loop BB1_12 Depth 4
                                        ;           Child Loop BB1_14 Depth 5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 147 31                        ; src/main.c:147:31
	ldur	s0, [x29, #-200]
	.loc	1 147 35                        ; src/main.c:147:35
	ldur	s1, [x29, #-108]
	scvtf	s1, s1
	.loc	1 147 33                        ; src/main.c:147:33
	fcmp	s0, s1
	cset	w8, pl
Ltmp30:
	.loc	1 147 13                        ; src/main.c:147:13
	tbnz	w8, #0, LBB1_30
	b	LBB1_8
Ltmp31:
LBB1_8:                                 ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 148 31 is_stmt 1              ; src/main.c:148:31
	ldur	s0, [x29, #-172]
	.loc	1 148 36 is_stmt 0              ; src/main.c:148:36
	ldur	s1, [x29, #-188]
	.loc	1 148 34                        ; src/main.c:148:34
	fsub	s0, s0, s1
	.loc	1 148 43                        ; src/main.c:148:43
	ldur	s1, [x29, #-184]
	.loc	1 148 48                        ; src/main.c:148:48
	ldur	s2, [x29, #-192]
	.loc	1 148 46                        ; src/main.c:148:46
	fsub	s1, s1, s2
	.loc	1 148 55                        ; src/main.c:148:55
	ldur	s2, [x29, #-180]
	.loc	1 148 60                        ; src/main.c:148:60
	ldur	s3, [x29, #-188]
	.loc	1 148 58                        ; src/main.c:148:58
	fsub	s2, s2, s3
	.loc	1 148 67                        ; src/main.c:148:67
	ldur	s3, [x29, #-176]
	.loc	1 148 72                        ; src/main.c:148:72
	ldur	s4, [x29, #-192]
	.loc	1 148 70                        ; src/main.c:148:70
	fsub	s3, s3, s4
	.loc	1 148 64                        ; src/main.c:148:64
	fmul	s2, s2, s3
	.loc	1 148 52                        ; src/main.c:148:52
	fnmsub	s0, s0, s1, s2
	.loc	1 148 23                        ; src/main.c:148:23
	stur	s0, [x29, #-204]
	.loc	1 149 30 is_stmt 1              ; src/main.c:149:30
	ldur	s0, [x29, #-184]
	.loc	1 149 35 is_stmt 0              ; src/main.c:149:35
	ldur	s1, [x29, #-192]
	.loc	1 149 33                        ; src/main.c:149:33
	fsub	s0, s0, s1
	.loc	1 149 42                        ; src/main.c:149:42
	ldur	s1, [x29, #-200]
	.loc	1 149 46                        ; src/main.c:149:46
	ldur	s2, [x29, #-188]
	.loc	1 149 44                        ; src/main.c:149:44
	fsub	s1, s1, s2
	.loc	1 149 53                        ; src/main.c:149:53
	ldur	s2, [x29, #-180]
	.loc	1 149 58                        ; src/main.c:149:58
	ldur	s3, [x29, #-188]
	.loc	1 149 56                        ; src/main.c:149:56
	fsub	s2, s2, s3
	.loc	1 149 65                        ; src/main.c:149:65
	ldur	s3, [x29, #-196]
	.loc	1 149 69                        ; src/main.c:149:69
	ldur	s4, [x29, #-192]
	.loc	1 149 67                        ; src/main.c:149:67
	fsub	s3, s3, s4
	.loc	1 149 62                        ; src/main.c:149:62
	fmul	s2, s2, s3
	.loc	1 149 50                        ; src/main.c:149:50
	fnmsub	s0, s0, s1, s2
	.loc	1 149 76                        ; src/main.c:149:76
	ldur	s1, [x29, #-204]
	.loc	1 149 74                        ; src/main.c:149:74
	fdiv	s0, s0, s1
	.loc	1 149 23                        ; src/main.c:149:23
	stur	s0, [x29, #-208]
	.loc	1 150 30 is_stmt 1              ; src/main.c:150:30
	ldur	s0, [x29, #-172]
	.loc	1 150 35 is_stmt 0              ; src/main.c:150:35
	ldur	s1, [x29, #-188]
	.loc	1 150 33                        ; src/main.c:150:33
	fsub	s0, s0, s1
	.loc	1 150 42                        ; src/main.c:150:42
	ldur	s1, [x29, #-196]
	.loc	1 150 46                        ; src/main.c:150:46
	ldur	s2, [x29, #-192]
	.loc	1 150 44                        ; src/main.c:150:44
	fsub	s1, s1, s2
	.loc	1 150 53                        ; src/main.c:150:53
	ldur	s2, [x29, #-176]
	.loc	1 150 58                        ; src/main.c:150:58
	ldur	s3, [x29, #-192]
	.loc	1 150 56                        ; src/main.c:150:56
	fsub	s2, s2, s3
	.loc	1 150 65                        ; src/main.c:150:65
	ldur	s3, [x29, #-200]
	.loc	1 150 69                        ; src/main.c:150:69
	ldur	s4, [x29, #-188]
	.loc	1 150 67                        ; src/main.c:150:67
	fsub	s3, s3, s4
	.loc	1 150 62                        ; src/main.c:150:62
	fmul	s2, s2, s3
	.loc	1 150 50                        ; src/main.c:150:50
	fnmsub	s0, s0, s1, s2
	.loc	1 150 76                        ; src/main.c:150:76
	ldur	s1, [x29, #-204]
	.loc	1 150 74                        ; src/main.c:150:74
	fdiv	s0, s0, s1
	.loc	1 150 23                        ; src/main.c:150:23
	stur	s0, [x29, #-212]
	.loc	1 151 35 is_stmt 1              ; src/main.c:151:35
	ldur	s1, [x29, #-208]
	fmov	s0, #1.00000000
	.loc	1 151 33 is_stmt 0              ; src/main.c:151:33
	fsub	s0, s0, s1
	.loc	1 151 40                        ; src/main.c:151:40
	ldur	s1, [x29, #-212]
	.loc	1 151 38                        ; src/main.c:151:38
	fsub	s0, s0, s1
	.loc	1 151 23                        ; src/main.c:151:23
	stur	s0, [x29, #-216]
Ltmp32:
	.loc	1 152 21 is_stmt 1              ; src/main.c:152:21
	ldur	s0, [x29, #-208]
	.loc	1 152 24 is_stmt 0              ; src/main.c:152:24
	fcmp	s0, #0.0
	cset	w8, mi
	.loc	1 152 28                        ; src/main.c:152:28
	tbnz	w8, #0, LBB1_11
	b	LBB1_9
Ltmp33:
LBB1_9:                                 ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 152 31                        ; src/main.c:152:31
	ldur	s0, [x29, #-212]
	.loc	1 152 34                        ; src/main.c:152:34
	fcmp	s0, #0.0
	cset	w8, mi
	.loc	1 152 38                        ; src/main.c:152:38
	tbnz	w8, #0, LBB1_11
	b	LBB1_10
Ltmp34:
LBB1_10:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 152 41                        ; src/main.c:152:41
	ldur	s0, [x29, #-216]
	.loc	1 152 44                        ; src/main.c:152:44
	fcmp	s0, #0.0
	cset	w8, pl
Ltmp35:
	.loc	1 152 21                        ; src/main.c:152:21
	tbnz	w8, #0, LBB1_20
	b	LBB1_11
Ltmp36:
LBB1_11:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 153 30 is_stmt 1              ; src/main.c:153:30
	stur	wzr, [x29, #-220]
	.loc	1 153 26 is_stmt 0              ; src/main.c:153:26
	b	LBB1_12
Ltmp37:
LBB1_12:                                ;   Parent Loop BB1_3 Depth=1
                                        ;     Parent Loop BB1_5 Depth=2
                                        ;       Parent Loop BB1_7 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB1_14 Depth 5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 153 37                        ; src/main.c:153:37
	ldur	w8, [x29, #-220]
	.loc	1 153 41                        ; src/main.c:153:41
	ldur	w9, [x29, #-116]
	.loc	1 153 39                        ; src/main.c:153:39
	subs	w8, w8, w9
	cset	w8, ge
Ltmp38:
	.loc	1 153 21                        ; src/main.c:153:21
	tbnz	w8, #0, LBB1_19
	b	LBB1_13
Ltmp39:
LBB1_13:                                ;   in Loop: Header=BB1_12 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 154 34 is_stmt 1              ; src/main.c:154:34
	stur	wzr, [x29, #-224]
	.loc	1 154 30 is_stmt 0              ; src/main.c:154:30
	b	LBB1_14
Ltmp40:
LBB1_14:                                ;   Parent Loop BB1_3 Depth=1
                                        ;     Parent Loop BB1_5 Depth=2
                                        ;       Parent Loop BB1_7 Depth=3
                                        ;         Parent Loop BB1_12 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 154 41                        ; src/main.c:154:41
	ldur	w8, [x29, #-224]
	.loc	1 154 45                        ; src/main.c:154:45
	ldur	w9, [x29, #-116]
	.loc	1 154 43                        ; src/main.c:154:43
	subs	w8, w8, w9
	cset	w8, ge
Ltmp41:
	.loc	1 154 25                        ; src/main.c:154:25
	tbnz	w8, #0, LBB1_17
	b	LBB1_15
Ltmp42:
LBB1_15:                                ;   in Loop: Header=BB1_14 Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 25                          ; src/main.c:0:25
	sub	x8, x29, #8
	ldur	x10, [x8, #-256]                ; 8-byte Folded Reload
Ltmp43:
	.loc	1 155 41 is_stmt 1              ; src/main.c:155:41
	ldur	s0, [x29, #-196]
	.loc	1 155 43 is_stmt 0              ; src/main.c:155:43
	ldur	s1, [x29, #-116]
	scvtf	s1, s1
	.loc	1 155 51                        ; src/main.c:155:51
	ldur	s2, [x29, #-220]
	scvtf	s2, s2
	.loc	1 155 49                        ; src/main.c:155:49
	fmadd	s0, s0, s1, s2
	.loc	1 155 35                        ; src/main.c:155:35
	fcvtzs	w8, s0
	.loc	1 155 57                        ; src/main.c:155:57
	ldur	w9, [x29, #-108]
	.loc	1 155 59                        ; src/main.c:155:59
	ldur	w11, [x29, #-116]
	.loc	1 155 58                        ; src/main.c:155:58
	mul	w9, w9, w11
	.loc	1 155 54                        ; src/main.c:155:54
	mul	w8, w8, w9
	.loc	1 155 73                        ; src/main.c:155:73
	ldur	s0, [x29, #-200]
	.loc	1 155 68                        ; src/main.c:155:68
	fcvtzs	w9, s0
	.loc	1 155 75                        ; src/main.c:155:75
	ldur	w11, [x29, #-116]
	.loc	1 155 74                        ; src/main.c:155:74
	mul	w9, w9, w11
	.loc	1 155 66                        ; src/main.c:155:66
	add	w8, w8, w9
	.loc	1 155 83                        ; src/main.c:155:83
	ldur	w9, [x29, #-224]
	.loc	1 155 81                        ; src/main.c:155:81
	add	w8, w8, w9
	.loc	1 155 29                        ; src/main.c:155:29
	mov	w9, #3
	smaddl	x9, w8, w9, x10
	.loc	1 155 93                        ; src/main.c:155:93
	sturb	wzr, [x29, #-227]
	sturb	wzr, [x29, #-226]
	sturb	wzr, [x29, #-225]
	.loc	1 155 88                        ; src/main.c:155:88
	ldurh	w8, [x29, #-227]
	strh	w8, [x9]
	ldurb	w8, [x29, #-225]
	strb	w8, [x9, #2]
	.loc	1 156 25 is_stmt 1              ; src/main.c:156:25
	b	LBB1_16
Ltmp44:
LBB1_16:                                ;   in Loop: Header=BB1_14 Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 154 53                        ; src/main.c:154:53
	ldur	w8, [x29, #-224]
	add	w8, w8, #1
	stur	w8, [x29, #-224]
	.loc	1 154 25 is_stmt 0              ; src/main.c:154:25
	b	LBB1_14
Ltmp45:
LBB1_17:                                ;   in Loop: Header=BB1_12 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 157 21 is_stmt 1              ; src/main.c:157:21
	b	LBB1_18
Ltmp46:
LBB1_18:                                ;   in Loop: Header=BB1_12 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 153 49                        ; src/main.c:153:49
	ldur	w8, [x29, #-220]
	add	w8, w8, #1
	stur	w8, [x29, #-220]
	.loc	1 153 21 is_stmt 0              ; src/main.c:153:21
	b	LBB1_12
Ltmp47:
LBB1_19:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 158 21 is_stmt 1              ; src/main.c:158:21
	b	LBB1_29
Ltmp48:
LBB1_20:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 160 25                        ; src/main.c:160:25
	ldur	s0, [x29, #-208]
	ldurb	w8, [x29, #-132]
	scvtf	s1, w8
	ldur	s2, [x29, #-212]
	ldurb	w8, [x29, #-136]
	scvtf	s3, w8
	fmul	s2, s2, s3
	fmadd	s2, s0, s1, s2
	ldur	s0, [x29, #-216]
	ldurb	w8, [x29, #-140]
	scvtf	s1, w8
	fmadd	s0, s0, s1, s2
	fcvtzu	w8, s0
	sturb	w8, [x29, #-230]
	ldur	s0, [x29, #-208]
	ldurb	w8, [x29, #-131]
	scvtf	s1, w8
	ldur	s2, [x29, #-212]
	ldurb	w8, [x29, #-135]
	scvtf	s3, w8
	fmul	s2, s2, s3
	fmadd	s2, s0, s1, s2
	ldur	s0, [x29, #-216]
	ldurb	w8, [x29, #-139]
	scvtf	s1, w8
	fmadd	s0, s0, s1, s2
	fcvtzu	w8, s0
	sturb	w8, [x29, #-229]
	ldur	s0, [x29, #-208]
	ldurb	w8, [x29, #-130]
	scvtf	s1, w8
	ldur	s2, [x29, #-212]
	ldurb	w8, [x29, #-134]
	scvtf	s3, w8
	fmul	s2, s2, s3
	fmadd	s2, s0, s1, s2
	ldur	s0, [x29, #-216]
	ldurb	w8, [x29, #-138]
	scvtf	s1, w8
	fmadd	s0, s0, s1, s2
	fcvtzu	w8, s0
	sturb	w8, [x29, #-228]
	ldurh	w8, [x29, #-230]
	sturh	w8, [x29, #-164]
	ldurb	w8, [x29, #-228]
	sturb	w8, [x29, #-162]
Ltmp49:
	.loc	1 164 26                        ; src/main.c:164:26
	stur	wzr, [x29, #-236]
	.loc	1 164 22 is_stmt 0              ; src/main.c:164:22
	b	LBB1_21
Ltmp50:
LBB1_21:                                ;   Parent Loop BB1_3 Depth=1
                                        ;     Parent Loop BB1_5 Depth=2
                                        ;       Parent Loop BB1_7 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB1_23 Depth 5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 164 33                        ; src/main.c:164:33
	ldur	w8, [x29, #-236]
	.loc	1 164 37                        ; src/main.c:164:37
	ldur	w9, [x29, #-116]
	.loc	1 164 35                        ; src/main.c:164:35
	subs	w8, w8, w9
	cset	w8, ge
Ltmp51:
	.loc	1 164 17                        ; src/main.c:164:17
	tbnz	w8, #0, LBB1_28
	b	LBB1_22
Ltmp52:
LBB1_22:                                ;   in Loop: Header=BB1_21 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 165 30 is_stmt 1              ; src/main.c:165:30
	stur	wzr, [x29, #-240]
	.loc	1 165 26 is_stmt 0              ; src/main.c:165:26
	b	LBB1_23
Ltmp53:
LBB1_23:                                ;   Parent Loop BB1_3 Depth=1
                                        ;     Parent Loop BB1_5 Depth=2
                                        ;       Parent Loop BB1_7 Depth=3
                                        ;         Parent Loop BB1_21 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 165 37                        ; src/main.c:165:37
	ldur	w8, [x29, #-240]
	.loc	1 165 41                        ; src/main.c:165:41
	ldur	w9, [x29, #-116]
	.loc	1 165 39                        ; src/main.c:165:39
	subs	w8, w8, w9
	cset	w8, ge
Ltmp54:
	.loc	1 165 21                        ; src/main.c:165:21
	tbnz	w8, #0, LBB1_26
	b	LBB1_24
Ltmp55:
LBB1_24:                                ;   in Loop: Header=BB1_23 Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 21                          ; src/main.c:0:21
	sub	x8, x29, #8
	ldur	x10, [x8, #-256]                ; 8-byte Folded Reload
Ltmp56:
	.loc	1 166 37 is_stmt 1              ; src/main.c:166:37
	ldur	s0, [x29, #-196]
	.loc	1 166 39 is_stmt 0              ; src/main.c:166:39
	ldur	s1, [x29, #-116]
	scvtf	s1, s1
	.loc	1 166 47                        ; src/main.c:166:47
	ldur	s2, [x29, #-236]
	scvtf	s2, s2
	.loc	1 166 45                        ; src/main.c:166:45
	fmadd	s0, s0, s1, s2
	.loc	1 166 31                        ; src/main.c:166:31
	fcvtzs	w8, s0
	.loc	1 166 53                        ; src/main.c:166:53
	ldur	w9, [x29, #-108]
	.loc	1 166 55                        ; src/main.c:166:55
	ldur	w11, [x29, #-116]
	.loc	1 166 54                        ; src/main.c:166:54
	mul	w9, w9, w11
	.loc	1 166 50                        ; src/main.c:166:50
	mul	w8, w8, w9
	.loc	1 166 69                        ; src/main.c:166:69
	ldur	s0, [x29, #-200]
	.loc	1 166 64                        ; src/main.c:166:64
	fcvtzs	w9, s0
	.loc	1 166 71                        ; src/main.c:166:71
	ldur	w11, [x29, #-116]
	.loc	1 166 70                        ; src/main.c:166:70
	mul	w9, w9, w11
	.loc	1 166 62                        ; src/main.c:166:62
	add	w8, w8, w9
	.loc	1 166 79                        ; src/main.c:166:79
	ldur	w9, [x29, #-240]
	.loc	1 166 77                        ; src/main.c:166:77
	add	w8, w8, w9
	.loc	1 166 25                        ; src/main.c:166:25
	mov	w9, #3
	smaddl	x9, w8, w9, x10
	.loc	1 166 84                        ; src/main.c:166:84
	ldurh	w8, [x29, #-164]
	strh	w8, [x9]
	ldurb	w8, [x29, #-162]
	strb	w8, [x9, #2]
	.loc	1 167 21 is_stmt 1              ; src/main.c:167:21
	b	LBB1_25
Ltmp57:
LBB1_25:                                ;   in Loop: Header=BB1_23 Depth=5
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 165 49                        ; src/main.c:165:49
	ldur	w8, [x29, #-240]
	add	w8, w8, #1
	stur	w8, [x29, #-240]
	.loc	1 165 21 is_stmt 0              ; src/main.c:165:21
	b	LBB1_23
Ltmp58:
LBB1_26:                                ;   in Loop: Header=BB1_21 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 168 17 is_stmt 1              ; src/main.c:168:17
	b	LBB1_27
Ltmp59:
LBB1_27:                                ;   in Loop: Header=BB1_21 Depth=4
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 164 45                        ; src/main.c:164:45
	ldur	w8, [x29, #-236]
	add	w8, w8, #1
	stur	w8, [x29, #-236]
	.loc	1 164 17 is_stmt 0              ; src/main.c:164:17
	b	LBB1_21
Ltmp60:
LBB1_28:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 169 13 is_stmt 1              ; src/main.c:169:13
	b	LBB1_29
Ltmp61:
LBB1_29:                                ;   in Loop: Header=BB1_7 Depth=3
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 147 39                        ; src/main.c:147:39
	ldur	s0, [x29, #-200]
	fmov	s1, #1.00000000
	fadd	s0, s0, s1
	stur	s0, [x29, #-200]
	.loc	1 147 13 is_stmt 0              ; src/main.c:147:13
	b	LBB1_7
Ltmp62:
LBB1_30:                                ;   in Loop: Header=BB1_5 Depth=2
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 170 9 is_stmt 1               ; src/main.c:170:9
	b	LBB1_31
Ltmp63:
LBB1_31:                                ;   in Loop: Header=BB1_5 Depth=2
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 146 35                        ; src/main.c:146:35
	ldur	s0, [x29, #-196]
	fmov	s1, #1.00000000
	fadd	s0, s0, s1
	stur	s0, [x29, #-196]
	.loc	1 146 9 is_stmt 0               ; src/main.c:146:9
	b	LBB1_5
Ltmp64:
LBB1_32:                                ;   in Loop: Header=BB1_3 Depth=1
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 172 9 is_stmt 1               ; src/main.c:172:9
	ldur	x10, [x29, #-104]
	ldur	w9, [x29, #-168]
                                        ; implicit-def: $x8
	mov	x8, x9
	sub	sp, sp, #16
	mov	x9, sp
	str	x10, [x9]
	str	x8, [x9, #8]
	sub	x0, x29, #88
	sub	x8, x29, #56
	stur	x0, [x8, #-256]                 ; 8-byte Folded Spill
	mov	x3, #64
	mov	x1, x3
	mov	w2, #0
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x4, l_.str.4@PAGE
	add	x4, x4, l_.str.4@PAGEOFF
	.loc	1 172 9                         ; src/main.c:172:9
	bl	___snprintf_chk
	sub	x8, x29, #8
	ldur	x3, [x8, #-256]                 ; 8-byte Folded Reload
	sub	x8, x29, #56
	ldur	x0, [x8, #-256]                 ; 8-byte Folded Reload
	add	sp, sp, #16
	.loc	1 174 45 is_stmt 1              ; src/main.c:174:45
	ldur	w8, [x29, #-108]
	.loc	1 174 49 is_stmt 0              ; src/main.c:174:49
	ldur	w9, [x29, #-116]
	.loc	1 174 47                        ; src/main.c:174:47
	mul	w1, w8, w9
	.loc	1 174 56                        ; src/main.c:174:56
	ldur	w8, [x29, #-112]
	.loc	1 174 60                        ; src/main.c:174:60
	ldur	w9, [x29, #-116]
	.loc	1 174 58                        ; src/main.c:174:58
	mul	w2, w8, w9
	.loc	1 174 20                        ; src/main.c:174:20
	bl	_render
	mov	w8, #1
	.loc	1 174 14                        ; src/main.c:174:14
	and	w8, w0, w8
	sturb	w8, [x29, #-241]
Ltmp65:
	.loc	1 175 13 is_stmt 1              ; src/main.c:175:13
	ldurb	w8, [x29, #-241]
	.loc	1 175 17 is_stmt 0              ; src/main.c:175:17
	ands	w8, w8, #0x1
	cset	w8, ne
Ltmp66:
	.loc	1 175 13                        ; src/main.c:175:13
	tbnz	w8, #0, LBB1_34
	b	LBB1_33
Ltmp67:
LBB1_33:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 0                           ; src/main.c:0:0
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	.loc	1 176 13 is_stmt 1              ; src/main.c:176:13
	bl	_printf
	mov	w8, #0
	.loc	1 177 13                        ; src/main.c:177:13
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-89]
	mov	w8, #1
	stur	w8, [x29, #-248]
	b	LBB1_37
Ltmp68:
LBB1_34:                                ;   in Loop: Header=BB1_3 Depth=1
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 179 5                         ; src/main.c:179:5
	b	LBB1_35
Ltmp69:
LBB1_35:                                ;   in Loop: Header=BB1_3 Depth=1
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 134 35                        ; src/main.c:134:35
	ldur	w8, [x29, #-168]
	add	w8, w8, #1
	stur	w8, [x29, #-168]
	.loc	1 134 5 is_stmt 0               ; src/main.c:134:5
	b	LBB1_3
Ltmp70:
LBB1_36:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 5                           ; src/main.c:0:5
	mov	w8, #1
	.loc	1 180 5 is_stmt 1               ; src/main.c:180:5
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-89]
	mov	w8, #1
	stur	w8, [x29, #-248]
	b	LBB1_37
Ltmp71:
LBB1_37:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 181 1                         ; src/main.c:181:1
	ldur	x8, [x29, #-152]
	mov	sp, x8
	ldurb	w8, [x29, #-89]
	sub	x9, x29, #60
	stur	w8, [x9, #-256]                 ; 4-byte Folded Spill
	ldur	x9, [x29, #-24]
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	subs	x8, x8, x9
	cset	w8, eq
	tbnz	w8, #0, LBB1_39
	b	LBB1_38
Ltmp72:
LBB1_38:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	bl	___stack_chk_fail
Ltmp73:
LBB1_39:
	;DEBUG_VALUE: render_img_triangle:frame <- [DW_OP_constu 264, DW_OP_minus, DW_OP_deref] [$fp+0]
	;DEBUG_VALUE: render_img_triangle:info <- [DW_OP_constu 256, DW_OP_minus, DW_OP_deref] [$fp+0]
	.loc	1 0 1 is_stmt 0                 ; src/main.c:0:1
	sub	x8, x29, #60
	ldur	w8, [x8, #-256]                 ; 4-byte Folded Reload
	.loc	1 181 1                         ; src/main.c:181:1
	and	w0, w8, #0x1
	sub	sp, x29, #16
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	ret
Ltmp74:
Lfunc_end1:
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
Lfunc_begin2:
	.loc	1 183 0 is_stmt 1               ; src/main.c:183:0
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	mov	w8, #40
Ltmp75:
	.loc	1 185 15 prologue_end           ; src/main.c:185:15
	stur	w8, [x29, #-8]
	mov	w8, #20
	.loc	1 186 15                        ; src/main.c:186:15
	stur	w8, [x29, #-12]
	movi	d0, #0000000000000000
	.loc	1 187 11                        ; src/main.c:187:11
	stur	s0, [x29, #-16]
	fmov	s0, #12.00000000
	.loc	1 189 11                        ; src/main.c:189:11
	stur	s0, [x29, #-20]
Ltmp76:
	.loc	1 190 9                         ; src/main.c:190:9
	ldur	s0, [x29, #-20]
	fcvt	d0, s0
	fmov	d1, #10.00000000
	.loc	1 190 16 is_stmt 0              ; src/main.c:190:16
	fcmp	d0, d1
	cset	w8, le
Ltmp77:
	.loc	1 190 9                         ; src/main.c:190:9
	tbnz	w8, #0, LBB2_2
	b	LBB2_1
LBB2_1:
	.loc	1 0 9                           ; src/main.c:0:9
	fmov	d0, #10.00000000
Ltmp78:
	.loc	1 191 18 is_stmt 1              ; src/main.c:191:18
	fcvt	s0, d0
	.loc	1 191 16 is_stmt 0              ; src/main.c:191:16
	stur	s0, [x29, #-20]
	.loc	1 192 5 is_stmt 1               ; src/main.c:192:5
	b	LBB2_2
Ltmp79:
LBB2_2:
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x8, l___const.main.clr_1@PAGE
	add	x8, x8, l___const.main.clr_1@PAGEOFF
	.loc	1 194 9 is_stmt 1               ; src/main.c:194:9
	ldrh	w9, [x8]
	sturh	w9, [x29, #-24]
	ldrb	w8, [x8, #2]
	sturb	w8, [x29, #-22]
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x8, l___const.main.clr_2@PAGE
	add	x8, x8, l___const.main.clr_2@PAGEOFF
	.loc	1 195 9 is_stmt 1               ; src/main.c:195:9
	ldrh	w9, [x8]
	sturh	w9, [x29, #-28]
	ldrb	w8, [x8, #2]
	sturb	w8, [x29, #-26]
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x8, l___const.main.clr_3@PAGE
	add	x8, x8, l___const.main.clr_3@PAGEOFF
	.loc	1 196 9 is_stmt 1               ; src/main.c:196:9
	ldrh	w9, [x8]
	sturh	w9, [x29, #-32]
	ldrb	w8, [x8, #2]
	sturb	w8, [x29, #-30]
	add	x1, sp, #56
	.loc	1 0 0 is_stmt 0                 ; src/main.c:0:0
	adrp	x8, l_.str.6@PAGE
	add	x8, x8, l_.str.6@PAGEOFF
	.loc	1 200 31 is_stmt 1              ; src/main.c:200:31
	str	x8, [sp, #56]
	mov	w8, #20
	str	w8, [sp, #64]
	str	w8, [sp, #68]
	mov	w8, #12
	str	w8, [sp, #72]
	fmov	s0, #20.00000000
	str	s0, [sp, #76]
	mov	w8, #51450
	movk	w8, #16101, lsl #16
	fmov	s0, w8
	str	s0, [sp, #80]
	mov	w8, #1114636288
	fmov	s0, w8
	str	s0, [sp, #84]
	.loc	1 208 18                        ; src/main.c:208:18
	ldurh	w8, [x29, #-24]
	strh	w8, [sp, #88]
	ldurb	w8, [x29, #-22]
	strb	w8, [sp, #90]
	.loc	1 200 31                        ; src/main.c:200:31
	add	x9, x1, #35
	.loc	1 209 18                        ; src/main.c:209:18
	ldurh	w8, [x29, #-28]
	strh	w8, [x9]
	ldurb	w8, [x29, #-26]
	strb	w8, [sp, #93]
	.loc	1 210 18                        ; src/main.c:210:18
	ldurh	w8, [x29, #-32]
	strh	w8, [sp, #94]
	ldurb	w8, [x29, #-30]
	strb	w8, [sp, #96]
	add	x0, sp, #8
	str	x0, [sp]                        ; 8-byte Folded Spill
	mov	x2, #48
	.loc	1 212 5                         ; src/main.c:212:5
	bl	_memcpy
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_render_img_triangle
	mov	w0, #1
	.loc	1 213 5                         ; src/main.c:213:5
	bl	_exit
Ltmp80:
Lfunc_end2:
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"w"

l_.str.1:                               ; @.str.1
	.asciz	"incorrect file path not found\n"

l_.str.2:                               ; @.str.2
	.asciz	"P3 %d %d %d\n"

l_.str.3:                               ; @.str.3
	.asciz	"%u %u %u "

l_.str.4:                               ; @.str.4
	.asciz	"%s/animate_triangle%03d.ppm"

l_.str.5:                               ; @.str.5
	.asciz	"error during encoding porcess\n"

	.section	__TEXT,__const
l___const.main.clr_1:                   ; @__const.main.clr_1
	.byte	255                             ; 0xff
	.byte	0                               ; 0x0
	.byte	255                             ; 0xff

l___const.main.clr_2:                   ; @__const.main.clr_2
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	0                               ; 0x0

l___const.main.clr_3:                   ; @__const.main.clr_3
	.byte	0                               ; 0x0
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff

	.section	__TEXT,__cstring,cstring_literals
l_.str.6:                               ; @.str.6
	.asciz	"./gif"

	.file	2 "/Library/Developer/CommandLineTools/SDKs/MacOSX15.2.sdk/usr/include/_types" "_uint8_t.h"
	.file	3 "/Library/Developer/CommandLineTools/SDKs/MacOSX15.2.sdk/usr/include" "_stdio.h"
	.file	4 "/Library/Developer/CommandLineTools/SDKs/MacOSX15.2.sdk/usr/include/arm" "_types.h"
	.file	5 "/Library/Developer/CommandLineTools/SDKs/MacOSX15.2.sdk/usr/include/sys" "_types.h"
	.section	__DWARF,__debug_loc,regular,debug
Lsection_debug_loc:
Ldebug_loc0:
.set Lset0, Ltmp12-Lfunc_begin0
	.quad	Lset0
.set Lset1, Ltmp13-Lfunc_begin0
	.quad	Lset1
	.short	4                               ; Loc expr size
	.byte	141                             ; DW_OP_breg29
	.byte	128                             ; -256
	.byte	126                             ; 
	.byte	6                               ; DW_OP_deref
.set Lset2, Ltmp13-Lfunc_begin0
	.quad	Lset2
.set Lset3, Ltmp15-Lfunc_begin0
	.quad	Lset3
	.short	2                               ; Loc expr size
	.byte	112                             ; DW_OP_breg0
	.byte	0                               ; 0
.set Lset4, Ltmp15-Lfunc_begin0
	.quad	Lset4
.set Lset5, Lfunc_end1-Lfunc_begin0
	.quad	Lset5
	.short	4                               ; Loc expr size
	.byte	141                             ; DW_OP_breg29
	.byte	128                             ; -256
	.byte	126                             ; 
	.byte	6                               ; DW_OP_deref
	.quad	0
	.quad	0
Ldebug_loc1:
.set Lset6, Ltmp18-Lfunc_begin0
	.quad	Lset6
.set Lset7, Ltmp19-Lfunc_begin0
	.quad	Lset7
	.short	4                               ; Loc expr size
	.byte	141                             ; DW_OP_breg29
	.byte	248                             ; -264
	.byte	125                             ; 
	.byte	6                               ; DW_OP_deref
.set Lset8, Ltmp19-Lfunc_begin0
	.quad	Lset8
.set Lset9, Ltmp20-Lfunc_begin0
	.quad	Lset9
	.short	2                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
.set Lset10, Ltmp20-Lfunc_begin0
	.quad	Lset10
.set Lset11, Lfunc_end1-Lfunc_begin0
	.quad	Lset11
	.short	4                               ; Loc expr size
	.byte	141                             ; DW_OP_breg29
	.byte	248                             ; -264
	.byte	125                             ; 
	.byte	6                               ; DW_OP_deref
	.quad	0
	.quad	0
	.section	__DWARF,__debug_abbrev,regular,debug
Lsection_abbrev:
	.byte	1                               ; Abbreviation Code
	.byte	17                              ; DW_TAG_compile_unit
	.byte	1                               ; DW_CHILDREN_yes
	.byte	37                              ; DW_AT_producer
	.byte	14                              ; DW_FORM_strp
	.byte	19                              ; DW_AT_language
	.byte	5                               ; DW_FORM_data2
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.ascii	"\202|"                         ; DW_AT_LLVM_sysroot
	.byte	14                              ; DW_FORM_strp
	.ascii	"\357\177"                      ; DW_AT_APPLE_sdk
	.byte	14                              ; DW_FORM_strp
	.byte	16                              ; DW_AT_stmt_list
	.byte	23                              ; DW_FORM_sec_offset
	.byte	27                              ; DW_AT_comp_dir
	.byte	14                              ; DW_FORM_strp
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	4                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	5                               ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	7                               ; Abbreviation Code
	.byte	11                              ; DW_TAG_lexical_block
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	8                               ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	23                              ; DW_FORM_sec_offset
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	9                               ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	52                              ; DW_AT_artificial
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	10                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	23                              ; DW_FORM_sec_offset
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	11                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	12                              ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	13                              ; Abbreviation Code
	.byte	22                              ; DW_TAG_typedef
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	14                              ; Abbreviation Code
	.byte	19                              ; DW_TAG_structure_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	15                              ; Abbreviation Code
	.byte	13                              ; DW_TAG_member
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	56                              ; DW_AT_data_member_location
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	16                              ; Abbreviation Code
	.byte	21                              ; DW_TAG_subroutine_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	17                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	18                              ; Abbreviation Code
	.byte	38                              ; DW_TAG_const_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	19                              ; Abbreviation Code
	.byte	19                              ; DW_TAG_structure_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	20                              ; Abbreviation Code
	.byte	1                               ; DW_TAG_array_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	21                              ; Abbreviation Code
	.byte	33                              ; DW_TAG_subrange_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	55                              ; DW_AT_count
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	22                              ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	23                              ; Abbreviation Code
	.byte	19                              ; DW_TAG_structure_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	24                              ; Abbreviation Code
	.byte	33                              ; DW_TAG_subrange_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	55                              ; DW_AT_count
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset12, Ldebug_info_end0-Ldebug_info_start0 ; Length of Unit
	.long	Lset12
Ldebug_info_start0:
	.short	4                               ; DWARF version number
.set Lset13, Lsection_abbrev-Lsection_abbrev ; Offset Into Abbrev. Section
	.long	Lset13
	.byte	8                               ; Address Size (in bytes)
	.byte	1                               ; Abbrev [1] 0xb:0x6df DW_TAG_compile_unit
	.long	0                               ; DW_AT_producer
	.short	12                              ; DW_AT_language
	.long	50                              ; DW_AT_name
	.long	61                              ; DW_AT_LLVM_sysroot
	.long	117                             ; DW_AT_APPLE_sdk
.set Lset14, Lline_table_start0-Lsection_line ; DW_AT_stmt_list
	.long	Lset14
	.long	132                             ; DW_AT_comp_dir
	.quad	Lfunc_begin0                    ; DW_AT_low_pc
.set Lset15, Lfunc_end2-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset15
	.byte	2                               ; Abbrev [2] 0x32:0x1 DW_TAG_pointer_type
	.byte	3                               ; Abbrev [3] 0x33:0x7 DW_TAG_base_type
	.long	181                             ; DW_AT_name
	.byte	4                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	3                               ; Abbrev [3] 0x3a:0x7 DW_TAG_base_type
	.long	187                             ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	4                               ; Abbrev [4] 0x41:0x7c DW_TAG_subprogram
	.quad	Lfunc_begin0                    ; DW_AT_low_pc
.set Lset16, Lfunc_end0-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset16
	.byte	1                               ; DW_AT_frame_base
	.byte	109
	.long	191                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	1001                            ; DW_AT_type
                                        ; DW_AT_external
	.byte	5                               ; Abbrev [5] 0x5a:0xe DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	112
	.long	229                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
	.long	1008                            ; DW_AT_type
	.byte	5                               ; Abbrev [5] 0x68:0xe DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	108
	.long	244                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	5                               ; Abbrev [5] 0x76:0xe DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	104
	.long	246                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	5                               ; Abbrev [5] 0x84:0xe DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	96
	.long	248                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
	.long	1020                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x92:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	40
	.long	286                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	87                              ; DW_AT_decl_line
	.long	1099                            ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0xa0:0x1c DW_TAG_lexical_block
	.quad	Ltmp5                           ; DW_AT_low_pc
.set Lset17, Ltmp10-Ltmp5               ; DW_AT_high_pc
	.long	Lset17
	.byte	6                               ; Abbrev [6] 0xad:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	36
	.long	517                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	93                              ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0xbd:0x294 DW_TAG_subprogram
	.quad	Lfunc_begin1                    ; DW_AT_low_pc
.set Lset18, Lfunc_end1-Lfunc_begin1    ; DW_AT_high_pc
	.long	Lset18
	.byte	1                               ; DW_AT_frame_base
	.byte	109
	.long	198                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	113                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	1001                            ; DW_AT_type
                                        ; DW_AT_external
	.byte	8                               ; Abbrev [8] 0xd6:0xf DW_TAG_formal_parameter
.set Lset19, Ldebug_loc0-Lsection_debug_loc ; DW_AT_location
	.long	Lset19
	.long	668                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	113                             ; DW_AT_decl_line
	.long	1618                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0xe5:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\230\177"
	.long	519                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	115                             ; DW_AT_decl_line
	.long	1543                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0xf4:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\224\177"
	.long	524                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	116                             ; DW_AT_decl_line
	.long	1594                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x103:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\220\177"
	.long	526                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	117                             ; DW_AT_decl_line
	.long	1594                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x112:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\214\177"
	.long	528                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	118                             ; DW_AT_decl_line
	.long	1594                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x121:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\210\177"
	.long	534                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	119                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x130:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\204\177"
	.long	541                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	120                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x13f:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\200\177"
	.long	547                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	121                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x14e:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\374~"
	.long	555                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	122                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x15d:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\370~"
	.long	561                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	123                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x16c:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\364~"
	.long	567                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	124                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x17b:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\250\177"
	.long	573                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	129                             ; DW_AT_decl_line
	.long	1599                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x18a:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\360~"
	.long	590                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	130                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	9                               ; Abbrev [9] 0x199:0xd DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\340~"
	.long	593                             ; DW_AT_name
	.long	1611                            ; DW_AT_type
                                        ; DW_AT_artificial
	.byte	6                               ; Abbrev [6] 0x1a6:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\334~"
	.long	619                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	132                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	10                              ; Abbrev [10] 0x1b5:0xf DW_TAG_variable
.set Lset20, Ldebug_loc1-Lsection_debug_loc ; DW_AT_location
	.long	Lset20
	.long	694                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	131                             ; DW_AT_decl_line
	.long	1754                            ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x1c4:0x18c DW_TAG_lexical_block
	.quad	Ltmp19                          ; DW_AT_low_pc
.set Lset21, Ltmp70-Ltmp19              ; DW_AT_high_pc
	.long	Lset21
	.byte	6                               ; Abbrev [6] 0x1d1:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\330~"
	.long	517                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	134                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x1e0:0x16f DW_TAG_lexical_block
	.quad	Ltmp23                          ; DW_AT_low_pc
.set Lset22, Ltmp69-Ltmp23              ; DW_AT_high_pc
	.long	Lset22
	.byte	6                               ; Abbrev [6] 0x1ed:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\324~"
	.long	625                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	136                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x1fc:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\320~"
	.long	628                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	137                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x20b:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\314~"
	.long	631                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	138                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x21a:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\310~"
	.long	634                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	139                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x229:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\304~"
	.long	637                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	140                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x238:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\300~"
	.long	640                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	141                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x247:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\217~"
	.long	645                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	174                             ; DW_AT_decl_line
	.long	1001                            ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x256:0xf8 DW_TAG_lexical_block
	.quad	Ltmp24                          ; DW_AT_low_pc
.set Lset23, Ltmp64-Ltmp24              ; DW_AT_high_pc
	.long	Lset23
	.byte	6                               ; Abbrev [6] 0x263:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\274~"
	.long	643                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	146                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x272:0xdb DW_TAG_lexical_block
	.quad	Ltmp28                          ; DW_AT_low_pc
.set Lset24, Ltmp62-Ltmp28              ; DW_AT_high_pc
	.long	Lset24
	.byte	6                               ; Abbrev [6] 0x27f:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\270~"
	.long	649                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	147                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x28e:0xbe DW_TAG_lexical_block
	.quad	Ltmp31                          ; DW_AT_low_pc
.set Lset25, Ltmp61-Ltmp31              ; DW_AT_high_pc
	.long	Lset25
	.byte	6                               ; Abbrev [6] 0x29b:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\264~"
	.long	651                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	148                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x2aa:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\260~"
	.long	655                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	149                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x2b9:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\254~"
	.long	658                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	150                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x2c8:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\250~"
	.long	661                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	151                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x2d7:0x3a DW_TAG_lexical_block
	.quad	Ltmp36                          ; DW_AT_low_pc
.set Lset26, Ltmp47-Ltmp36              ; DW_AT_high_pc
	.long	Lset26
	.byte	6                               ; Abbrev [6] 0x2e4:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\244~"
	.long	664                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	153                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x2f3:0x1d DW_TAG_lexical_block
	.quad	Ltmp39                          ; DW_AT_low_pc
.set Lset27, Ltmp45-Ltmp39              ; DW_AT_high_pc
	.long	Lset27
	.byte	6                               ; Abbrev [6] 0x300:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\240~"
	.long	666                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	154                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x311:0x3a DW_TAG_lexical_block
	.quad	Ltmp49                          ; DW_AT_low_pc
.set Lset28, Ltmp60-Ltmp49              ; DW_AT_high_pc
	.long	Lset28
	.byte	6                               ; Abbrev [6] 0x31e:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\224~"
	.long	664                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	164                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x32d:0x1d DW_TAG_lexical_block
	.quad	Ltmp52                          ; DW_AT_low_pc
.set Lset29, Ltmp58-Ltmp52              ; DW_AT_high_pc
	.long	Lset29
	.byte	6                               ; Abbrev [6] 0x33a:0xf DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	145
	.ascii	"\220~"
	.long	666                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	165                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	11                              ; Abbrev [11] 0x351:0x98 DW_TAG_subprogram
	.quad	Lfunc_begin2                    ; DW_AT_low_pc
.set Lset30, Lfunc_end2-Lfunc_begin2    ; DW_AT_high_pc
	.long	Lset30
	.byte	1                               ; DW_AT_frame_base
	.byte	109
	.long	218                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	183                             ; DW_AT_decl_line
	.long	58                              ; DW_AT_type
                                        ; DW_AT_external
	.byte	6                               ; Abbrev [6] 0x36a:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	120
	.long	524                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	185                             ; DW_AT_decl_line
	.long	1594                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x378:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	116
	.long	526                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	186                             ; DW_AT_decl_line
	.long	1594                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x386:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	112
	.long	541                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	187                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x394:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	108
	.long	534                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	189                             ; DW_AT_decl_line
	.long	51                              ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x3a2:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	104
	.long	555                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	194                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x3b0:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	100
	.long	561                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	195                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x3be:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	96
	.long	567                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	196                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x3cc:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	145
	.byte	93
	.long	700                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	197                             ; DW_AT_decl_line
	.long	1025                            ; DW_AT_type
	.byte	6                               ; Abbrev [6] 0x3da:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	56
	.long	668                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	200                             ; DW_AT_decl_line
	.long	1618                            ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x3e9:0x7 DW_TAG_base_type
	.long	223                             ; DW_AT_name
	.byte	2                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0x3f0:0x5 DW_TAG_pointer_type
	.long	1013                            ; DW_AT_type
	.byte	3                               ; Abbrev [3] 0x3f5:0x7 DW_TAG_base_type
	.long	239                             ; DW_AT_name
	.byte	6                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0x3fc:0x5 DW_TAG_pointer_type
	.long	1025                            ; DW_AT_type
	.byte	13                              ; Abbrev [13] 0x401:0xb DW_TAG_typedef
	.long	1036                            ; DW_AT_type
	.long	254                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
	.byte	14                              ; Abbrev [14] 0x40c:0x2d DW_TAG_structure_type
	.long	254                             ; DW_AT_name
	.byte	3                               ; DW_AT_byte_size
	.byte	1                               ; DW_AT_decl_file
	.byte	11                              ; DW_AT_decl_line
	.byte	15                              ; Abbrev [15] 0x414:0xc DW_TAG_member
	.long	258                             ; DW_AT_name
	.long	1081                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	12                              ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x420:0xc DW_TAG_member
	.long	282                             ; DW_AT_name
	.long	1081                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	13                              ; DW_AT_decl_line
	.byte	1                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x42c:0xc DW_TAG_member
	.long	284                             ; DW_AT_name
	.long	1081                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	14                              ; DW_AT_decl_line
	.byte	2                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	13                              ; Abbrev [13] 0x439:0xb DW_TAG_typedef
	.long	1092                            ; DW_AT_type
	.long	260                             ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	31                              ; DW_AT_decl_line
	.byte	3                               ; Abbrev [3] 0x444:0x7 DW_TAG_base_type
	.long	268                             ; DW_AT_name
	.byte	8                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0x44b:0x5 DW_TAG_pointer_type
	.long	1104                            ; DW_AT_type
	.byte	13                              ; Abbrev [13] 0x450:0xb DW_TAG_typedef
	.long	1115                            ; DW_AT_type
	.long	291                             ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	159                             ; DW_AT_decl_line
	.byte	14                              ; Abbrev [14] 0x45b:0xf9 DW_TAG_structure_type
	.long	296                             ; DW_AT_name
	.byte	152                             ; DW_AT_byte_size
	.byte	3                               ; DW_AT_decl_file
	.byte	128                             ; DW_AT_decl_line
	.byte	15                              ; Abbrev [15] 0x463:0xc DW_TAG_member
	.long	304                             ; DW_AT_name
	.long	1364                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	129                             ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x46f:0xc DW_TAG_member
	.long	307                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	130                             ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x47b:0xc DW_TAG_member
	.long	310                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	131                             ; DW_AT_decl_line
	.byte	12                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x487:0xc DW_TAG_member
	.long	313                             ; DW_AT_name
	.long	1369                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	132                             ; DW_AT_decl_line
	.byte	16                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x493:0xc DW_TAG_member
	.long	326                             ; DW_AT_name
	.long	1369                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	133                             ; DW_AT_decl_line
	.byte	18                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x49f:0xc DW_TAG_member
	.long	332                             ; DW_AT_name
	.long	1376                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	134                             ; DW_AT_decl_line
	.byte	24                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4ab:0xc DW_TAG_member
	.long	355                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	135                             ; DW_AT_decl_line
	.byte	40                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4b7:0xc DW_TAG_member
	.long	364                             ; DW_AT_name
	.long	50                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	138                             ; DW_AT_decl_line
	.byte	48                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4c3:0xc DW_TAG_member
	.long	372                             ; DW_AT_name
	.long	1409                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	139                             ; DW_AT_decl_line
	.byte	56                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4cf:0xc DW_TAG_member
	.long	379                             ; DW_AT_name
	.long	1425                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	140                             ; DW_AT_decl_line
	.byte	64                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4db:0xc DW_TAG_member
	.long	385                             ; DW_AT_name
	.long	1451                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	141                             ; DW_AT_decl_line
	.byte	72                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4e7:0xc DW_TAG_member
	.long	433                             ; DW_AT_name
	.long	1517                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	142                             ; DW_AT_decl_line
	.byte	80                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4f3:0xc DW_TAG_member
	.long	440                             ; DW_AT_name
	.long	1376                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	145                             ; DW_AT_decl_line
	.byte	88                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x4ff:0xc DW_TAG_member
	.long	444                             ; DW_AT_name
	.long	1553                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	146                             ; DW_AT_decl_line
	.byte	104                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x50b:0xc DW_TAG_member
	.long	460                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	147                             ; DW_AT_decl_line
	.byte	112                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x517:0xc DW_TAG_member
	.long	464                             ; DW_AT_name
	.long	1563                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	150                             ; DW_AT_decl_line
	.byte	116                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x523:0xc DW_TAG_member
	.long	490                             ; DW_AT_name
	.long	1582                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	151                             ; DW_AT_decl_line
	.byte	119                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x52f:0xc DW_TAG_member
	.long	496                             ; DW_AT_name
	.long	1376                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	154                             ; DW_AT_decl_line
	.byte	120                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x53b:0xc DW_TAG_member
	.long	500                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	157                             ; DW_AT_decl_line
	.byte	136                             ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x547:0xc DW_TAG_member
	.long	509                             ; DW_AT_name
	.long	1477                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	158                             ; DW_AT_decl_line
	.byte	144                             ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	12                              ; Abbrev [12] 0x554:0x5 DW_TAG_pointer_type
	.long	1092                            ; DW_AT_type
	.byte	3                               ; Abbrev [3] 0x559:0x7 DW_TAG_base_type
	.long	320                             ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	2                               ; DW_AT_byte_size
	.byte	14                              ; Abbrev [14] 0x560:0x21 DW_TAG_structure_type
	.long	336                             ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	3                               ; DW_AT_decl_file
	.byte	94                              ; DW_AT_decl_line
	.byte	15                              ; Abbrev [15] 0x568:0xc DW_TAG_member
	.long	343                             ; DW_AT_name
	.long	1364                            ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	95                              ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x574:0xc DW_TAG_member
	.long	349                             ; DW_AT_name
	.long	58                              ; DW_AT_type
	.byte	3                               ; DW_AT_decl_file
	.byte	96                              ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	12                              ; Abbrev [12] 0x581:0x5 DW_TAG_pointer_type
	.long	1414                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x586:0xb DW_TAG_subroutine_type
	.long	58                              ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	17                              ; Abbrev [17] 0x58b:0x5 DW_TAG_formal_parameter
	.long	50                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	12                              ; Abbrev [12] 0x591:0x5 DW_TAG_pointer_type
	.long	1430                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x596:0x15 DW_TAG_subroutine_type
	.long	58                              ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	17                              ; Abbrev [17] 0x59b:0x5 DW_TAG_formal_parameter
	.long	50                              ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x5a0:0x5 DW_TAG_formal_parameter
	.long	1008                            ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x5a5:0x5 DW_TAG_formal_parameter
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	12                              ; Abbrev [12] 0x5ab:0x5 DW_TAG_pointer_type
	.long	1456                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x5b0:0x15 DW_TAG_subroutine_type
	.long	1477                            ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	17                              ; Abbrev [17] 0x5b5:0x5 DW_TAG_formal_parameter
	.long	50                              ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x5ba:0x5 DW_TAG_formal_parameter
	.long	1477                            ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x5bf:0x5 DW_TAG_formal_parameter
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	13                              ; Abbrev [13] 0x5c5:0xb DW_TAG_typedef
	.long	1488                            ; DW_AT_type
	.long	391                             ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	83                              ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x5d0:0xb DW_TAG_typedef
	.long	1499                            ; DW_AT_type
	.long	398                             ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.byte	83                              ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x5db:0xb DW_TAG_typedef
	.long	1510                            ; DW_AT_type
	.long	413                             ; DW_AT_name
	.byte	4                               ; DW_AT_decl_file
	.byte	37                              ; DW_AT_decl_line
	.byte	3                               ; Abbrev [3] 0x5e6:0x7 DW_TAG_base_type
	.long	423                             ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0x5ed:0x5 DW_TAG_pointer_type
	.long	1522                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x5f2:0x15 DW_TAG_subroutine_type
	.long	58                              ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	17                              ; Abbrev [17] 0x5f7:0x5 DW_TAG_formal_parameter
	.long	50                              ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x5fc:0x5 DW_TAG_formal_parameter
	.long	1543                            ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x601:0x5 DW_TAG_formal_parameter
	.long	58                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	12                              ; Abbrev [12] 0x607:0x5 DW_TAG_pointer_type
	.long	1548                            ; DW_AT_type
	.byte	18                              ; Abbrev [18] 0x60c:0x5 DW_TAG_const_type
	.long	1013                            ; DW_AT_type
	.byte	12                              ; Abbrev [12] 0x611:0x5 DW_TAG_pointer_type
	.long	1558                            ; DW_AT_type
	.byte	19                              ; Abbrev [19] 0x616:0x5 DW_TAG_structure_type
	.long	451                             ; DW_AT_name
                                        ; DW_AT_declaration
	.byte	20                              ; Abbrev [20] 0x61b:0xc DW_TAG_array_type
	.long	1092                            ; DW_AT_type
	.byte	21                              ; Abbrev [21] 0x620:0x6 DW_TAG_subrange_type
	.long	1575                            ; DW_AT_type
	.byte	3                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x627:0x7 DW_TAG_base_type
	.long	470                             ; DW_AT_name
	.byte	8                               ; DW_AT_byte_size
	.byte	7                               ; DW_AT_encoding
	.byte	20                              ; Abbrev [20] 0x62e:0xc DW_TAG_array_type
	.long	1092                            ; DW_AT_type
	.byte	21                              ; Abbrev [21] 0x633:0x6 DW_TAG_subrange_type
	.long	1575                            ; DW_AT_type
	.byte	1                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	18                              ; Abbrev [18] 0x63a:0x5 DW_TAG_const_type
	.long	58                              ; DW_AT_type
	.byte	20                              ; Abbrev [20] 0x63f:0xc DW_TAG_array_type
	.long	1013                            ; DW_AT_type
	.byte	21                              ; Abbrev [21] 0x644:0x6 DW_TAG_subrange_type
	.long	1575                            ; DW_AT_type
	.byte	64                              ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x64b:0x7 DW_TAG_base_type
	.long	605                             ; DW_AT_name
	.byte	7                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	13                              ; Abbrev [13] 0x652:0xb DW_TAG_typedef
	.long	1629                            ; DW_AT_type
	.long	673                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	111                             ; DW_AT_decl_line
	.byte	23                              ; Abbrev [23] 0x65d:0x7d DW_TAG_structure_type
	.byte	48                              ; DW_AT_byte_size
	.byte	1                               ; DW_AT_decl_file
	.byte	100                             ; DW_AT_decl_line
	.byte	15                              ; Abbrev [15] 0x661:0xc DW_TAG_member
	.long	519                             ; DW_AT_name
	.long	1543                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	101                             ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x66d:0xc DW_TAG_member
	.long	524                             ; DW_AT_name
	.long	1594                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	102                             ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x679:0xc DW_TAG_member
	.long	526                             ; DW_AT_name
	.long	1594                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	103                             ; DW_AT_decl_line
	.byte	12                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x685:0xc DW_TAG_member
	.long	528                             ; DW_AT_name
	.long	1594                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	104                             ; DW_AT_decl_line
	.byte	16                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x691:0xc DW_TAG_member
	.long	534                             ; DW_AT_name
	.long	51                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	105                             ; DW_AT_decl_line
	.byte	20                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x69d:0xc DW_TAG_member
	.long	682                             ; DW_AT_name
	.long	51                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	106                             ; DW_AT_decl_line
	.byte	24                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x6a9:0xc DW_TAG_member
	.long	547                             ; DW_AT_name
	.long	51                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	107                             ; DW_AT_decl_line
	.byte	28                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x6b5:0xc DW_TAG_member
	.long	555                             ; DW_AT_name
	.long	1025                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	108                             ; DW_AT_decl_line
	.byte	32                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x6c1:0xc DW_TAG_member
	.long	561                             ; DW_AT_name
	.long	1025                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	109                             ; DW_AT_decl_line
	.byte	35                              ; DW_AT_data_member_location
	.byte	15                              ; Abbrev [15] 0x6cd:0xc DW_TAG_member
	.long	567                             ; DW_AT_name
	.long	1025                            ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	110                             ; DW_AT_decl_line
	.byte	38                              ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	20                              ; Abbrev [20] 0x6da:0xf DW_TAG_array_type
	.long	1025                            ; DW_AT_type
	.byte	24                              ; Abbrev [24] 0x6df:0x9 DW_TAG_subrange_type
	.long	1575                            ; DW_AT_type
	.long	409                             ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 14.0.3 (clang-1403.0.22.14.1)" ; string offset=0
	.asciz	"src/main.c"                    ; string offset=50
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX15.2.sdk" ; string offset=61
	.asciz	"MacOSX15.2.sdk"                ; string offset=117
	.asciz	"/Users/baptisteplapied/PrPj/PjCTe/LilPjC/\342\210\206_RGB" ; string offset=132
	.asciz	"float"                         ; string offset=181
	.asciz	"int"                           ; string offset=187
	.asciz	"render"                        ; string offset=191
	.asciz	"render_img_triangle"           ; string offset=198
	.asciz	"main"                          ; string offset=218
	.asciz	"_Bool"                         ; string offset=223
	.asciz	"file_path"                     ; string offset=229
	.asciz	"char"                          ; string offset=239
	.asciz	"w"                             ; string offset=244
	.asciz	"h"                             ; string offset=246
	.asciz	"pixel"                         ; string offset=248
	.asciz	"rgb"                           ; string offset=254
	.asciz	"r"                             ; string offset=258
	.asciz	"uint8_t"                       ; string offset=260
	.asciz	"unsigned char"                 ; string offset=268
	.asciz	"g"                             ; string offset=282
	.asciz	"b"                             ; string offset=284
	.asciz	"file"                          ; string offset=286
	.asciz	"FILE"                          ; string offset=291
	.asciz	"__sFILE"                       ; string offset=296
	.asciz	"_p"                            ; string offset=304
	.asciz	"_r"                            ; string offset=307
	.asciz	"_w"                            ; string offset=310
	.asciz	"_flags"                        ; string offset=313
	.asciz	"short"                         ; string offset=320
	.asciz	"_file"                         ; string offset=326
	.asciz	"_bf"                           ; string offset=332
	.asciz	"__sbuf"                        ; string offset=336
	.asciz	"_base"                         ; string offset=343
	.asciz	"_size"                         ; string offset=349
	.asciz	"_lbfsize"                      ; string offset=355
	.asciz	"_cookie"                       ; string offset=364
	.asciz	"_close"                        ; string offset=372
	.asciz	"_read"                         ; string offset=379
	.asciz	"_seek"                         ; string offset=385
	.asciz	"fpos_t"                        ; string offset=391
	.asciz	"__darwin_off_t"                ; string offset=398
	.asciz	"__int64_t"                     ; string offset=413
	.asciz	"long long"                     ; string offset=423
	.asciz	"_write"                        ; string offset=433
	.asciz	"_ub"                           ; string offset=440
	.asciz	"_extra"                        ; string offset=444
	.asciz	"__sFILEX"                      ; string offset=451
	.asciz	"_ur"                           ; string offset=460
	.asciz	"_ubuf"                         ; string offset=464
	.asciz	"__ARRAY_SIZE_TYPE__"           ; string offset=470
	.asciz	"_nbuf"                         ; string offset=490
	.asciz	"_lb"                           ; string offset=496
	.asciz	"_blksize"                      ; string offset=500
	.asciz	"_offset"                       ; string offset=509
	.asciz	"i"                             ; string offset=517
	.asciz	"path"                          ; string offset=519
	.asciz	"W"                             ; string offset=524
	.asciz	"H"                             ; string offset=526
	.asciz	"scale"                         ; string offset=528
	.asciz	"radius"                        ; string offset=534
	.asciz	"angle"                         ; string offset=541
	.asciz	"n_frame"                       ; string offset=547
	.asciz	"clr_1"                         ; string offset=555
	.asciz	"clr_2"                         ; string offset=561
	.asciz	"clr_3"                         ; string offset=567
	.asciz	"buffer_file_name"              ; string offset=573
	.asciz	"da"                            ; string offset=590
	.asciz	"__vla_expr0"                   ; string offset=593
	.asciz	"unsigned long"                 ; string offset=605
	.asciz	"clr_p"                         ; string offset=619
	.asciz	"x1"                            ; string offset=625
	.asciz	"y1"                            ; string offset=628
	.asciz	"x2"                            ; string offset=631
	.asciz	"y2"                            ; string offset=634
	.asciz	"x3"                            ; string offset=637
	.asciz	"y3"                            ; string offset=640
	.asciz	"y"                             ; string offset=643
	.asciz	"rdr"                           ; string offset=645
	.asciz	"x"                             ; string offset=649
	.asciz	"det"                           ; string offset=651
	.asciz	"u1"                            ; string offset=655
	.asciz	"u2"                            ; string offset=658
	.asciz	"u3"                            ; string offset=661
	.asciz	"l"                             ; string offset=664
	.asciz	"k"                             ; string offset=666
	.asciz	"info"                          ; string offset=668
	.asciz	"info_gif"                      ; string offset=673
	.asciz	"start_angle"                   ; string offset=682
	.asciz	"frame"                         ; string offset=694
	.asciz	"colorP"                        ; string offset=700
	.section	__DWARF,__apple_names,regular,debug
Lnames_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	3                               ; Header Bucket Count
	.long	3                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	0                               ; Bucket 0
	.long	1                               ; Bucket 1
	.long	-1                              ; Bucket 2
	.long	201366774                       ; Hash in Bucket 0
	.long	422367205                       ; Hash in Bucket 1
	.long	2090499946                      ; Hash in Bucket 1
.set Lset31, LNames1-Lnames_begin       ; Offset in Bucket 0
	.long	Lset31
.set Lset32, LNames0-Lnames_begin       ; Offset in Bucket 1
	.long	Lset32
.set Lset33, LNames2-Lnames_begin       ; Offset in Bucket 1
	.long	Lset33
LNames1:
	.long	198                             ; render_img_triangle
	.long	1                               ; Num DIEs
	.long	189
	.long	0
LNames0:
	.long	191                             ; render
	.long	1                               ; Num DIEs
	.long	65
	.long	0
LNames2:
	.long	218                             ; main
	.long	1                               ; Num DIEs
	.long	849
	.long	0
	.section	__DWARF,__apple_objc,regular,debug
Lobjc_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	1                               ; Header Bucket Count
	.long	0                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	-1                              ; Bucket 0
	.section	__DWARF,__apple_namespac,regular,debug
Lnamespac_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	1                               ; Header Bucket Count
	.long	0                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	-1                              ; Bucket 0
	.section	__DWARF,__apple_types,regular,debug
Ltypes_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	9                               ; Header Bucket Count
	.long	18                              ; Header Hash Count
	.long	20                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	3                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.short	3                               ; DW_ATOM_die_tag
	.short	5                               ; DW_FORM_data2
	.short	4                               ; DW_ATOM_type_flags
	.short	11                              ; DW_FORM_data1
	.long	0                               ; Bucket 0
	.long	2                               ; Bucket 1
	.long	5                               ; Bucket 2
	.long	8                               ; Bucket 3
	.long	9                               ; Bucket 4
	.long	11                              ; Bucket 5
	.long	-1                              ; Bucket 6
	.long	14                              ; Bucket 7
	.long	16                              ; Bucket 8
	.long	1950644907                      ; Hash in Bucket 0
	.long	-103762318                      ; Hash in Bucket 0
	.long	274395349                       ; Hash in Bucket 1
	.long	789719536                       ; Hash in Bucket 1
	.long	-34160304                       ; Hash in Bucket 1
	.long	193495088                       ; Hash in Bucket 2
	.long	249311216                       ; Hash in Bucket 2
	.long	-328142765                      ; Hash in Bucket 2
	.long	2055135702                      ; Hash in Bucket 3
	.long	1815503206                      ; Hash in Bucket 4
	.long	-1921963995                     ; Hash in Bucket 4
	.long	193504640                       ; Hash in Bucket 5
	.long	-594775205                      ; Hash in Bucket 5
	.long	-104093792                      ; Hash in Bucket 5
	.long	259121563                       ; Hash in Bucket 7
	.long	-143589579                      ; Hash in Bucket 7
	.long	2089071269                      ; Hash in Bucket 8
	.long	2090147939                      ; Hash in Bucket 8
.set Lset34, Ltypes3-Ltypes_begin       ; Offset in Bucket 0
	.long	Lset34
.set Lset35, Ltypes6-Ltypes_begin       ; Offset in Bucket 0
	.long	Lset35
.set Lset36, Ltypes9-Ltypes_begin       ; Offset in Bucket 1
	.long	Lset36
.set Lset37, Ltypes4-Ltypes_begin       ; Offset in Bucket 1
	.long	Lset37
.set Lset38, Ltypes5-Ltypes_begin       ; Offset in Bucket 1
	.long	Lset38
.set Lset39, Ltypes7-Ltypes_begin       ; Offset in Bucket 2
	.long	Lset39
.set Lset40, Ltypes12-Ltypes_begin      ; Offset in Bucket 2
	.long	Lset40
.set Lset41, Ltypes8-Ltypes_begin       ; Offset in Bucket 2
	.long	Lset41
.set Lset42, Ltypes10-Ltypes_begin      ; Offset in Bucket 3
	.long	Lset42
.set Lset43, Ltypes2-Ltypes_begin       ; Offset in Bucket 4
	.long	Lset43
.set Lset44, Ltypes1-Ltypes_begin       ; Offset in Bucket 4
	.long	Lset44
.set Lset45, Ltypes15-Ltypes_begin      ; Offset in Bucket 5
	.long	Lset45
.set Lset46, Ltypes14-Ltypes_begin      ; Offset in Bucket 5
	.long	Lset46
.set Lset47, Ltypes16-Ltypes_begin      ; Offset in Bucket 5
	.long	Lset47
.set Lset48, Ltypes13-Ltypes_begin      ; Offset in Bucket 7
	.long	Lset48
.set Lset49, Ltypes11-Ltypes_begin      ; Offset in Bucket 7
	.long	Lset49
.set Lset50, Ltypes0-Ltypes_begin       ; Offset in Bucket 8
	.long	Lset50
.set Lset51, Ltypes17-Ltypes_begin      ; Offset in Bucket 8
	.long	Lset51
Ltypes3:
	.long	413                             ; __int64_t
	.long	1                               ; Num DIEs
	.long	1499
	.short	22
	.byte	0
	.long	0
Ltypes6:
	.long	605                             ; unsigned long
	.long	1                               ; Num DIEs
	.long	1611
	.short	36
	.byte	0
	.long	0
Ltypes9:
	.long	320                             ; short
	.long	1                               ; Num DIEs
	.long	1369
	.short	36
	.byte	0
	.long	0
Ltypes4:
	.long	260                             ; uint8_t
	.long	1                               ; Num DIEs
	.long	1081
	.short	22
	.byte	0
	.long	0
Ltypes5:
	.long	391                             ; fpos_t
	.long	1                               ; Num DIEs
	.long	1477
	.short	22
	.byte	0
	.long	0
Ltypes7:
	.long	187                             ; int
	.long	1                               ; Num DIEs
	.long	58
	.short	36
	.byte	0
	.long	0
Ltypes12:
	.long	223                             ; _Bool
	.long	1                               ; Num DIEs
	.long	1001
	.short	36
	.byte	0
	.long	0
Ltypes8:
	.long	336                             ; __sbuf
	.long	1                               ; Num DIEs
	.long	1376
	.short	19
	.byte	0
	.long	0
Ltypes10:
	.long	296                             ; __sFILE
	.long	1                               ; Num DIEs
	.long	1115
	.short	19
	.byte	0
	.long	0
Ltypes2:
	.long	673                             ; info_gif
	.long	1                               ; Num DIEs
	.long	1618
	.short	22
	.byte	0
	.long	0
Ltypes1:
	.long	423                             ; long long
	.long	1                               ; Num DIEs
	.long	1510
	.short	36
	.byte	0
	.long	0
Ltypes15:
	.long	254                             ; rgb
	.long	2                               ; Num DIEs
	.long	1025
	.short	22
	.byte	0
	.long	1036
	.short	19
	.byte	0
	.long	0
Ltypes14:
	.long	470                             ; __ARRAY_SIZE_TYPE__
	.long	1                               ; Num DIEs
	.long	1575
	.short	36
	.byte	0
	.long	0
Ltypes16:
	.long	268                             ; unsigned char
	.long	1                               ; Num DIEs
	.long	1092
	.short	36
	.byte	0
	.long	0
Ltypes13:
	.long	181                             ; float
	.long	1                               ; Num DIEs
	.long	51
	.short	36
	.byte	0
	.long	0
Ltypes11:
	.long	398                             ; __darwin_off_t
	.long	1                               ; Num DIEs
	.long	1488
	.short	22
	.byte	0
	.long	0
Ltypes0:
	.long	291                             ; FILE
	.long	1                               ; Num DIEs
	.long	1104
	.short	22
	.byte	0
	.long	0
Ltypes17:
	.long	239                             ; char
	.long	1                               ; Num DIEs
	.long	1013
	.short	36
	.byte	0
	.long	0
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
