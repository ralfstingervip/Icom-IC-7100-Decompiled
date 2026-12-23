; ============================================================================
; Function: sub_FFF517B1
; Address:  0xFFF517B1 - 0xFFF517F9 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9F6 (sub_FFF3B9F6) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF517B1:
  ; XREF IN: 0xFFF3B9F6(Code_Near_Jump)
  FFF517B1  60C0              sub     #0Ch, sp
  FFF517B3  6040              sub     #4, sp
  FFF517B5  F80400            mov.b   #0, 10h+var_10[sp]
  FFF517B8  710404            add     #10h+var_C, sp, r4
  FFF517BB  710308            add     #10h+var_8, sp, r3
  FFF517BE  FB22A60D0000      mov.l   #byte_DA6, r2  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF517C4  6611              mov.l   #1, r1
  FFF517C6  05E8C2FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF517CA  FB528717F5FF      mov.l   #sub_FFF51787, r5  ; XREF OUT: 0xFFF51787:sub_FFF51787
  FFF517D0  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF517D3  7EA5              push.l  r5
  FFF517D5  FB52AADDF2FF      mov.l   #sub_FFF2DDAA, r5  ; XREF OUT: 0xFFF2DDAA:sub_FFF2DDAA
  FFF517DB  7EA5              push.l  r5
  FFF517DD  6040              sub     #4, sp
  FFF517DF  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF517E5  59529A            movu.b  9Ah[r5], r2
  FFF517E8  F8090707          mov.w   #707h, 1Ch+var_1C[sp]
  FFF517EC  6604              mov.l   #0, r4
  FFF517EE  710314            add     #1Ch+var_8, sp, r3
  FFF517F1  66B1              mov.l   #0Bh, r1
  FFF517F3  05673EFC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF517F7  6707              rtsd    #7
