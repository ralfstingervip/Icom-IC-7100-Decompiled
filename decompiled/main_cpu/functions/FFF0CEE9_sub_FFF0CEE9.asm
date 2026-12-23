; ============================================================================
; Function: sub_FFF0CEE9
; Address:  0xFFF0CEE9 - 0xFFF0CF1E (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0CF20 (sub_FFF0CD6B) [Code_Near_Call]
;   <- 0xFFF0D8BC (sub_FFF0D89D) [Code_Near_Call]
; ============================================================================

sub_FFF0CEE9:
  ; XREF IN: 0xFFF0CF20(Code_Near_Call), 0xFFF0D8BC(Code_Near_Call)
  FFF0CEE9  FB2274030000      mov.l   #byte_374, r2  ; XREF OUT: 0x00000374:byte_374
  FFF0CEEF  A82B              mov.l   4[r2], r3
  FFF0CEF1  A83D              mov.l   4[r3], r5
  FFF0CEF3  06852502          cmp     8[r2].l, r5
  FFF0CEF7  220B              bgeu.b  loc_FFF0CF02  ; XREF OUT: 0xFFF0CF02:loc_FFF0CF02
  FFF0CEF9  6283              add     #8, r3
  FFF0CEFB  A02B              mov.l   r3, 4[r2]
  FFF0CEFD  E43202            mov.l   [r3], 8[r2]
  FFF0CF00  A83D              mov.l   4[r3], r5
loc_FFF0CF02:
  ; XREF IN: 0xFFF0CEF7(Code_Near_Jump)
  FFF0CF02  068435            cmp     [r3].l, r5
  FFF0CF05  2315              bltu.b  loc_FFF0CF1A  ; XREF OUT: 0xFFF0CF1A:loc_FFF0CF1A
  FFF0CF07  B325              movu.b  0Ch[r2], r5
  FFF0CF09  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF0CF0F  6215              add     #1, r5
  FFF0CF11  8325              mov.b   r5, 0Ch[r2]
  FFF0CF13  5C45              movu.w  [r4], r5
  FFF0CF15  6215              add     #1, r5
  FFF0CF17  D345              mov.w   r5, [r4]
  FFF0CF19  02                rts
loc_FFF0CF1A:
  ; XREF IN: 0xFFF0CF05(Code_Near_Jump)
  FFF0CF1A  3C2EE5            mov.b   #-1Bh, 0Eh[r2]
  FFF0CF1D  02                rts
