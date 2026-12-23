; ============================================================================
; Function: sub_FFF07414
; Address:  0xFFF07414 - 0xFFF0744C (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09CF2 (sub_FFF09CC7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
; ============================================================================

sub_FFF07414:
  ; XREF IN: 0xFFF09CF2(Code_Near_Call)
  FFF07414  7EA6              push.l  r6
  FFF07416  6080              sub     #8, sp
  FFF07418  6632              mov.l   #3, r2
  FFF0741A  EF16              mov.l   r1, r6
  FFF0741C  05B73601          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF07420  3C0401            mov.b   #1, 8+var_4[sp]
  FFF07423  6101              cmp     #0, r1
  FFF07425  2022              beq.b   loc_FFF07447  ; XREF OUT: 0xFFF07447:loc_FFF07447
  FFF07427  F80400            mov.b   #0, 8+var_8[sp]
  FFF0742A  C46001            mov.b   [r6], 8+var_7[sp]
  FFF0742D  C5600102          mov.b   1[r6], 8+var_6[sp]
  FFF07431  C5600203          mov.b   2[r6], 8+var_5[sp]
  FFF07435  EF01              mov.l   sp, r1
  FFF07437  055E3501          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF0743B  7701FFFF00        cmp     #0FFFFh, r1
  FFF07440  2407              bgtu.b  loc_FFF07447  ; XREF OUT: 0xFFF07447:loc_FFF07447
  FFF07442  9089              mov.w   r1, 8+var_2[sp]
  FFF07444  3C0400            mov.b   #0, 8+var_4[sp]
loc_FFF07447:
  ; XREF IN: 0xFFF07425(Code_Near_Jump), 0xFFF07440(Code_Near_Jump)
  FFF07447  A809              mov.l   8+var_4[sp], r1
  FFF07449  3F6603            rtsd    #0Ch, r6-r6
