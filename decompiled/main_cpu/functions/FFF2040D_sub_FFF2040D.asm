; ============================================================================
; Function: sub_FFF2040D
; Address:  0xFFF2040D - 0xFFF20431 (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF20431 (sub_FFF20431) [Code_Near_Call]
; ============================================================================

sub_FFF2040D:
  ; XREF IN: 0xFFF7F894(Data_Offset)
  FFF2040D  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF20413  5845              movu.b  [r4], r5
  FFF20415  755530            cmp     #30h, r5 ; '0'
  FFF20418  2113              bne.b   loc_FFF2042B  ; XREF OUT: 0xFFF2042B:loc_FFF2042B
  FFF2041A  FB223104F2FF      mov.l   #sub_FFF20431, r2  ; XREF OUT: 0xFFF20431:sub_FFF20431
  FFF20420  6604              mov.l   #0, r4
  FFF20422  754325            mov.l   #25h, r3 ; '%'
  FFF20425  EF21              mov.l   r2, r1
  FFF20427  3929E8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2042A  0C                bra.s   loc_FFF2042E  ; XREF OUT: 0xFFF2042E:loc_FFF2042E
loc_FFF2042B:
  ; XREF IN: 0xFFF20418(Code_Near_Jump)
  FFF2042B  390600            bsr.w   sub_FFF20431  ; XREF OUT: 0xFFF20431:sub_FFF20431
loc_FFF2042E:
  ; XREF IN: 0xFFF2042A(Code_Near_Jump)
  FFF2042E  6611              mov.l   #1, r1
  FFF20430  02                rts
