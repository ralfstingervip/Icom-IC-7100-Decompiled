; ============================================================================
; Function: sub_FFF6891B
; Address:  0xFFF6891B - 0xFFF68949 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF372AE (sub_FFF372A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
; ============================================================================

sub_FFF6891B:
  ; XREF IN: 0xFFF372AE(Code_Near_Call)
  FFF6891B  FB42481C0100      mov.l   #byte_11C48, r4  ; XREF OUT: 0x00011C48:byte_11C48
  FFF68921  5845              movu.b  [r4], r5
  FFF68923  6105              cmp     #0, r5
  FFF68925  2023              beq.b   loc_FFF68948  ; XREF OUT: 0xFFF68948:loc_FFF68948
  FFF68927  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF6892D  5845              movu.b  [r4], r5
  FFF6892F  6105              cmp     #0, r5
  FFF68931  200C              beq.b   loc_FFF6893D  ; XREF OUT: 0xFFF6893D:loc_FFF6893D
  FFF68933  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF68939  F84400            mov.b   #0, [r4]
  FFF6893C  0C                bra.s   loc_FFF68940  ; XREF OUT: 0xFFF68940:loc_FFF68940
loc_FFF6893D:
  ; XREF IN: 0xFFF68931(Code_Near_Jump)
  FFF6893D  39B9FF            bsr.w   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
loc_FFF68940:
  ; XREF IN: 0xFFF6893C(Code_Near_Jump)
  FFF68940  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68946  F054              bset    #4, [r5].b
loc_FFF68948:
  ; XREF IN: 0xFFF68925(Code_Near_Jump)
  FFF68948  02                rts
