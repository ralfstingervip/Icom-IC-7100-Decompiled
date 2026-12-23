; ============================================================================
; Function: sub_FFF70E8D
; Address:  0xFFF70E8D - 0xFFF70EF6 (size=105 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF71697 (sub_FFF7167D) [Code_Near_Call]
;   <- 0xFFF716BC (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF716DD (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF71729 (sub_FFF7170F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7030A (sub_FFF7030A) [Code_Near_Call]
;   -> 0xFFF7030A (sub_FFF7030A) [Code_Near_Jump]
; ============================================================================

sub_FFF70E8D:
  ; XREF IN: 0xFFF71697(Code_Near_Call), 0xFFF716BC(Code_Near_Call), 0xFFF716DD(Code_Near_Call), 0xFFF71729(Code_Near_Call)
  FFF70E8D  6E67              pushm   r6-r7
  FFF70E8F  5B17              movu.b  r1, r7
  FFF70E91  FB52B12B0100      mov.l   #byte_12BB1, r5  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF70E97  6604              mov.l   #0, r4
  FFF70E99  FE0754            mov.b   r4, [r7, r5]
  FFF70E9C  FB52B22B0100      mov.l   #byte_12BB2, r5  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF70EA2  6624              mov.l   #2, r4
  FFF70EA4  FE0754            mov.b   r4, [r7, r5]
  FFF70EA7  EF75              mov.l   r7, r5
  FFF70EA9  751514            mul     #14h, r5
  FFF70EAC  FB12C02B0000      mov.l   #byte_2BC0, r1  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF70EB2  4B51              add     r5, r1
  FFF70EB4  754314            mov.l   #14h, r3
  FFF70EB7  6602              mov.l   #0, r2
  FFF70EB9  0551F4FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF70EBD  FDC476            shll    #4, r7, r6
  FFF70EC0  FB12B32B0100      mov.l   #byte_12BB3, r1  ; XREF OUT: 0x00012BB3:byte_12BB3
  FFF70EC6  4B61              add     r6, r1
  FFF70EC8  754310            mov.l   #10h, r3
  FFF70ECB  6602              mov.l   #0, r2
  FFF70ECD  053DF4FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF70ED1  FB12C32B0100      mov.l   #byte_12BC3, r1  ; XREF OUT: 0x00012BC3:byte_12BC3
  FFF70ED7  4B61              add     r6, r1
  FFF70ED9  754310            mov.l   #10h, r3
  FFF70EDC  6602              mov.l   #0, r2
  FFF70EDE  052CF4FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF70EE2  FB12D32B0100      mov.l   #byte_12BD3, r1  ; XREF OUT: 0x00012BD3:byte_12BD3
  FFF70EE8  6C27              shll    #2, r7
  FFF70EEA  4B71              add     r7, r1
  FFF70EEC  6643              mov.l   #4, r3
  FFF70EEE  6602              mov.l   #0, r2
  FFF70EF0  6F67              popm    r6-r7
  FFF70EF2  0418F4FF          bra.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
