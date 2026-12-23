; ============================================================================
; Function: sub_FFF5540B
; Address:  0xFFF5540B - 0xFFF55454 (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA0B (sub_FFF3BA0B) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF5540B:
  ; XREF IN: 0xFFF3BA0B(Code_Near_Jump)
  FFF5540B  60C0              sub     #0Ch, sp
  FFF5540D  6040              sub     #4, sp
  FFF5540F  F80400            mov.b   #0, 10h+var_10[sp]
  FFF55412  710404            add     #10h+var_C, sp, r4
  FFF55415  710308            add     #10h+var_8, sp, r3
  FFF55418  FB22EBF10000      mov.l   #byte_F1EB, r2  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF5541E  6601              mov.l   #0, r1
  FFF55420  058E86FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF55424  FB52E153F5FF      mov.l   #sub_FFF553E1, r5  ; XREF OUT: 0xFFF553E1:sub_FFF553E1
  FFF5542A  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF5542D  7EA5              push.l  r5
  FFF5542F  FB5258DDF2FF      mov.l   #sub_FFF2DD58, r5  ; XREF OUT: 0xFFF2DD58:sub_FFF2DD58
  FFF55435  7EA5              push.l  r5
  FFF55437  6040              sub     #4, sp
  FFF55439  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF5543F  59529A            movu.b  9Ah[r5], r2
  FFF55442  F8090606          mov.w   #606h, 1Ch+var_1C[sp]
  FFF55446  6604              mov.l   #0, r4
  FFF55448  710314            add     #1Ch+var_8, sp, r3
  FFF5544B  754117            mov.l   #17h, r1
  FFF5544E  050C02FC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF55452  6707              rtsd    #7
