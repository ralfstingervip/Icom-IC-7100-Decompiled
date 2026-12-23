; ============================================================================
; Function: sub_FFF44643
; Address:  0xFFF44643 - 0xFFF44688 (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4133D (sub_FFF41339) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF445AF (sub_FFF445AF) [Code_Near_Call]
;   -> 0xFFF0E6D2 (sub_FFF0E6D2) [Code_Near_Call]
;   -> 0xFFF445D2 (sub_FFF445D2) [Code_Near_Call]
;   -> 0xFFF445EC (sub_FFF445EC) [Code_Near_Call]
;   -> 0xFFF445C9 (sub_FFF445C9) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF686FE (sub_FFF686FE) [Code_Near_Jump]
;   -> 0xFFF4463C (sub_FFF4463C) [Code_Near_Jump]
; ============================================================================

sub_FFF44643:
  ; XREF IN: 0xFFF4133D(Code_Near_Call)
  FFF44643  396CFF            bsr.w   sub_FFF445AF  ; XREF OUT: 0xFFF445AF:sub_FFF445AF
  FFF44646  6101              cmp     #0, r1
  FFF44648  203F              beq.b   loc_FFF44687  ; XREF OUT: 0xFFF44687:loc_FFF44687
  FFF4464A  0588A0FC          bsr.a   sub_FFF0E6D2  ; XREF OUT: 0xFFF0E6D2:sub_FFF0E6D2
  FFF4464E  6101              cmp     #0, r1
  FFF44650  2135              bne.b   loc_FFF44685  ; XREF OUT: 0xFFF44685:loc_FFF44685
  FFF44652  6611              mov.l   #1, r1
  FFF44654  FB42BEDB0000      mov.l   #byte_DBBE, r4  ; XREF OUT: 0x0000DBBE:byte_DBBE
  FFF4465A  C341              mov.b   r1, [r4]
  FFF4465C  3976FF            bsr.w   sub_FFF445D2  ; XREF OUT: 0xFFF445D2:sub_FFF445D2
  FFF4465F  6611              mov.l   #1, r1
  FFF44661  398BFF            bsr.w   sub_FFF445EC  ; XREF OUT: 0xFFF445EC:sub_FFF445EC
  FFF44664  3965FF            bsr.w   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
  FFF44667  058F4202          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF4466B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF44671  594589            movu.b  89h[r4], r5
  FFF44674  6125              cmp     #2, r5
  FFF44676  2111              bne.b   loc_FFF44687  ; XREF OUT: 0xFFF44687:loc_FFF44687
  FFF44678  FB42CAE90000      mov.l   #byte_E9CA, r4  ; XREF OUT: 0x0000E9CA:byte_E9CA
  FFF4467E  F84400            mov.b   #0, [r4]
  FFF44681  047D4002          bra.a   sub_FFF686FE  ; XREF OUT: 0xFFF686FE:sub_FFF686FE
loc_FFF44685:
  ; XREF IN: 0xFFF44650(Code_Near_Jump)
  FFF44685  2EB7              bra.b   sub_FFF4463C  ; XREF OUT: 0xFFF4463C:sub_FFF4463C
loc_FFF44687:
  ; XREF IN: 0xFFF44648(Code_Near_Jump), 0xFFF44676(Code_Near_Jump)
  FFF44687  02                rts
