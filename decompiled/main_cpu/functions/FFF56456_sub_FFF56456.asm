; ============================================================================
; Function: sub_FFF56456
; Address:  0xFFF56456 - 0xFFF5649F (size=73 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2CAFC (sub_FFF2CACF) [Code_Near_Call]
;   <- 0xFFF2CB3B (sub_FFF2CACF) [Code_Near_Call]
;   <- 0xFFF2DAD8 (sub_FFF2DAAE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF563B5 (sub_FFF563B5) [Code_Near_Call]
; ============================================================================

sub_FFF56456:
  ; XREF IN: 0xFFF2CAFC(Code_Near_Call), 0xFFF2CB3B(Code_Near_Call), 0xFFF2DAD8(Code_Near_Call)
  FFF56456  6E67              pushm   r6-r7
  FFF56458  5B33              movu.b  r3, r3
  FFF5645A  EF27              mov.l   r2, r7
  FFF5645C  EF16              mov.l   r1, r6
  FFF5645E  6103              cmp     #0, r3
  FFF56460  2010              beq.b   loc_FFF56470  ; XREF OUT: 0xFFF56470:loc_FFF56470
  FFF56462  6123              cmp     #2, r3
  FFF56464  200F              beq.b   loc_FFF56473  ; XREF OUT: 0xFFF56473:loc_FFF56473
  FFF56466  6113              cmp     #1, r3
  FFF56468  2017              beq.b   loc_FFF5647F  ; XREF OUT: 0xFFF5647F:loc_FFF5647F
  FFF5646A  6133              cmp     #3, r3
  FFF5646C  201F              beq.b   loc_FFF5648B  ; XREF OUT: 0xFFF5648B:loc_FFF5648B
  FFF5646E  2E2E              bra.b   loc_FFF5649C  ; XREF OUT: 0xFFF5649C:loc_FFF5649C
loc_FFF56470:
  ; XREF IN: 0xFFF56460(Code_Near_Jump)
  FFF56470  6603              mov.l   #0, r3
  FFF56472  0B                bra.s   loc_FFF56475  ; XREF OUT: 0xFFF56475:loc_FFF56475
loc_FFF56473:
  ; XREF IN: 0xFFF56464(Code_Near_Jump)
  FFF56473  6613              mov.l   #1, r3
loc_FFF56475:
  ; XREF IN: 0xFFF56472(Code_Near_Jump)
  FFF56475  EF61              mov.l   r6, r1
  FFF56477  EF72              mov.l   r7, r2
  FFF56479  393CFF            bsr.w   sub_FFF563B5  ; XREF OUT: 0xFFF563B5:sub_FFF563B5
  FFF5647C  3F6702            rtsd    #8, r6-r7
loc_FFF5647F:
  ; XREF IN: 0xFFF56468(Code_Near_Jump)
  FFF5647F  C076              mov.b   [r7], [r6]
  FFF56481  717201            add     #1, r7, r2
  FFF56484  716101            add     #1, r6, r1
  FFF56487  6603              mov.l   #0, r3
  FFF56489  2E0C              bra.b   loc_FFF56495  ; XREF OUT: 0xFFF56495:loc_FFF56495
loc_FFF5648B:
  ; XREF IN: 0xFFF5646C(Code_Near_Jump)
  FFF5648B  C076              mov.b   [r7], [r6]
  FFF5648D  717201            add     #1, r7, r2
  FFF56490  716101            add     #1, r6, r1
  FFF56493  6613              mov.l   #1, r3
loc_FFF56495:
  ; XREF IN: 0xFFF56489(Code_Near_Jump)
  FFF56495  3920FF            bsr.w   sub_FFF563B5  ; XREF OUT: 0xFFF563B5:sub_FFF563B5
  FFF56498  C5760303          mov.b   3[r7], 3[r6]
loc_FFF5649C:
  ; XREF IN: 0xFFF5646E(Code_Near_Jump)
  FFF5649C  3F6702            rtsd    #8, r6-r7
