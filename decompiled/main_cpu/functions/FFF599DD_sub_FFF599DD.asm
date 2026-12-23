; ============================================================================
; Function: sub_FFF599DD
; Address:  0xFFF599DD - 0xFFF59A61 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57DCC (sub_FFF57D52) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5945E (sub_FFF5945E) [Code_Near_Call]
;   -> 0xFFF592AE (sub_FFF592AE) [Code_Near_Call]
;   -> 0xFFF59803 (sub_FFF59803) [Code_Near_Call]
;   -> 0xFFF596B1 (sub_FFF596B1) [Code_Near_Call]
;   -> 0xFFF59251 (sub_FFF59251) [Code_Near_Call]
;   -> 0xFFF595CA (sub_FFF595CA) [Code_Near_Call]
;   -> 0xFFF57A26 (sub_FFF57A26) [Code_Near_Call]
; ============================================================================

sub_FFF599DD:
  ; XREF IN: 0xFFF57DCC(Code_Near_Call)
  FFF599DD  6E68              pushm   r6-r8
  FFF599DF  5F28              movu.w  r2, r8
  FFF599E1  FB226C430000      mov.l   #byte_436C, r2  ; XREF OUT: 0x0000436C:byte_436C
  FFF599E7  EF17              mov.l   r1, r7
  FFF599E9  06C428            cmp     [r2].uw, r8
  FFF599EC  283F              bge.b   loc_FFF59A2B  ; XREF OUT: 0xFFF59A2B:loc_FFF59A2B
  FFF599EE  5B33              movu.b  r3, r3
  FFF599F0  6103              cmp     #0, r3
  FFF599F2  2139              bne.b   loc_FFF59A2B  ; XREF OUT: 0xFFF59A2B:loc_FFF59A2B
  FFF599F4  FB5299C70000      mov.l   #byte_C799, r5  ; XREF OUT: 0x0000C799:byte_C799
  FFF599FA  FED856            movu.w  [r8, r5], r6
  FFF599FD  76068403          cmp     #384h, r6
  FFF59A01  225D              bgeu.b  loc_FFF59A5E  ; XREF OUT: 0xFFF59A5E:loc_FFF59A5E
  FFF59A03  EF61              mov.l   r6, r1
  FFF59A05  3959FA            bsr.w   sub_FFF5945E  ; XREF OUT: 0xFFF5945E:sub_FFF5945E
  FFF59A08  71712A            add     #2Ah, r7, r1 ; '*'
  FFF59A0B  6682              mov.l   #8, r2
  FFF59A0D  39A1F8            bsr.w   sub_FFF592AE  ; XREF OUT: 0xFFF592AE:sub_FFF592AE
  FFF59A10  EF13              mov.l   r1, r3
  FFF59A12  EF71              mov.l   r7, r1
  FFF59A14  EF62              mov.l   r6, r2
  FFF59A16  39EDFD            bsr.w   sub_FFF59803  ; XREF OUT: 0xFFF59803:sub_FFF59803
  FFF59A19  59733C            movu.b  3Ch[r7], r3
  FFF59A1C  6684              mov.l   #8, r4
  FFF59A1E  EF81              mov.l   r8, r1
  FFF59A20  EF62              mov.l   r6, r2
  FFF59A22  398FFC            bsr.w   sub_FFF596B1  ; XREF OUT: 0xFFF596B1:sub_FFF596B1
  FFF59A25  EF12              mov.l   r1, r2
  FFF59A27  EF81              mov.l   r8, r1
  FFF59A29  2E31              bra.b   loc_FFF59A5A  ; XREF OUT: 0xFFF59A5A:loc_FFF59A5A
loc_FFF59A2B:
  ; XREF IN: 0xFFF599EC(Code_Near_Jump), 0xFFF599F2(Code_Near_Jump)
  FFF59A2B  3926F8            bsr.w   sub_FFF59251  ; XREF OUT: 0xFFF59251:sub_FFF59251
  FFF59A2E  EF16              mov.l   r1, r6
  FFF59A30  76018403          cmp     #384h, r1
  FFF59A34  222A              bgeu.b  loc_FFF59A5E  ; XREF OUT: 0xFFF59A5E:loc_FFF59A5E
  FFF59A36  71712A            add     #2Ah, r7, r1 ; '*'
  FFF59A39  6682              mov.l   #8, r2
  FFF59A3B  3973F8            bsr.w   sub_FFF592AE  ; XREF OUT: 0xFFF592AE:sub_FFF592AE
  FFF59A3E  EF13              mov.l   r1, r3
  FFF59A40  EF71              mov.l   r7, r1
  FFF59A42  EF62              mov.l   r6, r2
  FFF59A44  39BFFD            bsr.w   sub_FFF59803  ; XREF OUT: 0xFFF59803:sub_FFF59803
  FFF59A47  59733C            movu.b  3Ch[r7], r3
  FFF59A4A  6684              mov.l   #8, r4
  FFF59A4C  EF81              mov.l   r8, r1
  FFF59A4E  EF62              mov.l   r6, r2
  FFF59A50  397AFB            bsr.w   sub_FFF595CA  ; XREF OUT: 0xFFF595CA:sub_FFF595CA
  FFF59A53  EF12              mov.l   r1, r2
  FFF59A55  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF59A5A:
  ; XREF IN: 0xFFF59A29(Code_Near_Jump)
  FFF59A5A  05CCDFFF          bsr.a   sub_FFF57A26  ; XREF OUT: 0xFFF57A26:sub_FFF57A26
loc_FFF59A5E:
  ; XREF IN: 0xFFF59A01(Code_Near_Jump), 0xFFF59A34(Code_Near_Jump)
  FFF59A5E  3F6803            rtsd    #0Ch, r6-r8
