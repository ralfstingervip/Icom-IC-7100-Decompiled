; ============================================================================
; Function: sub_FFF317E5
; Address:  0xFFF317E5 - 0xFFF31812 (size=45 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF4C749 (sub_FFF4C749) [Code_Near_Call]
;   -> 0xFFF4C857 (sub_FFF4C857) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
; ============================================================================

sub_FFF317E5:
  ; XREF IN: 0xFFF81B7C(Data_Offset)
  FFF317E5  7EA6              push.l  r6
  FFF317E7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF317ED  B94D              movu.w  0Ah[r4], r5
  FFF317EF  7156DB            add     #-25h, r5, r6
  FFF317F2  0557AF01          bsr.a   sub_FFF4C749  ; XREF OUT: 0xFFF4C749:sub_FFF4C749
  FFF317F6  6101              cmp     #0, r1
  FFF317F8  210C              bne.b   loc_FFF31804  ; XREF OUT: 0xFFF31804:loc_FFF31804
  FFF317FA  055DB001          bsr.a   sub_FFF4C857  ; XREF OUT: 0xFFF4C857:sub_FFF4C857
  FFF317FE  39C5CE            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF31801  3F6601            rtsd    #4, r6-r6
loc_FFF31804:
  ; XREF IN: 0xFFF317F8(Code_Near_Jump)
  FFF31804  5B62              movu.b  r6, r2
  FFF31806  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF3180C  39ABCE            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF3180F  3F6601            rtsd    #4, r6-r6
