; ============================================================================
; Function: sub_FFF3F656
; Address:  0xFFF3F656 - 0xFFF3F686 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26AE5 (sub_FFF26A6F) [Code_Near_Call]
; ============================================================================

sub_FFF3F656:
  ; XREF IN: 0xFFF26AE5(Code_Near_Call)
  FFF3F656  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F65C  6604              mov.l   #0, r4
  FFF3F65E  F456              btst    #6, [r5].b
  FFF3F660  13                beq.s   loc_FFF3F663  ; XREF OUT: 0xFFF3F663:loc_FFF3F663
  FFF3F661  6634              mov.l   #3, r4
loc_FFF3F663:
  ; XREF IN: 0xFFF3F660(Code_Near_Jump)
  FFF3F663  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F669  F457              btst    #7, [r5].b
  FFF3F66B  14                beq.s   loc_FFF3F66F  ; XREF OUT: 0xFFF3F66F:loc_FFF3F66F
  FFF3F66C  6224              add     #2, r4
  FFF3F66E  0E                bra.s   loc_FFF3F674  ; XREF OUT: 0xFFF3F674:loc_FFF3F674
loc_FFF3F66F:
  ; XREF IN: 0xFFF3F66B(Code_Near_Jump)
  FFF3F66F  F456              btst    #6, [r5].b
  FFF3F671  13                beq.s   loc_FFF3F674  ; XREF OUT: 0xFFF3F674:loc_FFF3F674
  FFF3F672  6214              add     #1, r4
loc_FFF3F674:
  ; XREF IN: 0xFFF3F66E(Code_Near_Jump), 0xFFF3F671(Code_Near_Jump)
  FFF3F674  5B45              movu.b  r4, r5
  FFF3F676  6335              mul     #3, r5
  FFF3F678  5B11              movu.b  r1, r1
  FFF3F67A  FB32C1CBF9FF      mov.l   #unk_FFF9CBC1, r3  ; XREF OUT: 0xFFF9CBC1:unk_FFF9CBC1
  FFF3F680  4B15              add     r1, r5
  FFF3F682  FEC531            movu.b  [r5, r3], r1
  FFF3F685  02                rts
