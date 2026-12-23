; ============================================================================
; Function: sub_FFF4FEBC
; Address:  0xFFF4FEBC - 0xFFF4FED7 (size=27 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF50192 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF501C0 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5027E (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50337 (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF4FEBC:
  ; XREF IN: 0xFFF50192(Code_Near_Call), 0xFFF501C0(Code_Near_Call), 0xFFF5027E(Code_Near_Call), 0xFFF50337(Code_Near_Call)
  FFF4FEBC  FB4220C30000      mov.l   #byte_C320, r4  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FEC2  5845              movu.b  [r4], r5
  FFF4FEC4  6601              mov.l   #0, r1
  FFF4FEC6  6105              cmp     #0, r5
  FFF4FEC8  210E              bne.b   loc_FFF4FED6  ; XREF OUT: 0xFFF4FED6:loc_FFF4FED6
  FFF4FECA  B04D              movu.b  1[r4], r5
  FFF4FECC  6135              cmp     #3, r5
  FFF4FECE  18                bne.s   loc_FFF4FED6  ; XREF OUT: 0xFFF4FED6:loc_FFF4FED6
  FFF4FECF  B0C5              movu.b  2[r4], r5
  FFF4FED1  6115              cmp     #1, r5
  FFF4FED3  1B                bne.s   loc_FFF4FED6  ; XREF OUT: 0xFFF4FED6:loc_FFF4FED6
  FFF4FED4  6611              mov.l   #1, r1
loc_FFF4FED6:
  ; XREF IN: 0xFFF4FEC8(Code_Near_Jump), 0xFFF4FECE(Code_Near_Jump), 0xFFF4FED3(Code_Near_Jump)
  FFF4FED6  02                rts
