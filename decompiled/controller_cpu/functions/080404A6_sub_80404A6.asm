; ============================================================================
; Function: sub_80404A6
; Address:  0x080404A6 - 0x080404F4 (size=78 bytes, chunks=1)
; Callers (99):
;   <- 0x08034EE0 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035080 (sub_8035074) [Code_Near_Call]
;   <- 0x0803521A (sub_803520E) [Code_Near_Call]
;   <- 0x08035374 (sub_803520E) [Code_Near_Call]
;   <- 0x080356E4 (sub_803520E) [Code_Near_Call]
;   <- 0x08035CB4 (sub_803520E) [Code_Near_Call]
;   <- 0x08035E5C (sub_8035E50) [Code_Near_Call]
;   <- 0x08035FA4 (sub_8035E50) [Code_Near_Call]
;   <- 0x0803615E (sub_8036142) [Code_Near_Call]
;   <- 0x080363BC (sub_8036142) [Code_Near_Call]
;   <- 0x08036558 (sub_8036142) [Code_Near_Call]
;   <- 0x080367C8 (sub_8036142) [Code_Near_Call]
;   <- 0x080369FC (sub_8036142) [Code_Near_Call]
;   <- 0x080377BC (sub_8036142) [Code_Near_Call]
;   <- 0x080378CC (sub_8036142) [Code_Near_Call]
;   <- 0x080379E8 (sub_8036142) [Code_Near_Call]
;   <- 0x08037B5A (sub_8036142) [Code_Near_Call]
;   <- 0x08037C32 (sub_8036142) [Code_Near_Call]
;   <- 0x08037CC4 (sub_8036142) [Code_Near_Call]
;   <- 0x08038028 (sub_8036142) [Code_Near_Call]
;   <- 0x0803838C (sub_8036142) [Code_Near_Call]
;   <- 0x08038440 (sub_8036142) [Code_Near_Call]
;   <- 0x08038820 (sub_8036142) [Code_Near_Call]
;   <- 0x080388AA (sub_8036142) [Code_Near_Call]
;   <- 0x08038E1C (sub_8036142) [Code_Near_Call]
;   <- 0x080390EE (sub_8036142) [Code_Near_Call]
;   <- 0x08039194 (sub_8036142) [Code_Near_Call]
;   <- 0x08039A44 (sub_8036142) [Code_Near_Call]
;   <- 0x08039CDE (sub_8039CD4) [Code_Near_Call]
;   <- 0x08039EC8 (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A146 (sub_803A12C) [Code_Near_Call]
;   <- 0x0803C760 (sub_803C704) [Code_Near_Call]
;   <- 0x0803CA52 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803D050 (sub_803CECC) [Code_Near_Call]
;   <- 0x0803D174 (sub_803D0CC) [Code_Near_Call]
;   <- 0x0803D242 (sub_803D1DE) [Code_Near_Call]
;   <- 0x0803D2DA (sub_803D1DE) [Code_Near_Call]
;   <- 0x0803DAFC (sub_803DAAE) [Code_Near_Call]
;   <- 0x0803DC0A (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DE90 (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803E09C (sub_803DFB6) [Code_Near_Call]
;   <- 0x08040FB4 (sub_8040F7C) [Code_Near_Call]
;   <- 0x080410FE (sub_80410E0) [Code_Near_Call]
;   <- 0x08041356 (sub_8041338) [Code_Near_Call]
;   <- 0x0804152C (sub_8041510) [Code_Near_Call]
;   <- 0x08041696 (sub_8041510) [Code_Near_Call]
;   <- 0x08041762 (sub_8041746) [Code_Near_Call]
;   <- 0x08041910 (sub_8041890) [Code_Near_Call]
;   <- 0x080419B8 (sub_804192E) [Code_Near_Call]
;   <- 0x08041AC4 (sub_8041A7A) [Code_Near_Call]
;   ... (49 more callers)
; ============================================================================

sub_80404A6:
  ; XREF IN: 0x08034EE0(Code_Near_Call), 0x08035080(Code_Near_Call), 0x0803521A(Code_Near_Call), 0x08035374(Code_Near_Call), 0x080356E4(Code_Near_Call), 0x08035CB4(Code_Near_Call), 0x08035E5C(Code_Near_Call), 0x08035FA4(Code_Near_Call), ... (+91)
  080404A6  30B4              PUSH    {R4,R5}
  080404A8  164B              LDR     R3, =unk_20001044  ; XREF OUT: 0x08040504:off_8040504, 0x20001044:unk_20001044
  080404AA  5C7A              LDRB    R4, [R3,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  080404AC  6506              LSLS    R5, R4, #0x19
  080404AE  0ED5              BPL     loc_80404CE  ; XREF OUT: 0x080404CE:loc_80404CE
  080404B0  2406              LSLS    R4, R4, #0x18
  080404B2  0AD4              BMI     loc_80404CA  ; XREF OUT: 0x080404CA:loc_80404CA
  080404B4  09B1              CBZ     R1, loc_80404BA  ; XREF OUT: 0x080404BA:loc_80404BA
  080404B6  0323              MOVS    R3, #3
  080404B8  0B70              STRB    R3, [R1]
loc_80404BA:
  ; XREF IN: 0x080404B4(Code_Near_Jump)
  080404BA  22B1              CBZ     R2, loc_80404C6  ; XREF OUT: 0x080404C6:loc_80404C6
  080404BC  0021              MOVS    R1, #0
  080404BE  1170              STRB    R1, [R2]
loc_80404C0:
  ; XREF IN: 0x080404EA(Code_Near_Jump)
  080404C0  08B1              CBZ     R0, loc_80404C6  ; XREF OUT: 0x080404C6:loc_80404C6
  080404C2  0321              MOVS    R1, #3
loc_80404C4:
  ; XREF IN: 0x080404F2(Code_Near_Jump)
  080404C4  0170              STRB    R1, [R0]
loc_80404C6:
  ; XREF IN: 0x080404BA(Code_Near_Jump), 0x080404C0(Code_Near_Jump), 0x080404DE(Code_Near_Jump), 0x080404EE(Code_Near_Jump)
  080404C6  30BC              POP     {R4,R5}
  080404C8  7047              BX      LR
loc_80404CA:
  ; XREF IN: 0x080404B2(Code_Near_Jump)
  080404CA  39B1              CBZ     R1, loc_80404DC  ; XREF OUT: 0x080404DC:loc_80404DC
  080404CC  04E0              B       loc_80404D8  ; XREF OUT: 0x080404D8:loc_80404D8
loc_80404CE:
  ; XREF IN: 0x080404AE(Code_Near_Jump)
  080404CE  29B1              CBZ     R1, loc_80404DC  ; XREF OUT: 0x080404DC:loc_80404DC
  080404D0  2406              LSLS    R4, R4, #0x18
  080404D2  58BF              IT PL
  080404D4  0324              MOVPL   R4, #3
  080404D6  00D5              BPL     loc_80404DA  ; XREF OUT: 0x080404DA:loc_80404DA
loc_80404D8:
  ; XREF IN: 0x080404CC(Code_Near_Jump)
  080404D8  0724              MOVS    R4, #7
loc_80404DA:
  ; XREF IN: 0x080404D6(Code_Near_Jump)
  080404DA  0C70              STRB    R4, [R1]
loc_80404DC:
  ; XREF IN: 0x080404CA(Code_Near_Jump), 0x080404CE(Code_Near_Jump)
  080404DC  002A              CMP     R2, #0
  080404DE  F2D0              BEQ     loc_80404C6  ; XREF OUT: 0x080404C6:loc_80404C6
  080404E0  597A              LDRB    R1, [R3,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  080404E2  C1F38011          UBFX.W  R1, R1, #6, #1
  080404E6  1170              STRB    R1, [R2]
  080404E8  0129              CMP     R1, #1
  080404EA  E9D1              BNE     loc_80404C0  ; XREF OUT: 0x080404C0:loc_80404C0
  080404EC  0028              CMP     R0, #0
  080404EE  EAD0              BEQ     loc_80404C6  ; XREF OUT: 0x080404C6:loc_80404C6
  080404F0  0721              MOVS    R1, #7
  080404F2  E7E7              B       loc_80404C4  ; XREF OUT: 0x080404C4:loc_80404C4
