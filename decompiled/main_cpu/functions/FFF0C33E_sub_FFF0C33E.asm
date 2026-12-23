; ============================================================================
; Function: sub_FFF0C33E
; Address:  0xFFF0C33E - 0xFFF0C382 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C7A9 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0DF19 (sub_FFF0C94B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0D4F9 (sub_FFF0D4F9) [Code_Near_Call]
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF0D598 (sub_FFF0D598) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF0CA3F (sub_FFF0CA3F) [Code_Near_Call]
; ============================================================================

sub_FFF0C33E:
  ; XREF IN: 0xFFF0C7A9(Code_Near_Call), 0xFFF0DF19(Code_Near_Call)
  FFF0C33E  7EA6              push.l  r6
  FFF0C340  5B16              movu.b  r1, r6
  FFF0C342  EF61              mov.l   r6, r1
  FFF0C344  39B511            bsr.w   sub_FFF0D4F9  ; XREF OUT: 0xFFF0D4F9:sub_FFF0D4F9
  FFF0C347  6101              cmp     #0, r1
  FFF0C349  2031              beq.b   loc_FFF0C37A  ; XREF OUT: 0xFFF0C37A:loc_FFF0C37A
  FFF0C34B  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C351  6111              cmp     #1, r1
  FFF0C353  FCE55012          bmeq    #1, 12h[r5].b
  FFF0C357  6641              mov.l   #4, r1
  FFF0C359  F15011            bset    #0, 11h[r5].b
  FFF0C35C  F15F12            bclr    #7, 12h[r5].b
  FFF0C35F  3927FE            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0C362  393612            bsr.w   sub_FFF0D598  ; XREF OUT: 0xFFF0D598:sub_FFF0D598
  FFF0C365  6106              cmp     #0, r6
  FFF0C367  10                beq.s   loc_FFF0C36F  ; XREF OUT: 0xFFF0C36F:loc_FFF0C36F
  FFF0C368  754111            mov.l   #11h, r1
  FFF0C36B  056598FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0C36F:
  ; XREF IN: 0xFFF0C367(Code_Near_Jump)
  FFF0C36F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0C375  F054              bset    #4, [r5].b
  FFF0C377  3F6601            rtsd    #4, r6-r6
loc_FFF0C37A:
  ; XREF IN: 0xFFF0C349(Code_Near_Jump)
  FFF0C37A  EF61              mov.l   r6, r1
  FFF0C37C  39C306            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
  FFF0C37F  3F6601            rtsd    #4, r6-r6
