; ============================================================================
; Function: sub_FFF00EC7
; Address:  0xFFF00EC7 - 0xFFF00EF7 (size=48 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF014A6 (sub_FFF014A6) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF00EC7:
  ; XREF IN: 0xFFF00627(Data_Offset)
  FFF00EC7  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00ECD  5853              movu.b  [r5], r3
  FFF00ECF  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00ED5  7135FF            add     #-1, r3, r5
  FFF00ED8  6C25              shll    #2, r5
  FFF00EDA  4B54              add     r5, r4
  FFF00EDC  E341              mov.l   r1, [r4]
  FFF00EDE  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00EE4  6614              mov.l   #1, r4
  FFF00EE6  FE0354            mov.b   r4, [r3, r5]
  FFF00EE9  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00EEF  05B70500          bsr.a   sub_FFF014A6  ; XREF OUT: 0xFFF014A6:sub_FFF014A6
  FFF00EF3  04D8FAFF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
