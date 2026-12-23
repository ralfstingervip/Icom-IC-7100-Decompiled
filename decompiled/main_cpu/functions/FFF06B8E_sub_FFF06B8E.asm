; ============================================================================
; Function: sub_FFF06B8E
; Address:  0xFFF06B8E - 0xFFF06BB6 (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF075D9 (sub_FFF075B0) [Code_Near_Call]
;   <- 0xFFF222EC (sub_FFF222C8) [Code_Near_Call]
;   <- 0xFFF3FCA8 (sub_FFF0D4AC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B28 (sub_FFF29B28) [Code_Near_Call]
; ============================================================================

sub_FFF06B8E:
  ; XREF IN: 0xFFF075D9(Code_Near_Call), 0xFFF222EC(Code_Near_Call), 0xFFF3FCA8(Code_Near_Call)
  FFF06B8E  7EA6              push.l  r6
  FFF06B90  5B11              movu.b  r1, r1
  FFF06B92  6606              mov.l   #0, r6
  FFF06B94  6191              cmp     #9, r1
  FFF06B96  2010              beq.b   loc_FFF06BA6  ; XREF OUT: 0xFFF06BA6:loc_FFF06BA6
  FFF06B98  61C1              cmp     #0Ch, r1
  FFF06B9A  2117              bne.b   loc_FFF06BB1  ; XREF OUT: 0xFFF06BB1:loc_FFF06BB1
  FFF06B9C  058C2F02          bsr.a   sub_FFF29B28  ; XREF OUT: 0xFFF29B28:sub_FFF29B28
  FFF06BA0  6101              cmp     #0, r1
  FFF06BA2  210D              bne.b   loc_FFF06BAF  ; XREF OUT: 0xFFF06BAF:loc_FFF06BAF
  FFF06BA4  2E0D              bra.b   loc_FFF06BB1  ; XREF OUT: 0xFFF06BB1:loc_FFF06BB1
loc_FFF06BA6:
  ; XREF IN: 0xFFF06B96(Code_Near_Jump)
  FFF06BA6  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF06BAC  F457              btst    #7, [r5].b
  FFF06BAE  1B                bne.s   loc_FFF06BB1  ; XREF OUT: 0xFFF06BB1:loc_FFF06BB1
loc_FFF06BAF:
  ; XREF IN: 0xFFF06BA2(Code_Near_Jump)
  FFF06BAF  6616              mov.l   #1, r6
loc_FFF06BB1:
  ; XREF IN: 0xFFF06B9A(Code_Near_Jump), 0xFFF06BA4(Code_Near_Jump), 0xFFF06BAE(Code_Near_Jump)
  FFF06BB1  EF61              mov.l   r6, r1
  FFF06BB3  3F6601            rtsd    #4, r6-r6
