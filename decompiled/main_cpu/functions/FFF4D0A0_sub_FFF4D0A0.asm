; ============================================================================
; Function: sub_FFF4D0A0
; Address:  0xFFF4D0A0 - 0xFFF4D0D3 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF347AB (sub_FFF34799) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4D196 (sub_FFF4D196) [Code_Near_Call]
;   -> 0xFFF4D1DB (sub_FFF4D1DB) [Code_Near_Call]
;   -> 0xFFF4D0D7 (sub_FFF4D0D7) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4D0E1 (sub_FFF4D0E1) [Code_Near_Call]
;   -> 0xFFF4D119 (sub_FFF4D119) [Code_Near_Call]
;   -> 0xFFF4D1E1 (sub_FFF4D1E1) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Jump]
; ============================================================================

sub_FFF4D0A0:
  ; XREF IN: 0xFFF347AB(Code_Near_Call)
  FFF4D0A0  7EA6              push.l  r6
  FFF4D0A2  5B11              movu.b  r1, r1
  FFF4D0A4  39F200            bsr.w   sub_FFF4D196  ; XREF OUT: 0xFFF4D196:sub_FFF4D196
  FFF4D0A7  393401            bsr.w   sub_FFF4D1DB  ; XREF OUT: 0xFFF4D1DB:sub_FFF4D1DB
  FFF4D0AA  EF16              mov.l   r1, r6
  FFF4D0AC  6611              mov.l   #1, r1
  FFF4D0AE  392900            bsr.w   sub_FFF4D0D7  ; XREF OUT: 0xFFF4D0D7:sub_FFF4D0D7
  FFF4D0B1  EF61              mov.l   r6, r1
  FFF4D0B3  05A0BE00          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF4D0B7  392A00            bsr.w   sub_FFF4D0E1  ; XREF OUT: 0xFFF4D0E1:sub_FFF4D0E1
  FFF4D0BA  EF61              mov.l   r6, r1
  FFF4D0BC  395D00            bsr.w   sub_FFF4D119  ; XREF OUT: 0xFFF4D119:sub_FFF4D119
  FFF4D0BF  392201            bsr.w   sub_FFF4D1E1  ; XREF OUT: 0xFFF4D1E1:sub_FFF4D1E1
  FFF4D0C2  396807            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4D0C5  05FC1EFF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF4D0C9  05A29101          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF4D0CD  7EB6              pop     r6
  FFF4D0CF  04A42002          bra.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
