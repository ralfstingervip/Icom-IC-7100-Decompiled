; ============================================================================
; Function: sub_FFF35F54
; Address:  0xFFF35F54 - 0xFFF35F84 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35FC1 (sub_FFF35F84) [Code_Near_Call]
; ============================================================================

sub_FFF35F54:
  ; XREF IN: 0xFFF35FC1(Code_Near_Call)
  FFF35F54  FB32645EF8FF      mov.l   #unk_FFF85E64, r3  ; XREF OUT: 0xFFF85E64:unk_FFF85E64
  FFF35F5A  EF12              mov.l   r1, r2
  FFF35F5C  06853109          cmp     24h[r3].l, r1
  FFF35F60  2306              bltu.b  loc_FFF35F66  ; XREF OUT: 0xFFF35F66:loc_FFF35F66
  FFF35F62  6691              mov.l   #9, r1
  FFF35F64  2E1D              bra.b   loc_FFF35F81  ; XREF OUT: 0xFFF35F81:loc_FFF35F81
loc_FFF35F66:
  ; XREF IN: 0xFFF35F60(Code_Near_Jump)
  FFF35F66  713404            add     #4, r3, r4
  FFF35F69  6601              mov.l   #0, r1
  FFF35F6B  06853204          cmp     10h[r3].l, r2
  FFF35F6F  2307              bltu.b  loc_FFF35F76  ; XREF OUT: 0xFFF35F76:loc_FFF35F76
  FFF35F71  714410            add     #10h, r4, r4
  FFF35F74  6641              mov.l   #4, r1
loc_FFF35F76:
  ; XREF IN: 0xFFF35F6F(Code_Near_Jump), 0xFFF35F7F(Code_Near_Jump)
  FFF35F76  068442            cmp     [r4].l, r2
  FFF35F79  2308              bltu.b  loc_FFF35F81  ; XREF OUT: 0xFFF35F81:loc_FFF35F81
  FFF35F7B  6244              add     #4, r4
  FFF35F7D  6211              add     #1, r1
  FFF35F7F  2EF7              bra.b   loc_FFF35F76  ; XREF OUT: 0xFFF35F76:loc_FFF35F76
loc_FFF35F81:
  ; XREF IN: 0xFFF35F64(Code_Near_Jump), 0xFFF35F79(Code_Near_Jump)
  FFF35F81  5B11              movu.b  r1, r1
  FFF35F83  02                rts
