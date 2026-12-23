; ============================================================================
; Function: sub_FFF4CB7D
; Address:  0xFFF4CB7D - 0xFFF4CBF0 (size=115 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3A7B1 (sub_FFF3A786) [Code_Near_Call]
;   <- 0xFFF4CB77 (sub_FFF4CB5E) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF4D838 (sub_FFF4D838) [Code_Near_Call]
;   -> 0xFFF4D907 (sub_FFF4D907) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Call]
;   -> 0xFFF261CE (sub_FFF261CE) [Code_Near_Call]
; ============================================================================

sub_FFF4CB7D:
  ; XREF IN: 0xFFF3A7B1(Code_Near_Call), 0xFFF4CB77(Code_Near_Call)
  FFF4CB7D  6E69              pushm   r6-r9
  FFF4CB7F  5B19              movu.b  r1, r9
  FFF4CB81  5B27              movu.b  r2, r7
  FFF4CB83  5B36              movu.b  r3, r6
  FFF4CB85  052AA600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4CB89  EF18              mov.l   r1, r8
  FFF4CB8B  6101              cmp     #0, r1
  FFF4CB8D  19                bne.s   loc_FFF4CB96  ; XREF OUT: 0xFFF4CB96:loc_FFF4CB96
  FFF4CB8E  EF71              mov.l   r7, r1
  FFF4CB90  EF62              mov.l   r6, r2
  FFF4CB92  39A60C            bsr.w   sub_FFF4D838  ; XREF OUT: 0xFFF4D838:sub_FFF4D838
  FFF4CB95  08                bra.s   loc_FFF4CB9D  ; XREF OUT: 0xFFF4CB9D:loc_FFF4CB9D
loc_FFF4CB96:
  ; XREF IN: 0xFFF4CB8D(Code_Near_Jump)
  FFF4CB96  EF71              mov.l   r7, r1
  FFF4CB98  EF62              mov.l   r6, r2
  FFF4CB9A  396D0D            bsr.w   sub_FFF4D907  ; XREF OUT: 0xFFF4D907:sub_FFF4D907
loc_FFF4CB9D:
  ; XREF IN: 0xFFF4CB95(Code_Near_Jump)
  FFF4CB9D  EF16              mov.l   r1, r6
  FFF4CB9F  6101              cmp     #0, r1
  FFF4CBA1  2021              beq.b   loc_FFF4CBC2  ; XREF OUT: 0xFFF4CBC2:loc_FFF4CBC2
  FFF4CBA3  6108              cmp     #0, r8
  FFF4CBA5  2110              bne.b   loc_FFF4CBB5  ; XREF OUT: 0xFFF4CBB5:loc_FFF4CBB5
  FFF4CBA7  051A24FF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF4CBAB  05C09601          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF4CBAF  05C42502          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF4CBB3  2E16              bra.b   loc_FFF4CBC9  ; XREF OUT: 0xFFF4CBC9:loc_FFF4CBC9
loc_FFF4CBB5:
  ; XREF IN: 0xFFF4CBA5(Code_Near_Jump)
  FFF4CBB5  053524FF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF4CBB9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CBBF  F054              bset    #4, [r5].b
  FFF4CBC1  08                bra.s   loc_FFF4CBC9  ; XREF OUT: 0xFFF4CBC9:loc_FFF4CBC9
loc_FFF4CBC2:
  ; XREF IN: 0xFFF4CBA1(Code_Near_Jump)
  FFF4CBC2  6109              cmp     #0, r9
  FFF4CBC4  15                beq.s   loc_FFF4CBC9  ; XREF OUT: 0xFFF4CBC9:loc_FFF4CBC9
  FFF4CBC5  05C6D5FE          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF4CBC9:
  ; XREF IN: 0xFFF4CBB3(Code_Near_Jump), 0xFFF4CBC1(Code_Near_Jump), 0xFFF4CBC4(Code_Near_Jump)
  FFF4CBC9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4CBCF  B959              movu.w  0Ah[r5], r1
  FFF4CBD1  05E9BBFD          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF4CBD5  6109              cmp     #0, r9
  FFF4CBD7  2110              bne.b   loc_FFF4CBE7  ; XREF OUT: 0xFFF4CBE7:loc_FFF4CBE7
  FFF4CBD9  0552DC00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4CBDD  6101              cmp     #0, r1
  FFF4CBDF  18                bne.s   loc_FFF4CBE7  ; XREF OUT: 0xFFF4CBE7:loc_FFF4CBE7
  FFF4CBE0  6612              mov.l   #1, r2
  FFF4CBE2  EF21              mov.l   r2, r1
  FFF4CBE4  39E50E            bsr.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
loc_FFF4CBE7:
  ; XREF IN: 0xFFF4CBD7(Code_Near_Jump), 0xFFF4CBDF(Code_Near_Jump)
  FFF4CBE7  05E795FD          bsr.a   sub_FFF261CE  ; XREF OUT: 0xFFF261CE:sub_FFF261CE
  FFF4CBEB  EF61              mov.l   r6, r1
  FFF4CBED  3F6904            rtsd    #10h, r6-r9
