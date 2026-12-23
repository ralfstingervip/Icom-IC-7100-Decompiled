; ============================================================================
; Function: sub_FFF3D4AC
; Address:  0xFFF3D4AC - 0xFFF3D55A (size=174 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43E7B (sub_FFF43DFA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3DBB2 (sub_FFF3DBB2) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
; ============================================================================

sub_FFF3D4AC:
  ; XREF IN: 0xFFF43E7B(Code_Near_Call)
  FFF3D4AC  6E68              pushm   r6-r8
  FFF3D4AE  EF28              mov.l   r2, r8
  FFF3D4B0  FB22E5C30000      mov.l   #byte_C3E5, r2  ; XREF OUT: 0x0000C3E5:byte_C3E5
  FFF3D4B6  5825              movu.b  [r2], r5
  FFF3D4B8  EF17              mov.l   r1, r7
  FFF3D4BA  6616              mov.l   #1, r6
  FFF3D4BC  6125              cmp     #2, r5
  FFF3D4BE  2012              beq.b   loc_FFF3D4D0  ; XREF OUT: 0xFFF3D4D0:loc_FFF3D4D0
  FFF3D4C0  6115              cmp     #1, r5
  FFF3D4C2  216F              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4C4  FB4275DA0000      mov.l   #byte_DA75, r4  ; XREF OUT: 0x0000DA75:byte_DA75
  FFF3D4CA  5845              movu.b  [r4], r5
  FFF3D4CC  6105              cmp     #0, r5
  FFF3D4CE  2063              beq.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
loc_FFF3D4D0:
  ; XREF IN: 0xFFF3D4BE(Code_Near_Jump)
  FFF3D4D0  B1AD              movu.b  7[r2], r5
  FFF3D4D2  6105              cmp     #0, r5
  FFF3D4D4  205D              beq.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4D6  5874              movu.b  [r7], r4
  FFF3D4D8  EF45              mov.l   r4, r5
  FFF3D4DA  6475              and     #7, r5
  FFF3D4DC  6115              cmp     #1, r5
  FFF3D4DE  2053              beq.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4E0  6474              and     #7, r4
  FFF3D4E2  6124              cmp     #2, r4
  FFF3D4E4  204D              beq.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4E6  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D4EC  B3C5              movu.b  0Eh[r4], r5
  FFF3D4EE  6105              cmp     #0, r5
  FFF3D4F0  2141              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4F2  B145              movu.b  4[r4], r5
  FFF3D4F4  6105              cmp     #0, r5
  FFF3D4F6  213B              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4F8  B04D              movu.b  1[r4], r5
  FFF3D4FA  6105              cmp     #0, r5
  FFF3D4FC  2135              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D4FE  5B33              movu.b  r3, r3
  FFF3D500  6103              cmp     #0, r3
  FFF3D502  202F              beq.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D504  39AE06            bsr.w   sub_FFF3DBB2  ; XREF OUT: 0xFFF3DBB2:sub_FFF3DBB2
  FFF3D507  6101              cmp     #0, r1
  FFF3D509  2128              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D50B  0556C3FD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF3D50F  6101              cmp     #0, r1
  FFF3D511  2120              bne.b   loc_FFF3D531  ; XREF OUT: 0xFFF3D531:loc_FFF3D531
  FFF3D513  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D519  3C4301            mov.b   #1, 3[r4]
  FFF3D51C  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3D522  FB1234D90000      mov.l   #byte_D934, r1  ; XREF OUT: 0x0000D934:byte_D934
  FFF3D528  6683              mov.l   #8, r3
  FFF3D52A  EF82              mov.l   r8, r2
  FFF3D52C  3CD400            mov.b   #0, 14h[r5]
  FFF3D52F  7F8F              smovf
loc_FFF3D531:
  ; XREF IN: 0xFFF3D4C2(Code_Near_Jump), 0xFFF3D4CE(Code_Near_Jump), 0xFFF3D4D4(Code_Near_Jump), 0xFFF3D4DE(Code_Near_Jump), 0xFFF3D4E4(Code_Near_Jump), 0xFFF3D4F0(Code_Near_Jump), 0xFFF3D4F6(Code_Near_Jump), 0xFFF3D4FC(Code_Near_Jump), ... (+3)
  FFF3D531  392E05            bsr.w   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF3D534  6101              cmp     #0, r1
  FFF3D536  201F              beq.b   loc_FFF3D555  ; XREF OUT: 0xFFF3D555:loc_FFF3D555
  FFF3D538  5874              movu.b  [r7], r4
  FFF3D53A  EF45              mov.l   r4, r5
  FFF3D53C  6475              and     #7, r5
  FFF3D53E  6115              cmp     #1, r5
  FFF3D540  2013              beq.b   loc_FFF3D553  ; XREF OUT: 0xFFF3D553:loc_FFF3D553
  FFF3D542  6474              and     #7, r4
  FFF3D544  6124              cmp     #2, r4
  FFF3D546  200D              beq.b   loc_FFF3D553  ; XREF OUT: 0xFFF3D553:loc_FFF3D553
  FFF3D548  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D54E  B3C5              movu.b  0Eh[r4], r5
  FFF3D550  6105              cmp     #0, r5
  FFF3D552  13                beq.s   loc_FFF3D555  ; XREF OUT: 0xFFF3D555:loc_FFF3D555
loc_FFF3D553:
  ; XREF IN: 0xFFF3D540(Code_Near_Jump), 0xFFF3D546(Code_Near_Jump)
  FFF3D553  6606              mov.l   #0, r6
loc_FFF3D555:
  ; XREF IN: 0xFFF3D536(Code_Near_Jump), 0xFFF3D552(Code_Near_Jump)
  FFF3D555  EF61              mov.l   r6, r1
  FFF3D557  3F6803            rtsd    #0Ch, r6-r8
