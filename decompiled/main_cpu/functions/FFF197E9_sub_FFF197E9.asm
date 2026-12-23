; ============================================================================
; Function: sub_FFF197E9
; Address:  0xFFF197E9 - 0xFFF19816 (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF03E04 (sub_FFF03DED) [Code_Near_Call]
;   <- 0xFFF1832A (sub_FFF1830A) [Code_Near_Jump]
;   <- 0xFFF3DE70 (sub_FFF3DE64) [Code_Near_Call]
; ============================================================================

sub_FFF197E9:
  ; XREF IN: 0xFFF03E04(Code_Near_Call), 0xFFF1832A(Code_Near_Jump), 0xFFF3DE70(Code_Near_Call)
  FFF197E9  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF197EF  5834              movu.b  [r3], r4
  FFF197F1  FB52DF73F8FF      mov.l   #unk_FFF873DF, r5  ; XREF OUT: 0xFFF873DF:unk_FFF873DF
  FFF197F7  6C44              shll    #4, r4
  FFF197F9  FEC454            movu.b  [r4, r5], r4
  FFF197FC  FB22B4D40000      mov.l   #byte_D4B4, r2  ; XREF OUT: 0x0000D4B4:byte_D4B4
  FFF19802  FEC425            movu.b  [r4, r2], r5
  FFF19805  FB423BAA0000      mov.l   #byte_AA3B, r4  ; XREF OUT: 0x0000AA3B:byte_AA3B
  FFF1980B  C345              mov.b   r5, [r4]
  FFF1980D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF19813  F051              bset    #1, [r5].b
  FFF19815  02                rts
