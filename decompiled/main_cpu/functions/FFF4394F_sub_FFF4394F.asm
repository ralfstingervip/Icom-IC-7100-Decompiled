; ============================================================================
; Function: sub_FFF4394F
; Address:  0xFFF4394F - 0xFFF43A28 (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D5D (sub_FFF28C7C) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF407D2 (sub_FFF407D2) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3C31E (sub_FFF3C31E) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF1EC80 (sub_FFF1EC80) [Code_Near_Call]
;   -> 0xFFF448A2 (sub_FFF448A2) [Code_Near_Call]
;   -> 0xFFF4361A (sub_FFF4361A) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF4394F:
  ; XREF IN: 0xFFF28D5D(Code_Near_Call)
  FFF4394F  7EA6              push.l  r6
  FFF43951  FB2234BF0000      mov.l   #byte_BF34, r2  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF43957  B0A5              movu.b  2[r2], r5
  FFF43959  6105              cmp     #0, r5
  FFF4395B  3AC100            beq.w   loc_FFF43A1C  ; XREF OUT: 0xFFF43A1C:loc_FFF43A1C
  FFF4395E  FB626BDB0000      mov.l   #byte_DB6B, r6  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43964  B0ED              movu.b  3[r6], r5
  FFF43966  6105              cmp     #0, r5
  FFF43968  3AB400            beq.w   loc_FFF43A1C  ; XREF OUT: 0xFFF43A1C:loc_FFF43A1C
  FFF4396B  055F5302          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF4396F  6101              cmp     #0, r1
  FFF43971  3BA500            bne.w   loc_FFF43A16  ; XREF OUT: 0xFFF43A16:loc_FFF43A16
  FFF43974  05ED5EFD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF43978  6101              cmp     #0, r1
  FFF4397A  3B9C00            bne.w   loc_FFF43A16  ; XREF OUT: 0xFFF43A16:loc_FFF43A16
  FFF4397D  0555CEFF          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF43981  6101              cmp     #0, r1
  FFF43983  3A9300            beq.w   loc_FFF43A16  ; XREF OUT: 0xFFF43A16:loc_FFF43A16
  FFF43986  B06D              movu.b  1[r6], r5
  FFF43988  6105              cmp     #0, r5
  FFF4398A  3B8C00            bne.w   loc_FFF43A16  ; XREF OUT: 0xFFF43A16:loc_FFF43A16
  FFF4398D  5865              movu.b  [r6], r5
  FFF4398F  6105              cmp     #0, r5
  FFF43991  2076              beq.b   loc_FFF43A07  ; XREF OUT: 0xFFF43A07:loc_FFF43A07
  FFF43993  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF43999  5845              movu.b  [r4], r5
  FFF4399B  6105              cmp     #0, r5
  FFF4399D  206A              beq.b   loc_FFF43A07  ; XREF OUT: 0xFFF43A07:loc_FFF43A07
  FFF4399F  FB3202370000      mov.l   #byte_3702, r3  ; XREF OUT: 0x00003702:byte_3702
  FFF439A5  5C35              movu.w  [r3], r5
  FFF439A7  75557D            cmp     #7Dh, r5 ; '}'
  FFF439AA  2542              bleu.b  loc_FFF439EC  ; XREF OUT: 0xFFF439EC:loc_FFF439EC
  FFF439AC  05DF67FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF439B0  05F82EFF          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF439B4  056A89FF          bsr.a   sub_FFF3C31E  ; XREF OUT: 0xFFF3C31E:sub_FFF3C31E
  FFF439B8  0583E0FC          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF439BC  6621              mov.l   #2, r1
  FFF439BE  05C2B2FD          bsr.a   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF439C2  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF439C8  F051              bset    #1, [r5].b
  FFF439CA  05D80E00          bsr.a   sub_FFF448A2  ; XREF OUT: 0xFFF448A2:sub_FFF448A2
  FFF439CE  FB2234BF0000      mov.l   #byte_BF34, r2  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF439D4  5825              movu.b  [r2], r5
  FFF439D6  6105              cmp     #0, r5
  FFF439D8  1C                bne.s   loc_FFF439DC  ; XREF OUT: 0xFFF439DC:loc_FFF439DC
  FFF439D9  3941FC            bsr.w   sub_FFF4361A  ; XREF OUT: 0xFFF4361A:sub_FFF4361A
loc_FFF439DC:
  ; XREF IN: 0xFFF439D8(Code_Near_Jump)
  FFF439DC  3C6200            mov.b   #0, 2[r6]
  FFF439DF  3C6101            mov.b   #1, 1[r6]
  FFF439E2  75411B            mov.l   #1Bh, r1
  FFF439E5  05EB21FC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF439E9  3F6601            rtsd    #4, r6-r6
loc_FFF439EC:
  ; XREF IN: 0xFFF439AA(Code_Near_Jump)
  FFF439EC  B165              movu.b  4[r6], r5
  FFF439EE  6135              cmp     #3, r5
  FFF439F0  2035              beq.b   loc_FFF43A25  ; XREF OUT: 0xFFF43A25:loc_FFF43A25
  FFF439F2  5C35              movu.w  [r3], r5
  FFF439F4  61C5              cmp     #0Ch, r5
  FFF439F6  252F              bleu.b  loc_FFF43A25  ; XREF OUT: 0xFFF43A25:loc_FFF43A25
  FFF439F8  FB4200370000      mov.l   #byte_3700, r4  ; XREF OUT: 0x00003700:byte_3700
  FFF439FE  F84500            mov.w   #0, [r4]
  FFF43A01  3C6403            mov.b   #3, 4[r6]
  FFF43A04  3F6601            rtsd    #4, r6-r6
loc_FFF43A07:
  ; XREF IN: 0xFFF43991(Code_Near_Jump), 0xFFF4399D(Code_Near_Jump)
  FFF43A07  FB3202370000      mov.l   #byte_3702, r3  ; XREF OUT: 0x00003702:byte_3702
  FFF43A0D  F83500            mov.w   #0, [r3]
  FFF43A10  F86401            mov.b   #1, [r6]
  FFF43A13  3F6601            rtsd    #4, r6-r6
loc_FFF43A16:
  ; XREF IN: 0xFFF43971(Code_Near_Jump), 0xFFF4397A(Code_Near_Jump), 0xFFF43983(Code_Near_Jump), 0xFFF4398A(Code_Near_Jump)
  FFF43A16  F86400            mov.b   #0, [r6]
  FFF43A19  3F6601            rtsd    #4, r6-r6
loc_FFF43A1C:
  ; XREF IN: 0xFFF4395B(Code_Near_Jump), 0xFFF43968(Code_Near_Jump)
  FFF43A1C  FB626BDB0000      mov.l   #byte_DB6B, r6  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A22  F86500            mov.w   #0, [r6]
loc_FFF43A25:
  ; XREF IN: 0xFFF439F0(Code_Near_Jump), 0xFFF439F6(Code_Near_Jump)
  FFF43A25  3F6601            rtsd    #4, r6-r6
