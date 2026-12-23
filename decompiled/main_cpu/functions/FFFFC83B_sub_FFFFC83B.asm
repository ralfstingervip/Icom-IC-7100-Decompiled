; ============================================================================
; Function: sub_FFFFC83B
; Address:  0xFFFFC83B - 0xFFFFC865 (size=42 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF05FA1 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF060D2 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF0697B (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFFFC7BF (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC7F2 (sub_FFFFC7EC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Call]
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Jump]
; ============================================================================

sub_FFFFC83B:
  ; XREF IN: 0xFFF05FA1(Code_Near_Call), 0xFFF060D2(Code_Near_Call), 0xFFF0697B(Code_Near_Call), 0xFFFFC7BF(Code_Near_Call), 0xFFFFC7F2(Code_Near_Call)
  FFFFC83B  6E67              pushm   r6-r7
  FFFFC83D  EF17              mov.l   r1, r7
  FFFFC83F  7541FE            mov.l   #-2, r1
  FFFFC842  39ECFF            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC845  6604              mov.l   #0, r4
  FFFFC847  714601            add     #1, r4, r6
  FFFFC84A  4346              sub     r4, r6
  FFFFC84C  FDA861            shar    #8, r6, r1
  FFFFC84F  5B11              movu.b  r1, r1
  FFFFC851  39DDFF            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC854  5B61              movu.b  r6, r1
  FFFFC856  39D8FF            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC859  5B71              movu.b  r7, r1
  FFFFC85B  39D3FF            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC85E  7541FD            mov.l   #-3, r1
  FFFFC861  6F67              popm    r6-r7
  FFFFC863  2ECB              bra.b   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
