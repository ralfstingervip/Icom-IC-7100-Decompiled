; ============================================================================
; Function: sub_FFF10EEE
; Address:  0xFFF10EEE - 0xFFF10F04 (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF110E6 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11F97 (sub_FFF11F21) [Code_Near_Call]
;   <- 0xFFF3BF2B (sub_FFF3BEEE) [Code_Near_Call]
; ============================================================================

sub_FFF10EEE:
  ; XREF IN: 0xFFF110E6(Code_Near_Call), 0xFFF11F97(Code_Near_Call), 0xFFF3BF2B(Code_Near_Call)
  FFF10EEE  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10EF4  5845              movu.b  [r4], r5
  FFF10EF6  6105              cmp     #0, r5
  FFF10EF8  16                beq.s   loc_FFF10EFE  ; XREF OUT: 0xFFF10EFE:loc_FFF10EFE
  FFF10EF9  B84D              movu.w  2[r4], r5
  FFF10EFB  6105              cmp     #0, r5
  FFF10EFD  1C                bne.s   loc_FFF10F01  ; XREF OUT: 0xFFF10F01:loc_FFF10F01
loc_FFF10EFE:
  ; XREF IN: 0xFFF10EF8(Code_Near_Jump)
  FFF10EFE  6601              mov.l   #0, r1
  FFF10F00  02                rts
loc_FFF10F01:
  ; XREF IN: 0xFFF10EFD(Code_Near_Jump)
  FFF10F01  6611              mov.l   #1, r1
  FFF10F03  02                rts
