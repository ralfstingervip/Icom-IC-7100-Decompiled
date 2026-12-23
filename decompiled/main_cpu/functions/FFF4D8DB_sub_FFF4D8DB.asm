; ============================================================================
; Function: sub_FFF4D8DB
; Address:  0xFFF4D8DB - 0xFFF4D907 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D95B (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D9A8 (sub_FFF4D907) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
;   -> 0xFFF57144 (sub_FFF57144) [Code_Near_Call]
; ============================================================================

sub_FFF4D8DB:
  ; XREF IN: 0xFFF4D95B(Code_Near_Call), 0xFFF4D9A8(Code_Near_Call)
  FFF4D8DB  6080              sub     #8, sp
  FFF4D8DD  6611              mov.l   #1, r1
  FFF4D8DF  395DF9            bsr.w   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF4D8E2  9081              mov.w   r1, 8+var_4[sp]
  FFF4D8E4  D301              mov.w   r1, 8+var_8[sp]
  FFF4D8E6  6040              sub     #4, sp
  FFF4D8E8  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF4D8EB  710204            add     #0Ch+var_8, sp, r2
  FFF4D8EE  710108            add     #0Ch+var_4, sp, r1
  FFF4D8F1  6614              mov.l   #1, r4
  FFF4D8F3  6603              mov.l   #0, r3
  FFF4D8F5  054F9800          bsr.a   sub_FFF57144  ; XREF OUT: 0xFFF57144:sub_FFF57144
  FFF4D8F9  6240              add     #4, sp
  FFF4D8FB  6111              cmp     #1, r1
  FFF4D8FD  16                beq.s   loc_FFF4D903  ; XREF OUT: 0xFFF4D903:loc_FFF4D903
  FFF4D8FE  F90902FFFF        mov.w   #-1, 8+var_4[sp]
loc_FFF4D903:
  ; XREF IN: 0xFFF4D8FD(Code_Near_Jump)
  FFF4D903  B881              movu.w  8+var_4[sp], r1
  FFF4D905  6702              rtsd    #2
