; ============================================================================
; Function: sub_FFF43730
; Address:  0xFFF43730 - 0xFFF43768 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF438F6 (sub_FFF43863) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF44799 (sub_FFF44799) [Code_Near_Call]
;   -> 0xFFF19602 (sub_FFF19602) [Code_Near_Call]
;   -> 0xFFF34B6D (sub_FFF34B6D) [Code_Near_Call]
;   -> 0xFFF34CA3 (sub_FFF34CA3) [Code_Near_Call]
; ============================================================================

sub_FFF43730:
  ; XREF IN: 0xFFF438F6(Code_Near_Jump)
  FFF43730  05691000          bsr.a   sub_FFF44799  ; XREF OUT: 0xFFF44799:sub_FFF44799
  FFF43734  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF4373A  6605              mov.l   #0, r5
  FFF4373C  F949010101        mov.w   #101h, 2[r4]
  FFF43741  90C5              mov.w   r5, 4[r4]
  FFF43743  FB4200370000      mov.l   #byte_3700, r4  ; XREF OUT: 0x00003700:byte_3700
  FFF43749  66A1              mov.l   #0Ah, r1
  FFF4374B  D345              mov.w   r5, [r4]
  FFF4374D  05B55EFD          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF43751  051C14FF          bsr.a   sub_FFF34B6D  ; XREF OUT: 0xFFF34B6D:sub_FFF34B6D
  FFF43755  054E15FF          bsr.a   sub_FFF34CA3  ; XREF OUT: 0xFFF34CA3:sub_FFF34CA3
  FFF43759  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4375F  5845              movu.b  [r4], r5
  FFF43761  7635E000          or      #0E0h, r5
  FFF43765  C345              mov.b   r5, [r4]
  FFF43767  02                rts
