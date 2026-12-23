; ============================================================================
; Function: sub_FFF67ADB
; Address:  0xFFF67ADB - 0xFFF67AF3 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67B3F (sub_FFF67AF3) [Code_Near_Call]
; ============================================================================

sub_FFF67ADB:
  ; XREF IN: 0xFFF67B3F(Code_Near_Call)
  FFF67ADB  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67AE1  5845              movu.b  [r4], r5
  FFF67AE3  6105              cmp     #0, r5
  FFF67AE5  200D              beq.b   loc_FFF67AF2  ; XREF OUT: 0xFFF67AF2:loc_FFF67AF2
  FFF67AE7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67AED  F056              bset    #6, [r5].b
  FFF67AEF  F84400            mov.b   #0, [r4]
loc_FFF67AF2:
  ; XREF IN: 0xFFF67AE5(Code_Near_Jump)
  FFF67AF2  02                rts
