; ============================================================================
; Function: sub_8065252
; Address:  0x08065252 - 0x08065290 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x08064E82 (sub_8064DA4) [Code_Near_Call]
; ============================================================================

sub_8065252:
  ; XREF IN: 0x08064E82(Code_Near_Call)
  08065252  30B4              PUSH    {R4,R5}
  08065254  6D48              LDR     R0, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08065256  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08065258  1838              SUBS    R0, #0x18
  0806525A  0221              MOVS    R1, #2
  0806525C  90FBF1F0          SDIV.W  R0, R0, R1
  08065260  0FF2D011          ADR.W   R1, unk_8065434  ; XREF OUT: 0x08065434:unk_8065434
  08065264  51F82020          LDR.W   R2, [R1,R0,LSL#2]
  08065268  1078              LDRB    R0, [R2]
loc_806526A:
  ; XREF IN: 0x0806528A(Code_Near_Jump)
  0806526A  1178              LDRB    R1, [R2]
  0806526C  674B              LDR     R3, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  0806526E  1B78              LDRB    R3, [R3]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08065270  183B              SUBS    R3, #0x18
  08065272  0224              MOVS    R4, #2
  08065274  93FBF4F5          SDIV.W  R5, R3, R4
  08065278  05FB1435          MLS.W   R5, R5, R4, R3
  0806527C  002D              CMP     R5, #0
  0806527E  01D1              BNE     loc_8065284  ; XREF OUT: 0x08065284:loc_8065284
  08065280  091A              SUBS    R1, R1, R0
  08065282  00E0              B       loc_8065286  ; XREF OUT: 0x08065286:loc_8065286
loc_8065284:
  ; XREF IN: 0x0806527E(Code_Near_Jump)
  08065284  411A              SUBS    R1, R0, R1
loc_8065286:
  ; XREF IN: 0x08065282(Code_Near_Jump)
  08065286  49B2              SXTB    R1, R1
  08065288  0529              CMP     R1, #5
  0806528A  EEDB              BLT     loc_806526A  ; XREF OUT: 0x0806526A:loc_806526A
  0806528C  30BC              POP     {R4,R5}
  0806528E  7047              BX      LR
