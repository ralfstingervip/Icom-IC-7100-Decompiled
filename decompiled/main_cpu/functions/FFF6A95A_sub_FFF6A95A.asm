; ============================================================================
; Function: sub_FFF6A95A
; Address:  0xFFF6A95A - 0xFFF6A985 (size=43 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF6A95A:
  ; XREF IN: 0xFFF6ADA0(Data_Offset), 0xFFF6ADF0(Data_Offset)
  FFF6A95A  05F6B8FF          bsr.a   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
  FFF6A95E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6A964  FA44300100        mov.b   #0, 130h[r4]
  FFF6A969  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6A96F  5C45              movu.w  [r4], r5
  FFF6A971  6105              cmp     #0, r5
  FFF6A973  1D                bne.s   loc_FFF6A978  ; XREF OUT: 0xFFF6A978:loc_FFF6A978
  FFF6A974  754173            mov.l   #73h, r1 ; 's'
  FFF6A977  0F                bra.s   loc_FFF6A97E  ; XREF OUT: 0xFFF6A97E:loc_FFF6A97E
loc_FFF6A978:
  ; XREF IN: 0xFFF6A973(Code_Near_Jump)
  FFF6A978  6115              cmp     #1, r5
  FFF6A97A  18                bne.s   loc_FFF6A982  ; XREF OUT: 0xFFF6A982:loc_FFF6A982
  FFF6A97B  754172            mov.l   #72h, r1 ; 'r'
loc_FFF6A97E:
  ; XREF IN: 0xFFF6A977(Code_Near_Jump)
  FFF6A97E  056F17FD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6A982:
  ; XREF IN: 0xFFF6A97A(Code_Near_Jump)
  FFF6A982  6621              mov.l   #2, r1
  FFF6A984  02                rts
