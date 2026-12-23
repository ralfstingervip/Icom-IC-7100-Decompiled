; ============================================================================
; Function: sub_FFF0AB3C
; Address:  0xFFF0AB3C - 0xFFF0AB97 (size=91 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0B1B0 (sub_FFF0B146) [Code_Near_Call]
;   <- 0xFFF0B1B6 (sub_FFF0B146) [Code_Near_Call]
;   <- 0xFFF0B210 (sub_FFF0B1DC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
;   -> 0xFFF0A9E5 (sub_FFF0A9E5) [Code_Near_Call]
;   -> 0xFFF0AA3B (sub_FFF0AA3B) [Code_Near_Call]
;   -> 0xFFF0AA62 (sub_FFF0AA62) [Code_Near_Call]
;   -> 0xFFF0AA8C (sub_FFF0AA8C) [Code_Near_Call]
;   -> 0xFFF0AAB4 (sub_FFF0AAB4) [Code_Near_Call]
;   -> 0xFFF0AAC6 (sub_FFF0AAC6) [Code_Near_Call]
;   -> 0xFFF0AAE7 (sub_FFF0AAE7) [Code_Near_Call]
;   -> 0xFFF0AAE7 (sub_FFF0AAE7) [Code_Near_Jump]
; ============================================================================

sub_FFF0AB3C:
  ; XREF IN: 0xFFF0B1B0(Code_Near_Call), 0xFFF0B1B6(Code_Near_Call), 0xFFF0B210(Code_Near_Call)
  FFF0AB3C  7EA6              push.l  r6
  FFF0AB3E  EF26              mov.l   r2, r6
  FFF0AB40  EC22              mov.l   [r2], r2
  FFF0AB42  6613              mov.l   #1, r3
  FFF0AB44  396BFE            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0AB47  6040              sub     #4, sp
  FFF0AB49  C16004            mov.b   4[r6], 4+var_4[sp]
  FFF0AB4C  6612              mov.l   #1, r2
  FFF0AB4E  3997FE            bsr.w   sub_FFF0A9E5  ; XREF OUT: 0xFFF0A9E5:sub_FFF0A9E5
  FFF0AB51  716505            add     #5, r6, r5
  FFF0AB54  D050              mov.w   [r5], 4+var_4[sp]
  FFF0AB56  39E5FE            bsr.w   sub_FFF0AA3B  ; XREF OUT: 0xFFF0AA3B:sub_FFF0AA3B
  FFF0AB59  6240              add     #4, sp
  FFF0AB5B  B1EA              movu.b  7[r6], r2
  FFF0AB5D  3905FF            bsr.w   sub_FFF0AA62  ; XREF OUT: 0xFFF0AA62:sub_FFF0AA62
  FFF0AB60  B262              movu.b  8[r6], r2
  FFF0AB62  3900FF            bsr.w   sub_FFF0AA62  ; XREF OUT: 0xFFF0AA62:sub_FFF0AA62
  FFF0AB65  B26A              movu.b  9[r6], r2
  FFF0AB67  F56005            btst    #0, 5[r6].b
  FFF0AB6A  FCDB42            scgeu.l r4
  FFF0AB6D  F56706            btst    #7, 6[r6].b
  FFF0AB70  FCDB32            scgeu.l r3
  FFF0AB73  3919FF            bsr.w   sub_FFF0AA8C  ; XREF OUT: 0xFFF0AA8C:sub_FFF0AA8C
  FFF0AB76  B3E2              movu.b  0Eh[r6], r2
  FFF0AB78  393CFF            bsr.w   sub_FFF0AAB4  ; XREF OUT: 0xFFF0AAB4:sub_FFF0AAB4
  FFF0AB7B  71650A            add     #0Ah, r6, r5
  FFF0AB7E  EC52              mov.l   [r5], r2
  FFF0AB80  3946FF            bsr.w   sub_FFF0AAC6  ; XREF OUT: 0xFFF0AAC6:sub_FFF0AAC6
  FFF0AB83  71620F            add     #0Fh, r6, r2
  FFF0AB86  3961FF            bsr.w   sub_FFF0AAE7  ; XREF OUT: 0xFFF0AAE7:sub_FFF0AAE7
  FFF0AB89  716216            add     #16h, r6, r2
  FFF0AB8C  395BFF            bsr.w   sub_FFF0AAE7  ; XREF OUT: 0xFFF0AAE7:sub_FFF0AAE7
  FFF0AB8F  71621D            add     #1Dh, r6, r2
  FFF0AB92  7EB6              pop     r6
  FFF0AB94  3853FF            bra.w   sub_FFF0AAE7  ; XREF OUT: 0xFFF0AAE7:sub_FFF0AAE7
