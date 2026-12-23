; ============================================================================
; Function: sub_FFF161C6
; Address:  0xFFF161C6 - 0xFFF16207 (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF24040 (sub_FFF24031) [Code_Near_Call]
;   <- 0xFFF2406C (sub_FFF2405D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1B444 (sub_FFF1B444) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF14717 (sub_FFF14717) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF161C6:
  ; XREF IN: 0xFFF24040(Code_Near_Call), 0xFFF2406C(Code_Near_Call)
  FFF161C6  6E68              pushm   r6-r8
  FFF161C8  FB82EC050000      mov.l   #byte_5EC, r8  ; XREF OUT: 0x000005EC:byte_5EC
  FFF161CE  598301            movu.b  1[r8], r3
  FFF161D1  6606              mov.l   #0, r6
  FFF161D3  6103              cmp     #0, r3
  FFF161D5  202D              beq.b   loc_FFF16202  ; XREF OUT: 0xFFF16202:loc_FFF16202
  FFF161D7  588F              movu.b  [r8], r15
  FFF161D9  5B22              movu.b  r2, r2
  FFF161DB  EFF7              mov.l   r15, r7
  FFF161DD  5B14              movu.b  r1, r4
  FFF161DF  6102              cmp     #0, r2
  FFF161E1  12                beq.s   loc_FFF161EB  ; XREF OUT: 0xFFF161EB:loc_FFF161EB
  FFF161E2  6602              mov.l   #0, r2
  FFF161E4  EFF1              mov.l   r15, r1
  FFF161E6  055E5200          bsr.a   sub_FFF1B444  ; XREF OUT: 0xFFF1B444:sub_FFF1B444
  FFF161EA  09                bra.s   loc_FFF161F3  ; XREF OUT: 0xFFF161F3:loc_FFF161F3
loc_FFF161EB:
  ; XREF IN: 0xFFF161E1(Code_Near_Jump)
  FFF161EB  6602              mov.l   #0, r2
  FFF161ED  EFF1              mov.l   r15, r1
  FFF161EF  05B14B00          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
loc_FFF161F3:
  ; XREF IN: 0xFFF161EA(Code_Near_Jump)
  FFF161F3  4771              cmp     r7, r1
  FFF161F5  200D              beq.b   loc_FFF16202  ; XREF OUT: 0xFFF16202:loc_FFF16202
  FFF161F7  C381              mov.b   r1, [r8]
  FFF161F9  391EE5            bsr.w   sub_FFF14717  ; XREF OUT: 0xFFF14717:sub_FFF14717
  FFF161FC  050C7C03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16200  6616              mov.l   #1, r6
loc_FFF16202:
  ; XREF IN: 0xFFF161D5(Code_Near_Jump), 0xFFF161F5(Code_Near_Jump)
  FFF16202  EF61              mov.l   r6, r1
  FFF16204  3F6803            rtsd    #0Ch, r6-r8
