; ============================================================================
; Function: sub_80403BE
; Address:  0x080403BE - 0x08040476 (size=184 bytes, chunks=1)
; Callers (4):
;   <- 0x080402C0 (sub_8040234) [Code_Near_Jump]
;   <- 0x0805C524 (sub_805C4E0) [Code_Near_Call]
;   <- 0x0805CC7E (sub_805CB94) [Code_Near_Call]
;   <- 0x0805D714 (sub_805D6B8) [Code_Near_Call]
; Callees (4):
;   -> 0x0803A884 (sub_803A884) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FC9C (sub_802FC9C) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_80403BE:
  ; XREF IN: 0x0805C524(Code_Near_Call), 0x0805CC7E(Code_Near_Call), 0x0805D714(Code_Near_Call)
  080403BE  00B5              PUSH    {LR}
  080403C0  85B0              SUB     SP, SP, #0x14
  080403C2  9B22              MOVS    R2, #0x9B
  080403C4  8DF80820          STRB.W  R2, [SP,#0x18+var_10]
  080403C8  0722              MOVS    R2, #7
  080403CA  8DF80920          STRB.W  R2, [SP,#0x18+var_F]
  080403CE  0622              MOVS    R2, #6
  080403D0  8DF80A20          STRB.W  R2, [SP,#0x18+var_E]
  080403D4  7122              MOVS    R2, #0x71 ; 'q'
  080403D6  8DF80B20          STRB.W  R2, [SP,#0x18+var_D]
  080403DA  0022              MOVS    R2, #0
  080403DC  0092              STR     R2, [SP,#0x18+var_18]
  080403DE  0123              MOVS    R3, #1
  080403E0  0A46              MOV     R2, R1
  080403E2  0146              MOV     R1, R0
  080403E4  02A8              ADD     R0, SP, #0x18+var_10
  080403E6  FAF74DFA          BL      sub_803A884  ; XREF OUT: 0x0803A884:sub_803A884
  080403EA  A220              MOVS    R0, #0xA2
  080403EC  8DF80800          STRB.W  R0, [SP,#0x18+var_10]
  080403F0  0720              MOVS    R0, #7
  080403F2  8DF80900          STRB.W  R0, [SP,#0x18+var_F]
  080403F6  1D20              MOVS    R0, #0x1D
  080403F8  8DF80A00          STRB.W  R0, [SP,#0x18+var_E]
  080403FC  2720              MOVS    R0, #0x27 ; '''
  080403FE  8DF80B00          STRB.W  R0, [SP,#0x18+var_D]
  08040402  2A21              MOVS    R1, #0x2A ; '*'
  08040404  02A8              ADD     R0, SP, #0x18+var_10
  08040406  FAF741F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0804040A  0123              MOVS    R3, #1
  0804040C  39A2              ADR     R2, unk_80404F4  ; XREF OUT: 0x080404F4:unk_80404F4
  0804040E  1521              MOVS    R1, #0x15
  08040410  AB20              MOVS    R0, #0xAB
  08040412  EFF743FC          BL      sub_802FC9C  ; XREF OUT: 0x0802FC9C:sub_802FC9C
  08040416  A220              MOVS    R0, #0xA2
  08040418  8DF80800          STRB.W  R0, [SP,#0x18+var_10]
  0804041C  3320              MOVS    R0, #0x33 ; '3'
  0804041E  8DF80900          STRB.W  R0, [SP,#0x18+var_F]
  08040422  1D20              MOVS    R0, #0x1D
  08040424  8DF80A00          STRB.W  R0, [SP,#0x18+var_E]
  08040428  2720              MOVS    R0, #0x27 ; '''
  0804042A  8DF80B00          STRB.W  R0, [SP,#0x18+var_D]
  0804042E  2A21              MOVS    R1, #0x2A ; '*'
  08040430  02A8              ADD     R0, SP, #0x18+var_10
  08040432  FAF72BF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08040436  0123              MOVS    R3, #1
  08040438  2FA2              ADR     R2, unk_80404F8  ; XREF OUT: 0x080404F8:unk_80404F8
  0804043A  4121              MOVS    R1, #0x41 ; 'A'
  0804043C  AB20              MOVS    R0, #0xAB
  0804043E  EFF72DFC          BL      sub_802FC9C  ; XREF OUT: 0x0802FC9C:sub_802FC9C
  08040442  A220              MOVS    R0, #0xA2
  08040444  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08040448  6120              MOVS    R0, #0x61 ; 'a'
loc_804044A:
  ; XREF IN: 0x080402C0(Code_Near_Jump)
  0804044A  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0804044E  1D20              MOVS    R0, #0x1D
  08040450  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08040454  1720              MOVS    R0, #0x17
  08040456  8DF80F00          STRB.W  R0, [SP,#0x18+var_9]
  0804045A  2B48              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x08040508:off_8040508, 0x0804BDCC:unk_804BDCC
  0804045C  0490              STR     R0, [SP,#0x18+var_8]
  0804045E  0420              MOVS    R0, #4
  08040460  0190              STR     R0, [SP,#0x18+var_14]
  08040462  0520              MOVS    R0, #5
  08040464  0090              STR     R0, [SP,#0x18+var_18]
  08040466  04AB              ADD     R3, SP, #0x18+var_8
  08040468  0022              MOVS    R2, #0
  0804046A  2A21              MOVS    R1, #0x2A ; '*'
  0804046C  03A8              ADD     R0, SP, #0x18+var_C
  0804046E  FAF714FB          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08040472  05B0              ADD     SP, SP, #0x14
  08040474  00BD              POP     {PC}
