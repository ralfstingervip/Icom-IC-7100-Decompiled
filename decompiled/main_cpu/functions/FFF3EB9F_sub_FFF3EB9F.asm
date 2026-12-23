; ============================================================================
; Function: sub_FFF3EB9F
; Address:  0xFFF3EB9F - 0xFFF3EBF0 (size=81 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF07C99 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF2183A (sub_FFF2183A) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF3EB83 (sub_FFF3EB83) [Code_Near_Call]
;   -> 0xFFF3EB0E (sub_FFF3EB0E) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF3EB9F:
  ; XREF IN: 0xFFF07C99(Code_Near_Call), 0xFFF2183A(Code_Near_Call)
  FFF3EB9F  7EA6              push.l  r6
  FFF3EBA1  39E2FF            bsr.w   sub_FFF3EB83  ; XREF OUT: 0xFFF3EB83:sub_FFF3EB83
  FFF3EBA4  EF16              mov.l   r1, r6
  FFF3EBA6  6101              cmp     #0, r1
  FFF3EBA8  2143              bne.b   loc_FFF3EBEB  ; XREF OUT: 0xFFF3EBEB:loc_FFF3EBEB
  FFF3EBAA  3964FF            bsr.w   sub_FFF3EB0E  ; XREF OUT: 0xFFF3EB0E:sub_FFF3EB0E
  FFF3EBAD  3987FD            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EBB0  3962FE            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3EBB3  397901            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EBB6  0565D9FF          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF3EBBA  0516EEFF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF3EBBE  052F83FC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF3EBC2  055983FC          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
  FFF3EBC6  053983FC          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
  FFF3EBCA  6611              mov.l   #1, r1
  FFF3EBCC  396F03            bsr.w   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
  FFF3EBCF  059C7602          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF3EBD3  05A00503          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF3EBD7  051F9D02          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF3EBDB  05CE54FD          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF3EBDF  0587D9FF          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF3EBE3  059FD9FF          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF3EBE7  05C1D9FF          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF3EBEB:
  ; XREF IN: 0xFFF3EBA8(Code_Near_Jump)
  FFF3EBEB  EF61              mov.l   r6, r1
  FFF3EBED  3F6601            rtsd    #4, r6-r6
