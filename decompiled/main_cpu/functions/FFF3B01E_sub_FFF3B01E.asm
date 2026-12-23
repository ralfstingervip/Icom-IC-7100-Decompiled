; ============================================================================
; Function: sub_FFF3B01E
; Address:  0xFFF3B01E - 0xFFF3B030 (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1A89B (sub_FFF1A89B) [Code_Near_Jump]
; ============================================================================

sub_FFF3B01E:
  ; XREF IN: 0xFFF86088(Data_Offset), 0xFFF860A0(Data_Offset)
  FFF3B01E  FB42AE360000      mov.l   #byte_36AE, r4  ; XREF OUT: 0x000036AE:byte_36AE
  FFF3B024  5C45              movu.w  [r4], r5
  FFF3B026  6115              cmp     #1, r5
  FFF3B028  1F                bne.s   loc_FFF3B02F  ; XREF OUT: 0xFFF3B02F:loc_FFF3B02F
  FFF3B029  6611              mov.l   #1, r1
  FFF3B02B  0470F8FD          bra.a   sub_FFF1A89B  ; XREF OUT: 0xFFF1A89B:sub_FFF1A89B
loc_FFF3B02F:
  ; XREF IN: 0xFFF3B028(Code_Near_Jump)
  FFF3B02F  02                rts
