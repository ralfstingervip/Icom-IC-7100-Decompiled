; ============================================================================
; Function: sub_80313FC
; Address:  0x080313FC - 0x080314EE (size=242 bytes, chunks=1)
; Callers (2):
;   <- 0x08031334 (sub_80311C4) [Code_Near_Call]
;   <- 0x08031CE6 (sub_8031BA6) [Code_Near_Call]
; ============================================================================

sub_80313FC:
  ; XREF IN: 0x08031334(Code_Near_Call), 0x08031CE6(Code_Near_Call)
  080313FC  3CB4              PUSH    {R2-R5}
  080313FE  B820              MOVS    R0, #0xB8
  08031400  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  08031404  5A48              LDR     R0, =dword_4001140C  ; XREF OUT: 0x08031570:off_8031570, 0x4001140C:dword_4001140C
  08031406  0821              MOVS    R1, #8
  08031408  4160              STR     R1, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803140A  0021              MOVS    R1, #0
  0803140C  534A              LDR     R2, =unk_20000008  ; XREF OUT: 0x0803155C:off_803155C, 0x20000008:unk_20000008
loc_803140E:
  ; XREF IN: 0x080314E4(Code_Near_Jump)
  0803140E  1023              MOVS    R3, #0x10
  08031410  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031412  4023              MOVS    R3, #0x40 ; '@'
  08031414  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031416  0368              LDR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031418  ADF80430          STRH.W  R3, [SP,#0x10+var_C]
  0803141C  0B46              MOV     R3, R1
  0803141E  503B              SUBS    R3, #0x50 ; 'P'
  08031420  8DF80530          STRB.W  R3, [SP,#0x10+var_C+1]
  08031424  BDF80430          LDRH.W  R3, [SP,#0x10+var_C]
  08031428  0360              STR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  0803142A  4023              MOVS    R3, #0x40 ; '@'
  0803142C  4360              STR     R3, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803142E  1023              MOVS    R3, #0x10
  08031430  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031432  4023              MOVS    R3, #0x40 ; '@'
  08031434  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031436  0368              LDR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031438  ADF80430          STRH.W  R3, [SP,#0x10+var_C]
  0803143C  1023              MOVS    R3, #0x10
  0803143E  8DF80530          STRB.W  R3, [SP,#0x10+var_C+1]
  08031442  BDF80430          LDRH.W  R3, [SP,#0x10+var_C]
  08031446  0360              STR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031448  4023              MOVS    R3, #0x40 ; '@'
  0803144A  4360              STR     R3, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803144C  1023              MOVS    R3, #0x10
  0803144E  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031450  4023              MOVS    R3, #0x40 ; '@'
  08031452  8360              STR     R3, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031454  0368              LDR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031456  ADF80430          STRH.W  R3, [SP,#0x10+var_C]
  0803145A  0023              MOVS    R3, #0
  0803145C  8DF80530          STRB.W  R3, [SP,#0x10+var_C+1]
  08031460  BDF80430          LDRH.W  R3, [SP,#0x10+var_C]
  08031464  0360              STR     R3, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031466  4023              MOVS    R3, #0x40 ; '@'
  08031468  4360              STR     R3, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803146A  1023              MOVS    R3, #0x10
  0803146C  4360              STR     R3, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803146E  1346              MOV     R3, R2
  08031470  2824              MOVS    R4, #0x28 ; '('
loc_8031472:
  ; XREF IN: 0x080314DA(Code_Near_Jump)
  08031472  4025              MOVS    R5, #0x40 ; '@'
  08031474  8560              STR     R5, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031476  13F8015B          LDRB.W  R5, [R3],#1
  0803147A  8DF80150          STRB.W  R5, [SP,#0x10+var_10+1]
  0803147E  BDF80050          LDRH.W  R5, [SP,#0x10+var_10]
  08031482  0560              STR     R5, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031484  4025              MOVS    R5, #0x40 ; '@'
  08031486  4560              STR     R5, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  08031488  8560              STR     R5, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  0803148A  13F8015B          LDRB.W  R5, [R3],#1
  0803148E  8DF80150          STRB.W  R5, [SP,#0x10+var_10+1]
  08031492  BDF80050          LDRH.W  R5, [SP,#0x10+var_10]
  08031496  0560              STR     R5, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031498  4025              MOVS    R5, #0x40 ; '@'
  0803149A  4560              STR     R5, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803149C  8560              STR     R5, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  0803149E  13F8015B          LDRB.W  R5, [R3],#1
  080314A2  8DF80150          STRB.W  R5, [SP,#0x10+var_10+1]
  080314A6  BDF80050          LDRH.W  R5, [SP,#0x10+var_10]
  080314AA  0560              STR     R5, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  080314AC  4025              MOVS    R5, #0x40 ; '@'
  080314AE  4560              STR     R5, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  080314B0  8560              STR     R5, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  080314B2  13F8015B          LDRB.W  R5, [R3],#1
  080314B6  8DF80150          STRB.W  R5, [SP,#0x10+var_10+1]
  080314BA  BDF80050          LDRH.W  R5, [SP,#0x10+var_10]
  080314BE  0560              STR     R5, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  080314C0  4025              MOVS    R5, #0x40 ; '@'
  080314C2  4560              STR     R5, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  080314C4  8560              STR     R5, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  080314C6  13F8015B          LDRB.W  R5, [R3],#1
  080314CA  8DF80150          STRB.W  R5, [SP,#0x10+var_10+1]
  080314CE  BDF80050          LDRH.W  R5, [SP,#0x10+var_10]
  080314D2  0560              STR     R5, [R0]  ; XREF OUT: 0x4001140C:dword_4001140C
  080314D4  4025              MOVS    R5, #0x40 ; '@'
  080314D6  4560              STR     R5, [R0,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  080314D8  641E              SUBS    R4, R4, #1
  080314DA  CAD1              BNE     loc_8031472  ; XREF OUT: 0x08031472:loc_8031472
  080314DC  491C              ADDS    R1, R1, #1
  080314DE  02F2C802          ADDW    R2, R2, #0xC8
  080314E2  1029              CMP     R1, #0x10
  080314E4  93DB              BLT     loc_803140E  ; XREF OUT: 0x0803140E:loc_803140E
  080314E6  0821              MOVS    R1, #8
  080314E8  8160              STR     R1, [R0,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  080314EA  33BC              POP     {R0,R1,R4,R5}
  080314EC  7047              BX      LR
