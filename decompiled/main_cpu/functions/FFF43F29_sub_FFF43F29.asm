; ============================================================================
; Function: sub_FFF43F29
; Address:  0xFFF43F29 - 0xFFF43F42 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF43F7D (sub_FFF43F71) [Code_Near_Call]
;   <- 0xFFF441B5 (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF441C5 (sub_FFF44187) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4604C (sub_FFF4604C) [Code_Near_Call]
;   -> 0xFFF4490E (sub_FFF4490E) [Code_Near_Call]
;   -> 0xFFF44785 (sub_FFF44785) [Code_Near_Call]
; ============================================================================

sub_FFF43F29:
  ; XREF IN: 0xFFF43F7D(Code_Near_Call), 0xFFF441B5(Code_Near_Call), 0xFFF441C5(Code_Near_Call)
  FFF43F29  7EA6              push.l  r6
  FFF43F2B  05212100          bsr.a   sub_FFF4604C  ; XREF OUT: 0xFFF4604C:sub_FFF4604C
  FFF43F2F  39DF09            bsr.w   sub_FFF4490E  ; XREF OUT: 0xFFF4490E:sub_FFF4490E
  FFF43F32  6606              mov.l   #0, r6
  FFF43F34  6101              cmp     #0, r1
  FFF43F36  14                beq.s   loc_FFF43F3A  ; XREF OUT: 0xFFF43F3A:loc_FFF43F3A
  FFF43F37  6616              mov.l   #1, r6
  FFF43F39  0C                bra.s   loc_FFF43F3D  ; XREF OUT: 0xFFF43F3D:loc_FFF43F3D
loc_FFF43F3A:
  ; XREF IN: 0xFFF43F36(Code_Near_Jump)
  FFF43F3A  394B08            bsr.w   sub_FFF44785  ; XREF OUT: 0xFFF44785:sub_FFF44785
loc_FFF43F3D:
  ; XREF IN: 0xFFF43F39(Code_Near_Jump)
  FFF43F3D  EF61              mov.l   r6, r1
  FFF43F3F  3F6601            rtsd    #4, r6-r6
