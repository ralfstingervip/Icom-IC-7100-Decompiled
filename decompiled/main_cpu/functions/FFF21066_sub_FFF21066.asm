; ============================================================================
; Function: sub_FFF21066
; Address:  0xFFF21066 - 0xFFF21097 (size=49 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21066:
  ; XREF IN: 0xFFF7F27C(Data_Offset)
  FFF21066  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2106C  B645              movu.b  18h[r4], r5
  FFF2106E  6105              cmp     #0, r5
  FFF21070  2110              bne.b   loc_FFF21080  ; XREF OUT: 0xFFF21080:loc_FFF21080
  FFF21072  FB220110F2FF      mov.l   #sub_FFF21001, r2  ; XREF OUT: 0xFFF21001:sub_FFF21001
  FFF21078  FB129710F2FF      mov.l   #sub_FFF21097, r1  ; XREF OUT: 0xFFF21097:sub_FFF21097
  FFF2107E  2E0E              bra.b   loc_FFF2108C  ; XREF OUT: 0xFFF2108C:loc_FFF2108C
loc_FFF21080:
  ; XREF IN: 0xFFF21070(Code_Near_Jump)
  FFF21080  FB22C110F2FF      mov.l   #sub_FFF210C1, r2  ; XREF OUT: 0xFFF210C1:sub_FFF210C1
  FFF21086  FB12C70FF2FF      mov.l   #sub_FFF20FC7, r1  ; XREF OUT: 0xFFF20FC7:sub_FFF20FC7
loc_FFF2108C:
  ; XREF IN: 0xFFF2107E(Code_Near_Jump)
  FFF2108C  6604              mov.l   #0, r4
  FFF2108E  75437D            mov.l   #7Dh, r3 ; '}'
  FFF21091  39BFDB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF21094  6611              mov.l   #1, r1
  FFF21096  02                rts
