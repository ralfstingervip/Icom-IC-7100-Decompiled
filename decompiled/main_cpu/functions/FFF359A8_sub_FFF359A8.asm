; ============================================================================
; Function: sub_FFF359A8
; Address:  0xFFF359A8 - 0xFFF359D1 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF049C0 (sub_FFF04829) [Code_Near_Call]
;   <- 0xFFF1EEAE (sub_FFF1EE9A) [Code_Near_Call]
; ============================================================================

sub_FFF359A8:
  ; XREF IN: 0xFFF049C0(Code_Near_Call), 0xFFF1EEAE(Code_Near_Call)
  FFF359A8  FB32B0C20000      mov.l   #byte_C2B0, r3  ; XREF OUT: 0x0000C2B0:byte_C2B0
  FFF359AE  5B11              movu.b  r1, r1
  FFF359B0  4431              cmp     [r3], r1
  FFF359B2  201E              beq.b   loc_FFF359D0  ; XREF OUT: 0xFFF359D0:loc_FFF359D0
  FFF359B4  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF359BA  C331              mov.b   r1, [r3]
  FFF359BC  F456              btst    #6, [r5].b
  FFF359BE  1A                bne.s   loc_FFF359C8  ; XREF OUT: 0xFFF359C8:loc_FFF359C8
  FFF359BF  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF359C5  3C4200            mov.b   #0, 2[r4]
loc_FFF359C8:
  ; XREF IN: 0xFFF359BE(Code_Near_Jump)
  FFF359C8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF359CE  F054              bset    #4, [r5].b
loc_FFF359D0:
  ; XREF IN: 0xFFF359B2(Code_Near_Jump)
  FFF359D0  02                rts
