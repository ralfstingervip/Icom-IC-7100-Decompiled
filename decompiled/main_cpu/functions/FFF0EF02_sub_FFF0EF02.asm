; ============================================================================
; Function: sub_FFF0EF02
; Address:  0xFFF0EF02 - 0xFFF0EF25 (size=35 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0E978 (sub_FFF0E82C) [Code_Near_Call]
;   <- 0xFFF0EA3E (sub_FFF0EA34) [Code_Near_Call]
;   <- 0xFFF0F33E (sub_FFF0F33C) [Code_Near_Call]
;   <- 0xFFF1A276 (sub_FFF1A450) [Code_Near_Call]
;   <- 0xFFF1A452 (sub_FFF1A450) [Code_Near_Call]
;   <- 0xFFF35A9E (sub_FFF359DB) [Code_Near_Call]
; ============================================================================

sub_FFF0EF02:
  ; XREF IN: 0xFFF0E978(Code_Near_Call), 0xFFF0EA3E(Code_Near_Call), 0xFFF0F33E(Code_Near_Call), 0xFFF1A276(Code_Near_Call), 0xFFF1A452(Code_Near_Call), 0xFFF35A9E(Code_Near_Call)
  FFF0EF02  FB42A8360000      mov.l   #byte_36A8, r4  ; XREF OUT: 0x000036A8:byte_36A8
  FFF0EF08  5845              movu.b  [r4], r5
  FFF0EF0A  61D5              cmp     #0Dh, r5
  FFF0EF0C  2015              beq.b   loc_FFF0EF21  ; XREF OUT: 0xFFF0EF21:loc_FFF0EF21
  FFF0EF0E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0EF14  B9C5              movu.w  0Ch[r4], r5
  FFF0EF16  755512            cmp     #12h, r5
  FFF0EF19  10                beq.s   loc_FFF0EF21  ; XREF OUT: 0xFFF0EF21:loc_FFF0EF21
  FFF0EF1A  7541D1            mov.l   #-2Fh, r1
  FFF0EF1D  755514            cmp     #14h, r5
  FFF0EF20  1C                bne.s   loc_FFF0EF24  ; XREF OUT: 0xFFF0EF24:loc_FFF0EF24
loc_FFF0EF21:
  ; XREF IN: 0xFFF0EF0C(Code_Near_Jump), 0xFFF0EF19(Code_Near_Jump)
  FFF0EF21  754112            mov.l   #12h, r1
loc_FFF0EF24:
  ; XREF IN: 0xFFF0EF20(Code_Near_Jump)
  FFF0EF24  02                rts
