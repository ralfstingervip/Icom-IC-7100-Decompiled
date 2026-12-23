; ============================================================================
; Function: sub_FFF21BD0
; Address:  0xFFF21BD0 - 0xFFF21C64 (size=148 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
; ============================================================================

sub_FFF21BD0:
  ; XREF IN: 0xFFF219A4(Data_Offset)
  FFF21BD0  6E68              pushm   r6-r8
  FFF21BD2  FB72C1D50000      mov.l   #byte_D5C1, r7  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21BD8  B17D              movu.b  5[r7], r5
  FFF21BDA  6601              mov.l   #0, r1
  FFF21BDC  FDDD58            shll    #1Dh, r5, r8
  FFF21BDF  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21BE5  F456              btst    #6, [r5].b
  FFF21BE7  FCDB52            scgeu.l r5
  FFF21BEA  EF56              mov.l   r5, r6
  FFF21BEC  055AD001          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF21BF0  0544CD01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21BF4  051ECE01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21BF8  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF21BFE  B4C5              movu.b  12h[r4], r5
  FFF21C00  69E8              shlr    #1Eh, r8
  FFF21C02  6613              mov.l   #1, r3
  FFF21C04  6105              cmp     #0, r5
  FFF21C06  13                beq.s   loc_FFF21C09  ; XREF OUT: 0xFFF21C09:loc_FFF21C09
  FFF21C07  6623              mov.l   #2, r3
loc_FFF21C09:
  ; XREF IN: 0xFFF21C06(Code_Near_Jump)
  FFF21C09  6106              cmp     #0, r6
  FFF21C0B  212B              bne.b   loc_FFF21C36  ; XREF OUT: 0xFFF21C36:loc_FFF21C36
  FFF21C0D  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF21C13  B15C              movu.b  5[r5], r4
  FFF21C15  6DD4              shll    #1Dh, r4
  FFF21C17  69E4              shlr    #1Eh, r4
  FFF21C19  5B44              movu.b  r4, r4
  FFF21C1B  4734              cmp     r3, r4
  FFF21C1D  2119              bne.b   loc_FFF21C36  ; XREF OUT: 0xFFF21C36:loc_FFF21C36
  FFF21C1F  B17C              movu.b  5[r7], r4
  FFF21C21  FDD945            shll    #19h, r4, r5
  FFF21C24  69E5              shlr    #1Eh, r5
  FFF21C26  5B55              movu.b  r5, r5
  FFF21C28  6115              cmp     #1, r5
  FFF21C2A  210C              bne.b   loc_FFF21C36  ; XREF OUT: 0xFFF21C36:loc_FFF21C36
  FFF21C2C  7624F900          and     #0F9h, r4
  FFF21C30  76249F00          and     #9Fh, r4
  FFF21C34  2E14              bra.b   loc_FFF21C48  ; XREF OUT: 0xFFF21C48:loc_FFF21C48
loc_FFF21C36:
  ; XREF IN: 0xFFF21C0B(Code_Near_Jump), 0xFFF21C1D(Code_Near_Jump), 0xFFF21C2A(Code_Near_Jump)
  FFF21C36  B17C              movu.b  5[r7], r4
  FFF21C38  6433              and     #3, r3
  FFF21C3A  7624F900          and     #0F9h, r4
  FFF21C3E  6C13              shll    #1, r3
  FFF21C40  5734              or      r3, r4
  FFF21C42  76249F00          and     #9Fh, r4
  FFF21C46  7854              bset    #5, r4
loc_FFF21C48:
  ; XREF IN: 0xFFF21C34(Code_Near_Jump)
  FFF21C48  817C              mov.b   r4, 5[r7]
  FFF21C4A  05AED201          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF21C4E  B17D              movu.b  5[r7], r5
  FFF21C50  5B83              movu.b  r8, r3
  FFF21C52  6DD5              shll    #1Dh, r5
  FFF21C54  69E5              shlr    #1Eh, r5
  FFF21C56  5B54              movu.b  r5, r4
  FFF21C58  4743              cmp     r4, r3
  FFF21C5A  15                beq.s   loc_FFF21C5F  ; XREF OUT: 0xFFF21C5F:loc_FFF21C5F
  FFF21C5B  05A452FE          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF21C5F:
  ; XREF IN: 0xFFF21C5A(Code_Near_Jump)
  FFF21C5F  6641              mov.l   #4, r1
  FFF21C61  3F6803            rtsd    #0Ch, r6-r8
