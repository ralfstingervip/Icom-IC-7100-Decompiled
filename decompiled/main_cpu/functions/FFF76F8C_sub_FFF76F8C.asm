; ============================================================================
; Function: sub_FFF76F8C
; Address:  0xFFF76F8C - 0xFFF76FC0 (size=52 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF76DE7 (sub_FFF76DE7) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF76F8C:
  FFF76F8C  6E68              pushm   r6-r8
  FFF76F8E  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76F94  EC48              mov.l   [r4], r8
  FFF76F96  6607              mov.l   #0, r7
  FFF76F98  EC81              mov.l   [r8], r1
  FFF76F9A  059B3500          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76F9E  ED810B            mov.l   2Ch[r8], r1
  FFF76FA1  2E10              bra.b   loc_FFF76FB1  ; XREF OUT: 0xFFF76FB1:loc_FFF76FB1
loc_FFF76FA3:
  ; XREF IN: 0xFFF76FB3(Code_Near_Jump)
  FFF76FA3  A91E              mov.l   14h[r1], r6
  FFF76FA5  3942FE            bsr.w   sub_FFF76DE7  ; XREF OUT: 0xFFF76DE7:sub_FFF76DE7
  FFF76FA8  6101              cmp     #0, r1
  FFF76FAA  15                beq.s   loc_FFF76FAF  ; XREF OUT: 0xFFF76FAF:loc_FFF76FAF
  FFF76FAB  FB7AF5B9          mov.l   #-460Bh, r7
loc_FFF76FAF:
  ; XREF IN: 0xFFF76FAA(Code_Near_Jump)
  FFF76FAF  EF61              mov.l   r6, r1
loc_FFF76FB1:
  ; XREF IN: 0xFFF76FA1(Code_Near_Jump)
  FFF76FB1  6101              cmp     #0, r1
  FFF76FB3  21F0              bne.b   loc_FFF76FA3  ; XREF OUT: 0xFFF76FA3:loc_FFF76FA3
  FFF76FB5  EC81              mov.l   [r8], r1
  FFF76FB7  05943500          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF76FBB  EF71              mov.l   r7, r1
  FFF76FBD  3F6803            rtsd    #0Ch, r6-r8
