; ============================================================================
; Function: sub_FFF0871A
; Address:  0xFFF0871A - 0xFFF087C3 (size=169 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
;   -> 0xFFF3D0C2 (sub_FFF3D0C2) [Code_Near_Call]
; ============================================================================

sub_FFF0871A:
  ; XREF IN: 0xFFF7D994(Data_Offset)
  FFF0871A  FB12E8EDF1FF      mov.l   #sub_FFF1EDE8, r1  ; XREF OUT: 0xFFF1EDE8:sub_FFF1EDE8
  FFF08720  388C00            bra.w   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
loc_FFF08723:
  ; XREF IN: 0xFFF7D9A4(Data_Offset)
  FFF08723  FB122EEDF1FF      mov.l   #sub_FFF1ED2E, r1  ; XREF OUT: 0xFFF1ED2E:sub_FFF1ED2E
  FFF08729  388300            bra.w   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
loc_FFF0872C:
  ; XREF IN: 0xFFF7D9E4(Data_Offset)
  FFF0872C  FB12E2F1F1FF      mov.l   #sub_FFF1F1E2, r1  ; XREF OUT: 0xFFF1F1E2:sub_FFF1F1E2
  FFF08732  2E7A              bra.b   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
loc_FFF08734:
  ; XREF IN: 0xFFF0877C(Code_Near_Jump), 0xFFF08793(Code_Near_Jump)
  FFF08734  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0873A  B0DC              movu.b  3[r5], r4
  FFF0873C  EF1F              mov.l   r1, r15
  FFF0873E  5F22              movu.w  r2, r2
  FFF08740  6621              mov.l   #2, r1
  FFF08742  6114              cmp     #1, r4
  FFF08744  2A33              bgt.b   loc_FFF08777  ; XREF OUT: 0xFFF08777:loc_FFF08777
  FFF08746  5BFF              movu.b  r15, r15
  FFF08748  FDC523            shll    #5, r2, r3
  FFF0874B  610F              cmp     #0, r15
  FFF0874D  2016              beq.b   loc_FFF08763  ; XREF OUT: 0xFFF08763:loc_FFF08763
  FFF0874F  FB521C1DF8FF      mov.l   #unk_FFF81D1C, r5  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF08755  4B35              add     r3, r5
  FFF08757  EC53              mov.l   [r5], r3
  FFF08759  EF21              mov.l   r2, r1
  FFF0875B  C334              mov.b   r4, [r3]
  FFF0875D  05AB3602          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF08761  2E14              bra.b   loc_FFF08775  ; XREF OUT: 0xFFF08775:loc_FFF08775
loc_FFF08763:
  ; XREF IN: 0xFFF0874D(Code_Near_Jump)
  FFF08763  FB528072F8FF      mov.l   #unk_FFF87280, r5  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF08769  4B35              add     r3, r5
  FFF0876B  EC53              mov.l   [r5], r3
  FFF0876D  5B21              movu.b  r2, r1
  FFF0876F  C334              mov.b   r4, [r3]
  FFF08771  05514903          bsr.a   sub_FFF3D0C2  ; XREF OUT: 0xFFF3D0C2:sub_FFF3D0C2
loc_FFF08775:
  ; XREF IN: 0xFFF08761(Code_Near_Jump)
  FFF08775  6601              mov.l   #0, r1
loc_FFF08777:
  ; XREF IN: 0xFFF08744(Code_Near_Jump)
  FFF08777  02                rts
loc_FFF08778:
  ; XREF IN: 0xFFF7D9F4(Data_Offset)
  FFF08778  6602              mov.l   #0, r2
  FFF0877A  6611              mov.l   #1, r1
  FFF0877C  2EB8              bra.b   loc_FFF08734  ; XREF OUT: 0xFFF08734:loc_FFF08734
loc_FFF0877E:
  ; XREF IN: 0xFFF7DA04(Data_Offset)
  FFF0877E  FB12FDF0F1FF      mov.l   #sub_FFF1F0FD, r1  ; XREF OUT: 0xFFF1F0FD:sub_FFF1F0FD
  FFF08784  2E28              bra.b   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
loc_FFF08786:
  ; XREF IN: 0xFFF7DA44(Data_Offset)
  FFF08786  FB1274F3F1FF      mov.l   #sub_FFF1F374, r1  ; XREF OUT: 0xFFF1F374:sub_FFF1F374
  FFF0878C  2E20              bra.b   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
loc_FFF0878E:
  ; XREF IN: 0xFFF7DA54(Data_Offset)
  FFF0878E  7542DC            mov.l   #-24h, r2
  FFF08791  6611              mov.l   #1, r1
  FFF08793  2EA1              bra.b   loc_FFF08734  ; XREF OUT: 0xFFF08734:loc_FFF08734
loc_FFF08795:
  ; XREF IN: 0xFFF7DA64(Data_Offset)
  FFF08795  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0879B  B64D              movu.b  19h[r4], r5
  FFF0879D  FB129F0FF2FF      mov.l   #sub_FFF20F9F, r1  ; XREF OUT: 0xFFF20F9F:sub_FFF20F9F
  FFF087A3  6105              cmp     #0, r5
  FFF087A5  1F                bne.s   loc_FFF087AC  ; XREF OUT: 0xFFF087AC:loc_FFF087AC
  FFF087A6  FB12770FF2FF      mov.l   #sub_FFF20F77, r1  ; XREF OUT: 0xFFF20F77:sub_FFF20F77
loc_FFF087AC:
  ; XREF IN: 0xFFF08720(Code_Near_Jump), 0xFFF08729(Code_Near_Jump), 0xFFF08732(Code_Near_Jump), 0xFFF08784(Code_Near_Jump), 0xFFF0878C(Code_Near_Jump), 0xFFF087A5(Code_Near_Jump)
  FFF087AC  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF087B2  EF13              mov.l   r1, r3
  FFF087B4  B0C9              movu.b  3[r4], r1
  FFF087B6  6625              mov.l   #2, r5
  FFF087B8  6111              cmp     #1, r1
  FFF087BA  2A06              bgt.b   loc_FFF087C0  ; XREF OUT: 0xFFF087C0:loc_FFF087C0
  FFF087BC  7F13              jsr     r3
  FFF087BE  6605              mov.l   #0, r5
loc_FFF087C0:
  ; XREF IN: 0xFFF087BA(Code_Near_Jump)
  FFF087C0  EF51              mov.l   r5, r1
  FFF087C2  02                rts
