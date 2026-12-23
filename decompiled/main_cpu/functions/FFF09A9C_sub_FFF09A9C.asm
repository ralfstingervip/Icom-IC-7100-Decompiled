; ============================================================================
; Function: sub_FFF09A9C
; Address:  0xFFF09A9C - 0xFFF09AB3 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F289 (sub_FFF1F289) [Code_Near_Call]
; ============================================================================

sub_FFF09A9C:
  ; XREF IN: 0xFFF7DA94(Data_Offset)
  FFF09A9C  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09AA2  B0C9              movu.b  3[r4], r1
  FFF09AA4  6625              mov.l   #2, r5
  FFF09AA6  6121              cmp     #2, r1
  FFF09AA8  2A08              bgt.b   loc_FFF09AB0  ; XREF OUT: 0xFFF09AB0:loc_FFF09AB0
  FFF09AAA  05DF5701          bsr.a   sub_FFF1F289  ; XREF OUT: 0xFFF1F289:sub_FFF1F289
  FFF09AAE  6605              mov.l   #0, r5
loc_FFF09AB0:
  ; XREF IN: 0xFFF09AA8(Code_Near_Jump)
  FFF09AB0  EF51              mov.l   r5, r1
  FFF09AB2  02                rts
