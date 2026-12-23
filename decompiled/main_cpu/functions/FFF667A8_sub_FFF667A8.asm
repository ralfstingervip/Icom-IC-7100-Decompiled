; ============================================================================
; Function: sub_FFF667A8
; Address:  0xFFF667A8 - 0xFFF667B6 (size=14 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF65A8F (sub_FFF659E9) [Code_Near_Call]
;   <- 0xFFF67408 (sub_FFF67380) [Code_Near_Call]
;   <- 0xFFF674E4 (sub_FFF67380) [Code_Near_Call]
;   <- 0xFFF67527 (sub_FFF67380) [Code_Near_Call]
; ============================================================================

sub_FFF667A8:
  ; XREF IN: 0xFFF65A8F(Code_Near_Call), 0xFFF67408(Code_Near_Call), 0xFFF674E4(Code_Near_Call), 0xFFF67527(Code_Near_Call)
  FFF667A8  FB12F0200000      mov.l   #byte_20F0, r1  ; XREF OUT: 0x000020F0:byte_20F0
  FFF667AE  66A3              mov.l   #0Ah, r3
  FFF667B0  7542FF            mov.l   #-1, r2
  FFF667B3  7F88              sstr.b
  FFF667B5  02                rts
