; ============================================================================
; Function: sub_FFF0AF57
; Address:  0xFFF0AF57 - 0xFFF0AFC2 (size=107 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0730B (sub_FFF0730B) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AF57:
  ; XREF IN: 0xFFF7D868(Data_Offset)
  FFF0AF57  6603              mov.l   #0, r3
  FFF0AF59  EF32              mov.l   r3, r2
  FFF0AF5B  2E2B              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF5D:
  ; XREF IN: 0xFFF7D878(Data_Offset)
  FFF0AF5D  6693              mov.l   #9, r3
  FFF0AF5F  6602              mov.l   #0, r2
  FFF0AF61  2E25              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF63:
  ; XREF IN: 0xFFF7D888(Data_Offset)
  FFF0AF63  6613              mov.l   #1, r3
  FFF0AF65  6602              mov.l   #0, r2
  FFF0AF67  2E1F              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF69:
  ; XREF IN: 0xFFF7D898(Data_Offset)
  FFF0AF69  6613              mov.l   #1, r3
  FFF0AF6B  EF32              mov.l   r3, r2
  FFF0AF6D  2E19              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF6F:
  ; XREF IN: 0xFFF7D8A8(Data_Offset)
  FFF0AF6F  6663              mov.l   #6, r3
  FFF0AF71  6602              mov.l   #0, r2
  FFF0AF73  2E13              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF75:
  ; XREF IN: 0xFFF7D8B8(Data_Offset)
  FFF0AF75  6673              mov.l   #7, r3
  FFF0AF77  6602              mov.l   #0, r2
  FFF0AF79  2E0D              bra.b   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF7B:
  ; XREF IN: 0xFFF7D8C8(Data_Offset)
  FFF0AF7B  75436A            mov.l   #6Ah, r3 ; 'j'
  FFF0AF7E  6612              mov.l   #1, r2
  FFF0AF80  0E                bra.s   loc_FFF0AF86  ; XREF OUT: 0xFFF0AF86:loc_FFF0AF86
loc_FFF0AF81:
  ; XREF IN: 0xFFF7D8D8(Data_Offset)
  FFF0AF81  75436B            mov.l   #6Bh, r3 ; 'k'
  FFF0AF84  6612              mov.l   #1, r2
loc_FFF0AF86:
  ; XREF IN: 0xFFF0AF5B(Code_Near_Jump), 0xFFF0AF61(Code_Near_Jump), 0xFFF0AF67(Code_Near_Jump), 0xFFF0AF6D(Code_Near_Jump), 0xFFF0AF73(Code_Near_Jump), 0xFFF0AF79(Code_Near_Jump), 0xFFF0AF80(Code_Near_Jump)
  FFF0AF86  7EA6              push.l  r6
  FFF0AF88  5F35              movu.w  r3, r5
  FFF0AF8A  5B22              movu.b  r2, r2
  FFF0AF8C  EF16              mov.l   r1, r6
  FFF0AF8E  6C55              shll    #5, r5
  FFF0AF90  6102              cmp     #0, r2
  FFF0AF92  2014              beq.b   loc_FFF0AFA6  ; XREF OUT: 0xFFF0AFA6:loc_FFF0AFA6
  FFF0AF94  FB421C1DF8FF      mov.l   #unk_FFF81D1C, r4  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF0AF9A  4B54              add     r5, r4
  FFF0AF9C  EC45              mov.l   [r4], r5
  FFF0AF9E  B443              movu.b  10h[r4], r3
  FFF0AFA0  B342              movu.b  0Ch[r4], r2
  FFF0AFA2  5851              movu.b  [r5], r1
  FFF0AFA4  2E12              bra.b   loc_FFF0AFB6  ; XREF OUT: 0xFFF0AFB6:loc_FFF0AFB6
loc_FFF0AFA6:
  ; XREF IN: 0xFFF0AF92(Code_Near_Jump)
  FFF0AFA6  FB428072F8FF      mov.l   #unk_FFF87280, r4  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF0AFAC  4B54              add     r5, r4
  FFF0AFAE  EC45              mov.l   [r4], r5
  FFF0AFB0  B443              movu.b  10h[r4], r3
  FFF0AFB2  B342              movu.b  0Ch[r4], r2
  FFF0AFB4  5851              movu.b  [r5], r1
loc_FFF0AFB6:
  ; XREF IN: 0xFFF0AFA4(Code_Near_Jump)
  FFF0AFB6  3955C3            bsr.w   sub_FFF0730B  ; XREF OUT: 0xFFF0730B:sub_FFF0730B
  FFF0AFB9  EF12              mov.l   r1, r2
  FFF0AFBB  EF61              mov.l   r6, r1
  FFF0AFBD  7EB6              pop     r6
  FFF0AFBF  3820FC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
