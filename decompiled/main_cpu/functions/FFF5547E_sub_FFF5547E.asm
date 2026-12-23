; ============================================================================
; Function: sub_FFF5547E
; Address:  0xFFF5547E - 0xFFF554C7 (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA0F (sub_FFF3BA0F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF5547E:
  ; XREF IN: 0xFFF3BA0F(Code_Near_Jump)
  FFF5547E  60C0              sub     #0Ch, sp
  FFF55480  6040              sub     #4, sp
  FFF55482  F80400            mov.b   #0, 10h+var_10[sp]
  FFF55485  710404            add     #10h+var_C, sp, r4
  FFF55488  710308            add     #10h+var_8, sp, r3
  FFF5548B  FB22EFF10000      mov.l   #byte_F1EF, r2  ; XREF OUT: 0x0000F1EF:byte_F1EF
  FFF55491  6611              mov.l   #1, r1
  FFF55493  051B86FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF55497  FB525454F5FF      mov.l   #sub_FFF55454, r5  ; XREF OUT: 0xFFF55454:sub_FFF55454
  FFF5549D  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF554A0  7EA5              push.l  r5
  FFF554A2  FB52AADDF2FF      mov.l   #sub_FFF2DDAA, r5  ; XREF OUT: 0xFFF2DDAA:sub_FFF2DDAA
  FFF554A8  7EA5              push.l  r5
  FFF554AA  6040              sub     #4, sp
  FFF554AC  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF554B2  59529A            movu.b  9Ah[r5], r2
  FFF554B5  F8090707          mov.w   #707h, 1Ch+var_1C[sp]
  FFF554B9  6604              mov.l   #0, r4
  FFF554BB  710314            add     #1Ch+var_8, sp, r3
  FFF554BE  754118            mov.l   #18h, r1
  FFF554C1  059901FC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF554C5  6707              rtsd    #7
