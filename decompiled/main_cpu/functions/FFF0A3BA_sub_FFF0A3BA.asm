; ============================================================================
; Function: sub_FFF0A3BA
; Address:  0xFFF0A3BA - 0xFFF0A45D (size=163 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF4DF2A (sub_FFF4DF2A) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
; ============================================================================

sub_FFF0A3BA:
  ; XREF IN: 0xFFF7DCF4(Data_Offset)
  FFF0A3BA  6E68              pushm   r6-r8
  FFF0A3BC  7100EC            add     #-14h, sp, sp
  FFF0A3BF  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A3C5  5845              movu.b  [r4], r5
  FFF0A3C7  5B18              movu.b  r1, r8
  FFF0A3C9  6627              mov.l   #2, r7
  FFF0A3CB  6105              cmp     #0, r5
  FFF0A3CD  3A8B00            beq.w   loc_FFF0A458  ; XREF OUT: 0xFFF0A458:loc_FFF0A458
  FFF0A3D0  EF83              mov.l   r8, r3
  FFF0A3D2  6118              cmp     #1, r8
  FFF0A3D4  2123              bne.b   loc_FFF0A3F7  ; XREF OUT: 0xFFF0A3F7:loc_FFF0A3F7
  FFF0A3D6  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A3DC  B0CD              movu.b  3[r4], r5
  FFF0A3DE  7555FF            cmp     #-1, r5
  FFF0A3E1  2116              bne.b   loc_FFF0A3F7  ; XREF OUT: 0xFFF0A3F7:loc_FFF0A3F7
  FFF0A3E3  6605              mov.l   #0, r5
  FFF0A3E5  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF0A3EB  C345              mov.b   r5, [r4]
  FFF0A3ED  FB4296D60000      mov.l   #byte_D696, r4  ; XREF OUT: 0x0000D696:byte_D696
  FFF0A3F3  C345              mov.b   r5, [r4]
  FFF0A3F5  2E48              bra.b   loc_FFF0A43D  ; XREF OUT: 0xFFF0A43D:loc_FFF0A43D
loc_FFF0A3F7:
  ; XREF IN: 0xFFF0A3D4(Code_Near_Jump), 0xFFF0A3E1(Code_Near_Jump)
  FFF0A3F7  FB62C6890000      mov.l   #byte_89C6, r6  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A3FD  EF62              mov.l   r6, r2
  FFF0A3FF  FB12D180F9FF      mov.l   #unk_FFF980D1, r1  ; XREF OUT: 0xFFF980D1:unk_FFF980D1
  FFF0A405  05E80601          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF0A409  6101              cmp     #0, r1
  FFF0A40B  204D              beq.b   loc_FFF0A458  ; XREF OUT: 0xFFF0A458:loc_FFF0A458
  FFF0A40D  EF01              mov.l   sp, r1
  FFF0A40F  754314            mov.l   #14h, r3
  FFF0A412  754220            mov.l   #20h, r2 ; ' '
  FFF0A415  7F88              sstr.b
  FFF0A417  EF01              mov.l   sp, r1
  FFF0A419  EF62              mov.l   r6, r2
  FFF0A41B  EF83              mov.l   r8, r3
  FFF0A41D  7F8F              smovf
  FFF0A41F  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF0A425  5842              movu.b  [r4], r2
  FFF0A427  6102              cmp     #0, r2
  FFF0A429  210E              bne.b   loc_FFF0A437  ; XREF OUT: 0xFFF0A437:loc_FFF0A437
  FFF0A42B  6612              mov.l   #1, r2
  FFF0A42D  C342              mov.b   r2, [r4]
  FFF0A42F  FB4296D60000      mov.l   #byte_D696, r4  ; XREF OUT: 0x0000D696:byte_D696
  FFF0A435  C342              mov.b   r2, [r4]
loc_FFF0A437:
  ; XREF IN: 0xFFF0A429(Code_Near_Jump)
  FFF0A437  EF01              mov.l   sp, r1
  FFF0A439  05F13A04          bsr.a   sub_FFF4DF2A  ; XREF OUT: 0xFFF4DF2A:sub_FFF4DF2A
loc_FFF0A43D:
  ; XREF IN: 0xFFF0A3F5(Code_Near_Jump)
  FFF0A43D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A443  F054              bset    #4, [r5].b
  FFF0A445  7541A2            mov.l   #-5Eh, r1
  FFF0A448  05131F03          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF0A44C  6607              mov.l   #0, r7
  FFF0A44E  6101              cmp     #0, r1
  FFF0A450  10                beq.s   loc_FFF0A458  ; XREF OUT: 0xFFF0A458:loc_FFF0A458
  FFF0A451  7541A0            mov.l   #-60h, r1
  FFF0A454  05AC1E03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF0A458:
  ; XREF IN: 0xFFF0A3CD(Code_Near_Jump), 0xFFF0A40B(Code_Near_Jump), 0xFFF0A450(Code_Near_Jump)
  FFF0A458  EF71              mov.l   r7, r1
  FFF0A45A  3F6808            rtsd    #20h, r6-r8
