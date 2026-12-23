; ============================================================================
; Function: sub_FFF7167D
; Address:  0xFFF7167D - 0xFFF716AC (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE79 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF70377 (sub_FFF70377) [Code_Near_Call]
;   -> 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
;   -> 0xFFF7038A (sub_FFF7038A) [Code_Near_Call]
;   -> 0xFFF703CC (sub_FFF703CC) [Code_Near_Call]
;   -> 0xFFF70E8D (sub_FFF70E8D) [Code_Near_Call]
; ============================================================================

sub_FFF7167D:
  ; XREF IN: 0xFFF1BE79(Code_Near_Call)
  FFF7167D  7EA6              push.l  r6
  FFF7167F  05F8ECFF          bsr.a   sub_FFF70377  ; XREF OUT: 0xFFF70377:sub_FFF70377
  FFF71683  05F6F7FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71687  0503EDFF          bsr.a   sub_FFF7038A  ; XREF OUT: 0xFFF7038A:sub_FFF7038A
  FFF7168B  6606              mov.l   #0, r6
  FFF7168D  2E10              bra.b   loc_FFF7169D  ; XREF OUT: 0xFFF7169D:loc_FFF7169D
loc_FFF7168F:
  ; XREF IN: 0xFFF716A7(Code_Near_Jump)
  FFF7168F  EF61              mov.l   r6, r1
  FFF71691  053BEDFF          bsr.a   sub_FFF703CC  ; XREF OUT: 0xFFF703CC:sub_FFF703CC
  FFF71695  EF61              mov.l   r6, r1
  FFF71697  05F6F7FF          bsr.a   sub_FFF70E8D  ; XREF OUT: 0xFFF70E8D:sub_FFF70E8D
  FFF7169B  6216              add     #1, r6
loc_FFF7169D:
  ; XREF IN: 0xFFF7168D(Code_Near_Jump)
  FFF7169D  5B66              movu.b  r6, r6
  FFF7169F  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF716A5  4436              cmp     [r3], r6
  FFF716A7  29E8              blt.b   loc_FFF7168F  ; XREF OUT: 0xFFF7168F:loc_FFF7168F
  FFF716A9  3F6601            rtsd    #4, r6-r6
