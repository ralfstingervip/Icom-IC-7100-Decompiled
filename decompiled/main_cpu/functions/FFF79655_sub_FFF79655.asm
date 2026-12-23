; ============================================================================
; Function: sub_FFF79655
; Address:  0xFFF79655 - 0xFFF79684 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF610A1 (sub_FFF6109D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF79609 (sub_FFF79609) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF79655:
  ; XREF IN: 0xFFF610A1(Code_Near_Call)
  FFF79655  6E68              pushm   r6-r8
  FFF79657  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7965D  EC47              mov.l   [r4], r7
  FFF7965F  EF16              mov.l   r1, r6
  FFF79661  EC71              mov.l   [r7], r1
  FFF79663  EF28              mov.l   r2, r8
  FFF79665  05D00E00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF79669  6601              mov.l   #0, r1
  FFF7966B  39FDE9            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF7966E  A8F9              mov.l   0Ch[r7], r1
  FFF79670  EF62              mov.l   r6, r2
  FFF79672  EF83              mov.l   r8, r3
  FFF79674  3995FF            bsr.w   sub_FFF79609  ; XREF OUT: 0xFFF79609:sub_FFF79609
  FFF79677  EF16              mov.l   r1, r6
  FFF79679  EC71              mov.l   [r7], r1
  FFF7967B  05D00E00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF7967F  EF61              mov.l   r6, r1
  FFF79681  3F6803            rtsd    #0Ch, r6-r8
