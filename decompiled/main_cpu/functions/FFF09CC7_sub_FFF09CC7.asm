; ============================================================================
; Function: sub_FFF09CC7
; Address:  0xFFF09CC7 - 0xFFF09D0F (size=72 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF0736E (sub_FFF0736E) [Code_Near_Call]
;   -> 0xFFF07414 (sub_FFF07414) [Code_Near_Call]
;   -> 0xFFF037BC (sub_FFF037BC) [Code_Near_Call]
; ============================================================================

sub_FFF09CC7:
  ; XREF IN: 0xFFF7DBF4(Data_Offset)
  FFF09CC7  6E68              pushm   r6-r8
  FFF09CC9  6080              sub     #8, sp
  FFF09CCB  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09CD1  EF16              mov.l   r1, r6
  FFF09CD3  B0D9              movu.b  3[r5], r1
  FFF09CD5  6627              mov.l   #2, r7
  FFF09CD7  3910E6            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF09CDA  EF18              mov.l   r1, r8
  FFF09CDC  7551FF            cmp     #-1, r1
  FFF09CDF  202B              beq.b   loc_FFF09D0A  ; XREF OUT: 0xFFF09D0A:loc_FFF09D0A
  FFF09CE1  6016              sub     #1, r6
  FFF09CE3  FB22C7890000      mov.l   #byte_89C7, r2  ; XREF OUT: 0x000089C7:byte_89C7
  FFF09CE9  EF01              mov.l   sp, r1
  FFF09CEB  5B63              movu.b  r6, r3
  FFF09CED  3981D6            bsr.w   sub_FFF0736E  ; XREF OUT: 0xFFF0736E:sub_FFF0736E
  FFF09CF0  EF01              mov.l   sp, r1
  FFF09CF2  3922D7            bsr.w   sub_FFF07414  ; XREF OUT: 0xFFF07414:sub_FFF07414
  FFF09CF5  A009              mov.l   r1, 8+var_4[sp]
  FFF09CF7  B105              movu.b  8+var_4[sp], r5
  FFF09CF9  6105              cmp     #0, r5
  FFF09CFB  210F              bne.b   loc_FFF09D0A  ; XREF OUT: 0xFFF09D0A:loc_FFF09D0A
  FFF09CFD  B88A              movu.w  8+var_2[sp], r2
  FFF09CFF  EF81              mov.l   r8, r1
  FFF09D01  05BB9AFF          bsr.a   sub_FFF037BC  ; XREF OUT: 0xFFF037BC:sub_FFF037BC
  FFF09D05  6101              cmp     #0, r1
  FFF09D07  1B                bne.s   loc_FFF09D0A  ; XREF OUT: 0xFFF09D0A:loc_FFF09D0A
  FFF09D08  6607              mov.l   #0, r7
loc_FFF09D0A:
  ; XREF IN: 0xFFF09CDF(Code_Near_Jump), 0xFFF09CFB(Code_Near_Jump), 0xFFF09D07(Code_Near_Jump)
  FFF09D0A  EF71              mov.l   r7, r1
  FFF09D0C  3F6805            rtsd    #14h, r6-r8
