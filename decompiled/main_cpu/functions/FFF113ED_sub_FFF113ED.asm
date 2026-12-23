; ============================================================================
; Function: sub_FFF113ED
; Address:  0xFFF113ED - 0xFFF11420 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF122FA (sub_FFF122E3) [Code_Near_Call]
;   <- 0xFFF123CD (sub_FFF123AE) [Code_Near_Call]
; ============================================================================

sub_FFF113ED:
  ; XREF IN: 0xFFF122FA(Code_Near_Call), 0xFFF123CD(Code_Near_Call)
  FFF113ED  FB32628D0000      mov.l   #byte_8D62, r3  ; XREF OUT: 0x00008D62:byte_8D62
  FFF113F3  B43D              movu.b  11h[r3], r5
  FFF113F5  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF113FB  6475              and     #7, r5
  FFF113FD  6115              cmp     #1, r5
  FFF113FF  2113              bne.b   loc_FFF11412  ; XREF OUT: 0xFFF11412:loc_FFF11412
  FFF11401  5A457203          movu.b  372h[r4], r5
  FFF11405  4A456403          add     364h[r4], r5
  FFF11409  FD745521          min     #21h, r5 ; '!'
  FFF1140D  715101            add     #1, r5, r1
  FFF11410  2E0D              bra.b   loc_FFF1141D  ; XREF OUT: 0xFFF1141D:loc_FFF1141D
loc_FFF11412:
  ; XREF IN: 0xFFF113FF(Code_Near_Jump)
  FFF11412  6601              mov.l   #0, r1
  FFF11414  6135              cmp     #3, r5
  FFF11416  1F                bne.s   loc_FFF1141D  ; XREF OUT: 0xFFF1141D:loc_FFF1141D
  FFF11417  5A416403          movu.b  364h[r4], r1
  FFF1141B  6211              add     #1, r1
loc_FFF1141D:
  ; XREF IN: 0xFFF11410(Code_Near_Jump), 0xFFF11416(Code_Near_Jump)
  FFF1141D  5B11              movu.b  r1, r1
  FFF1141F  02                rts
