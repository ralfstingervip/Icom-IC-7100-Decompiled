; ============================================================================
; Function: sub_FFF4BFBF
; Address:  0xFFF4BFBF - 0xFFF4BFFE (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C010 (sub_FFF4BFFE) [Code_Near_Call]
; ============================================================================

sub_FFF4BFBF:
  ; XREF IN: 0xFFF4C010(Code_Near_Call)
  FFF4BFBF  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4BFC5  B94D              movu.w  0Ah[r4], r5
  FFF4BFC7  755583            cmp     #-7Dh, r5
  FFF4BFCA  2022              beq.b   loc_FFF4BFEC  ; XREF OUT: 0xFFF4BFEC:loc_FFF4BFEC
  FFF4BFCC  755586            cmp     #-7Ah, r5
  FFF4BFCF  2012              beq.b   loc_FFF4BFE1  ; XREF OUT: 0xFFF4BFE1:loc_FFF4BFE1
  FFF4BFD1  7555A1            cmp     #-5Fh, r5
  FFF4BFD4  200D              beq.b   loc_FFF4BFE1  ; XREF OUT: 0xFFF4BFE1:loc_FFF4BFE1
  FFF4BFD6  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BFDC  F9449704          mov.b   #4, 97h[r4]
  FFF4BFE0  02                rts
loc_FFF4BFE1:
  ; XREF IN: 0xFFF4BFCF(Code_Near_Jump), 0xFFF4BFD4(Code_Near_Jump)
  FFF4BFE1  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BFE7  F9449705          mov.b   #5, 97h[r4]
  FFF4BFEB  02                rts
loc_FFF4BFEC:
  ; XREF IN: 0xFFF4BFCA(Code_Near_Jump)
  FFF4BFEC  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4BFF2  5C45              movu.w  [r4], r5
  FFF4BFF4  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BFFA  C74597            mov.b   r5, 97h[r4]
  FFF4BFFD  02                rts
