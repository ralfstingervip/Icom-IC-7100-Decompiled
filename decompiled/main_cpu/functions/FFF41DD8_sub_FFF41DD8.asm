; ============================================================================
; Function: sub_FFF41DD8
; Address:  0xFFF41DD8 - 0xFFF41DFC (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF41A36 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41E0F (sub_FFF41E05) [Code_Near_Call]
; ============================================================================

sub_FFF41DD8:
  ; XREF IN: 0xFFF41A36(Code_Near_Call), 0xFFF41E0F(Code_Near_Call)
  FFF41DD8  FB529C070000      mov.l   #byte_79C, r5  ; XREF OUT: 0x0000079C:byte_79C
  FFF41DDE  6601              mov.l   #0, r1
  FFF41DE0  F55601            btst    #6, 1[r5].b
  FFF41DE3  2018              beq.b   loc_FFF41DFB  ; XREF OUT: 0xFFF41DFB:loc_FFF41DFB
  FFF41DE5  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF41DEB  F454              btst    #4, [r5].b
  FFF41DED  200E              beq.b   loc_FFF41DFB  ; XREF OUT: 0xFFF41DFB:loc_FFF41DFB
  FFF41DEF  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF41DF5  F55303            btst    #3, 3[r5].b
  FFF41DF8  13                beq.s   loc_FFF41DFB  ; XREF OUT: 0xFFF41DFB:loc_FFF41DFB
  FFF41DF9  6611              mov.l   #1, r1
loc_FFF41DFB:
  ; XREF IN: 0xFFF41DE3(Code_Near_Jump), 0xFFF41DED(Code_Near_Jump), 0xFFF41DF8(Code_Near_Jump)
  FFF41DFB  02                rts
