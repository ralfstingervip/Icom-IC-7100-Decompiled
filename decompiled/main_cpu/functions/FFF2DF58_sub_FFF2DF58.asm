; ============================================================================
; Function: sub_FFF2DF58
; Address:  0xFFF2DF58 - 0xFFF2DF83 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09108 (sub_FFF08DD6) [Code_Near_Call]
; ============================================================================

sub_FFF2DF58:
  ; XREF IN: 0xFFF09108(Code_Near_Call)
  FFF2DF58  6602              mov.l   #0, r2
  FFF2DF5A  FB42DAC9F8FF      mov.l   #unk_FFF8C9DA, r4  ; XREF OUT: 0xFFF8C9DA:unk_FFF8C9DA
  FFF2DF60  5B11              movu.b  r1, r1
  FFF2DF62  754312            mov.l   #12h, r3
loc_FFF2DF65:
  ; XREF IN: 0xFFF2DF7E(Code_Near_Jump)
  FFF2DF65  454104            cmp     4[r4], r1
  FFF2DF68  2112              bne.b   loc_FFF2DF7A  ; XREF OUT: 0xFFF2DF7A:loc_FFF2DF7A
  FFF2DF6A  B84D              movu.w  2[r4], r5
  FFF2DF6C  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2DF72  06C53505          cmp     0Ah[r3].uw, r5
  FFF2DF76  1A                bne.s   loc_FFF2DF80  ; XREF OUT: 0xFFF2DF80:loc_FFF2DF80
  FFF2DF77  6612              mov.l   #1, r2
  FFF2DF79  0F                bra.s   loc_FFF2DF80  ; XREF OUT: 0xFFF2DF80:loc_FFF2DF80
loc_FFF2DF7A:
  ; XREF IN: 0xFFF2DF68(Code_Near_Jump)
  FFF2DF7A  6264              add     #6, r4
  FFF2DF7C  6013              sub     #1, r3
  FFF2DF7E  21E7              bne.b   loc_FFF2DF65  ; XREF OUT: 0xFFF2DF65:loc_FFF2DF65
loc_FFF2DF80:
  ; XREF IN: 0xFFF2DF76(Code_Near_Jump), 0xFFF2DF79(Code_Near_Jump)
  FFF2DF80  EF21              mov.l   r2, r1
  FFF2DF82  02                rts
