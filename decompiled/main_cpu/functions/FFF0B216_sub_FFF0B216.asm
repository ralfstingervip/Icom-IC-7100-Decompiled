; ============================================================================
; Function: sub_FFF0B216
; Address:  0xFFF0B216 - 0xFFF0B238 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
; ============================================================================

sub_FFF0B216:
  ; XREF IN: 0xFFF7DB18(Data_Offset)
  FFF0B216  7EA6              push.l  r6
  FFF0B218  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B21E  EF16              mov.l   r1, r6
  FFF0B220  B0D9              movu.b  3[r5], r1
  FFF0B222  FD2061            mov.b   r1, [r6+]
  FFF0B225  0560C900          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF0B229  EF12              mov.l   r1, r2
  FFF0B22B  754346            mov.l   #46h, r3 ; 'F'
  FFF0B22E  EF61              mov.l   r6, r1
  FFF0B230  7F8F              smovf
  FFF0B232  716146            add     #46h, r6, r1 ; 'F'
  FFF0B235  3F6601            rtsd    #4, r6-r6
