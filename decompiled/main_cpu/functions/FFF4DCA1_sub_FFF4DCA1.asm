; ============================================================================
; Function: sub_FFF4DCA1
; Address:  0xFFF4DCA1 - 0xFFF4DCB9 (size=24 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF24C1D (sub_FFF24B9F) [Code_Near_Call]
;   <- 0xFFF25C5F (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF25C71 (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF3D58D (sub_FFF3D58B) [Code_Near_Call]
;   <- 0xFFF45EA8 (sub_FFF45E82) [Code_Near_Call]
;   <- 0xFFF4E6D4 (sub_FFF4E6B0) [Code_Near_Call]
;   <- 0xFFF4E776 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E85D (sub_FFF4E85D) [Code_Near_Call]
;   <- 0xFFF4EAAA (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EAB6 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EBC7 (sub_FFF4EBC0) [Code_Near_Call]
; ============================================================================

sub_FFF4DCA1:
  ; XREF IN: 0xFFF24C1D(Code_Near_Call), 0xFFF25C5F(Code_Near_Call), 0xFFF25C71(Code_Near_Call), 0xFFF3D58D(Code_Near_Call), 0xFFF45EA8(Code_Near_Call), 0xFFF4E6D4(Code_Near_Call), 0xFFF4E776(Code_Near_Call), 0xFFF4E85D(Code_Near_Call), ... (+3)
  FFF4DCA1  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4DCA7  7541FF            mov.l   #-1, r1
  FFF4DCAA  F457              btst    #7, [r5].b
  FFF4DCAC  210C              bne.b   loc_FFF4DCB8  ; XREF OUT: 0xFFF4DCB8:loc_FFF4DCB8
  FFF4DCAE  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4DCB4  B049              movu.b  1[r4], r1
  FFF4DCB6  64F1              and     #0Fh, r1
loc_FFF4DCB8:
  ; XREF IN: 0xFFF4DCAC(Code_Near_Jump)
  FFF4DCB8  02                rts
