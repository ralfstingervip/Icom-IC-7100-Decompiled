; ============================================================================
; Function: sub_FFF21847
; Address:  0xFFF21847 - 0xFFF21865 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EBF0 (sub_FFF3EBF0) [Code_Near_Call]
; ============================================================================

sub_FFF21847:
  ; XREF IN: 0xFFF217DA(Data_Offset)
  FFF21847  05EDD001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2184B  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF21851  5845              movu.b  [r4], r5
  FFF21853  6105              cmp     #0, r5
  FFF21855  FCD040            sceq.b  [r4]
  FFF21858  0598D301          bsr.a   sub_FFF3EBF0  ; XREF OUT: 0xFFF3EBF0:sub_FFF3EBF0
  FFF2185C  6101              cmp     #0, r1
  FFF2185E  14                beq.s   loc_FFF21862  ; XREF OUT: 0xFFF21862:loc_FFF21862
  FFF2185F  6621              mov.l   #2, r1
  FFF21861  02                rts
loc_FFF21862:
  ; XREF IN: 0xFFF2185E(Code_Near_Jump)
  FFF21862  6631              mov.l   #3, r1
  FFF21864  02                rts
