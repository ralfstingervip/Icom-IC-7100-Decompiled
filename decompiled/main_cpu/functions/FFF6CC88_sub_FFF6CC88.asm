; ============================================================================
; Function: sub_FFF6CC88
; Address:  0xFFF6CC88 - 0xFFF6CC97 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FB9C (sub_FFF6FB92) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9D0D3: '</font>\r\n</body>\r\n</html>\r\n'
; ============================================================================

sub_FFF6CC88:
  ; XREF IN: 0xFFF6FB9C(Code_Near_Call)
  FFF6CC88  FB22D3D0F9FF      mov.l   #aFontBodyHtml, r2; "</font>\r\n</body>\r\n</html>\r\n"  ; XREF OUT: 0xFFF9D0D3:aFontBodyHtml
  FFF6CC8E  75431B            mov.l   #1Bh, r3
  FFF6CC91  7F8F              smovf
  FFF6CC93  75411B            mov.l   #1Bh, r1
  FFF6CC96  02                rts
