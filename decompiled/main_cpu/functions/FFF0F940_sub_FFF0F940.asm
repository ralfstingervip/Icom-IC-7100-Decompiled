; ============================================================================
; Function: sub_FFF0F940
; Address:  0xFFF0F940 - 0xFFF0F95F (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F918 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF0FAA1 (sub_FFF0FA8C) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF0FB52 (sub_FFF0FB52) [Code_Near_Call]
;   -> 0xFFF0F95F (sub_FFF0F95F) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
; ============================================================================

sub_FFF0F940:
  ; XREF IN: 0xFFF0F918(Code_Near_Call), 0xFFF0FAA1(Code_Near_Jump)
  FFF0F940  7EA6              push.l  r6
  FFF0F942  5B16              movu.b  r1, r6
  FFF0F944  6601              mov.l   #0, r1
  FFF0F946  390C02            bsr.w   sub_FFF0FB52  ; XREF OUT: 0xFFF0FB52:sub_FFF0FB52
  FFF0F949  EF61              mov.l   r6, r1
  FFF0F94B  391400            bsr.w   sub_FFF0F95F  ; XREF OUT: 0xFFF0F95F:sub_FFF0F95F
  FFF0F94E  0576F502          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF0F952  755617            cmp     #17h, r6
  FFF0F955  2807              bge.b   loc_FFF0F95C  ; XREF OUT: 0xFFF0F95C:loc_FFF0F95C
  FFF0F957  6611              mov.l   #1, r1
  FFF0F959  39F901            bsr.w   sub_FFF0FB52  ; XREF OUT: 0xFFF0FB52:sub_FFF0FB52
loc_FFF0F95C:
  ; XREF IN: 0xFFF0F955(Code_Near_Jump)
  FFF0F95C  3F6601            rtsd    #4, r6-r6
