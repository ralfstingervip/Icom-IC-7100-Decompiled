; ============================================================================
; Function: sub_FFF21170
; Address:  0xFFF21170 - 0xFFF211A1 (size=49 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21170:
  ; XREF IN: 0xFFF7F28C(Data_Offset)
  FFF21170  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF21176  B645              movu.b  18h[r4], r5
  FFF21178  6105              cmp     #0, r5
  FFF2117A  2110              bne.b   loc_FFF2118A  ; XREF OUT: 0xFFF2118A:loc_FFF2118A
  FFF2117C  FB22C611F2FF      mov.l   #sub_FFF211C6, r2  ; XREF OUT: 0xFFF211C6:sub_FFF211C6
  FFF21182  FB129710F2FF      mov.l   #sub_FFF21097, r1  ; XREF OUT: 0xFFF21097:sub_FFF21097
  FFF21188  2E0E              bra.b   loc_FFF21196  ; XREF OUT: 0xFFF21196:loc_FFF21196
loc_FFF2118A:
  ; XREF IN: 0xFFF2117A(Code_Near_Jump)
  FFF2118A  FB22C110F2FF      mov.l   #sub_FFF210C1, r2  ; XREF OUT: 0xFFF210C1:sub_FFF210C1
  FFF21190  FB12A111F2FF      mov.l   #sub_FFF211A1, r1  ; XREF OUT: 0xFFF211A1:sub_FFF211A1
loc_FFF21196:
  ; XREF IN: 0xFFF21188(Code_Near_Jump)
  FFF21196  6604              mov.l   #0, r4
  FFF21198  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2119B  39B5DA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2119E  6611              mov.l   #1, r1
  FFF211A0  02                rts
