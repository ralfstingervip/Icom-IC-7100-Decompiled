; ============================================================================
; Function: sub_8040F64
; Address:  0x08040F64 - 0x08040F7A (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0x08037130 (sub_8036142) [Code_Near_Call]
;   <- 0x08037186 (sub_8036142) [Code_Near_Call]
;   <- 0x0805D460 (sub_805CF54) [Code_Near_Call]
;   <- 0x0805D4C4 (sub_805CF54) [Code_Near_Call]
; ============================================================================

sub_8040F64:
  ; XREF IN: 0x08037130(Code_Near_Call), 0x08037186(Code_Near_Call), 0x0805D460(Code_Near_Call), 0x0805D4C4(Code_Near_Call)
  08040F64  0022              MOVS    R2, #0
  08040F66  00E0              B       loc_8040F6A  ; XREF OUT: 0x08040F6A:loc_8040F6A
loc_8040F68:
  ; XREF IN: 0x08040F74(Code_Near_Jump)
  08040F68  521C              ADDS    R2, R2, #1
loc_8040F6A:
  ; XREF IN: 0x08040F66(Code_Near_Jump)
  08040F6A  8A42              CMP     R2, R1
  08040F6C  03D2              BCS     loc_8040F76  ; XREF OUT: 0x08040F76:loc_8040F76
  08040F6E  10F8013B          LDRB.W  R3, [R0],#1
  08040F72  002B              CMP     R3, #0
  08040F74  F8D1              BNE     loc_8040F68  ; XREF OUT: 0x08040F68:loc_8040F68
loc_8040F76:
  ; XREF IN: 0x08040F6C(Code_Near_Jump)
  08040F76  1046              MOV     R0, R2
  08040F78  7047              BX      LR
