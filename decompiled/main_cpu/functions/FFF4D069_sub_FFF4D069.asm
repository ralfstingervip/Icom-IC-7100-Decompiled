; ============================================================================
; Function: sub_FFF4D069
; Address:  0xFFF4D069 - 0xFFF4D0A0 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34467 (sub_FFF34425) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF4D3C2 (sub_FFF4D3C2) [Code_Near_Call]
;   -> 0xFFF4D0D7 (sub_FFF4D0D7) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4D0E1 (sub_FFF4D0E1) [Code_Near_Call]
;   -> 0xFFF4D119 (sub_FFF4D119) [Code_Near_Call]
;   -> 0xFFF4D1E1 (sub_FFF4D1E1) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
; ============================================================================

sub_FFF4D069:
  ; XREF IN: 0xFFF34467(Code_Near_Call)
  FFF4D069  7EA6              push.l  r6
  FFF4D06B  5B11              movu.b  r1, r1
  FFF4D06D  395503            bsr.w   sub_FFF4D3C2  ; XREF OUT: 0xFFF4D3C2:sub_FFF4D3C2
  FFF4D070  EF16              mov.l   r1, r6
  FFF4D072  76018403          cmp     #384h, r1
  FFF4D076  2227              bgeu.b  loc_FFF4D09D  ; XREF OUT: 0xFFF4D09D:loc_FFF4D09D
  FFF4D078  6621              mov.l   #2, r1
  FFF4D07A  395D00            bsr.w   sub_FFF4D0D7  ; XREF OUT: 0xFFF4D0D7:sub_FFF4D0D7
  FFF4D07D  EF61              mov.l   r6, r1
  FFF4D07F  05D4BE00          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF4D083  395E00            bsr.w   sub_FFF4D0E1  ; XREF OUT: 0xFFF4D0E1:sub_FFF4D0E1
  FFF4D086  EF61              mov.l   r6, r1
  FFF4D088  399100            bsr.w   sub_FFF4D119  ; XREF OUT: 0xFFF4D119:sub_FFF4D119
  FFF4D08B  395601            bsr.w   sub_FFF4D1E1  ; XREF OUT: 0xFFF4D1E1:sub_FFF4D1E1
  FFF4D08E  399C07            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4D091  05301FFF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF4D095  05D69101          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF4D099  05DA2002          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
loc_FFF4D09D:
  ; XREF IN: 0xFFF4D076(Code_Near_Jump)
  FFF4D09D  3F6601            rtsd    #4, r6-r6
