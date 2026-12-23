; ============================================================================
; Function: sub_FFF36356
; Address:  0xFFF36356 - 0xFFF36371 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7E8 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF36356:
  ; XREF IN: 0xFFF1B7E8(Code_Near_Call)
  FFF36356  7EA6              push.l  r6
  FFF36358  6606              mov.l   #0, r6
loc_FFF3635A:
  ; XREF IN: 0xFFF3636C(Code_Near_Jump)
  FFF3635A  6186              cmp     #8, r6
  FFF3635C  1D                bne.s   loc_FFF36361  ; XREF OUT: 0xFFF36361:loc_FFF36361
  FFF3635D  7542FF            mov.l   #-1, r2
  FFF36360  0B                bra.s   loc_FFF36363  ; XREF OUT: 0xFFF36363:loc_FFF36363
loc_FFF36361:
  ; XREF IN: 0xFFF3635C(Code_Near_Jump)
  FFF36361  6602              mov.l   #0, r2
loc_FFF36363:
  ; XREF IN: 0xFFF36360(Code_Near_Jump)
  FFF36363  EF61              mov.l   r6, r1
  FFF36365  6216              add     #1, r6
  FFF36367  393C02            bsr.w   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
  FFF3636A  61C6              cmp     #0Ch, r6
  FFF3636C  29EE              blt.b   loc_FFF3635A  ; XREF OUT: 0xFFF3635A:loc_FFF3635A
  FFF3636E  3F6601            rtsd    #4, r6-r6
