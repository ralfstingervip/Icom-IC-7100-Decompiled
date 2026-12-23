; ============================================================================
; Function: sub_FFF0AFC2
; Address:  0xFFF0AFC2 - 0xFFF0AFFB (size=57 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1A63C (sub_FFF1A63C) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AFC2:
  ; XREF IN: 0xFFF7D7F8(Data_Offset)
  FFF0AFC2  6602              mov.l   #0, r2
  FFF0AFC4  0B                bra.s   loc_FFF0AFC7  ; XREF OUT: 0xFFF0AFC7:loc_FFF0AFC7
loc_FFF0AFC5:
  ; XREF IN: 0xFFF7D808(Data_Offset)
  FFF0AFC5  6612              mov.l   #1, r2
loc_FFF0AFC7:
  ; XREF IN: 0xFFF0AFC4(Code_Near_Jump)
  FFF0AFC7  7EA6              push.l  r6
  FFF0AFC9  EF16              mov.l   r1, r6
  FFF0AFCB  5B21              movu.b  r2, r1
  FFF0AFCD  056FF600          bsr.a   sub_FFF1A63C  ; XREF OUT: 0xFFF1A63C:sub_FFF1A63C
  FFF0AFD1  FB2262340000      mov.l   #byte_3462, r2  ; XREF OUT: 0x00003462:byte_3462
  FFF0AFD7  B12C              movu.b  5[r2], r4
  FFF0AFD9  CC15              mov.b   [r1], r5
  FFF0AFDB  EF61              mov.l   r6, r1
  FFF0AFDD  4B45              add     r4, r5
  FFF0AFDF  06092506          add     6[r2].b, r5
  FFF0AFE3  5B53              movu.b  r5, r3
  FFF0AFE5  6C14              shll    #1, r4
  FFF0AFE7  6C83              shll    #8, r3
  FFF0AFE9  6214              add     #1, r4
  FFF0AFEB  72328000          add     #80h, r3, r2
  FFF0AFEF  5B44              movu.b  r4, r4
  FFF0AFF1  FC2742            divu    r4, r2
  FFF0AFF4  5B22              movu.b  r2, r2
  FFF0AFF6  7EB6              pop     r6
  FFF0AFF8  38E7FB            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
