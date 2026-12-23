; ============================================================================
; Function: sub_FFF72BE0
; Address:  0xFFF72BE0 - 0xFFF72CBC (size=220 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF72DC0 (sub_FFF72CBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7220D (sub_FFF7220D) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF72370 (sub_FFF72370) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F67D: 'FAT: not free FAT%d 0x%x(dev 0x%x)\n'
;   0xFFF9F6A1: 'FAT: not EOC FAT%d 0x%x(dev 0x%x)\n'
;   0xFFF9F6C4: 'FAT: restore FAT 0x%x failed(value 0x%x, dev 0x%x)\n'
; ============================================================================

sub_FFF72BE0:
  ; XREF IN: 0xFFF72DC0(Code_Near_Call)
  FFF72BE0  6E6C              pushm   r6-r12
  FFF72BE2  6080              sub     #8, sp
  FFF72BE4  AF97              mov.l   78h[r1], r7
  FFF72BE6  ED0C0A            mov.l   8+arg_0[sp], r12
  FFF72BE9  E17016            mov.l   58h[r7], 8+var_8[sp]
  FFF72BEC  EF4A              mov.l   r4, r10
  FFF72BEE  EF3B              mov.l   r3, r11
  FFF72BF0  EF29              mov.l   r2, r9
  FFF72BF2  EF18              mov.l   r1, r8
  FFF72BF4  7EAC              push.l  r12
  FFF72BF6  710404            add     #0Ch+var_8, sp, r4
  FFF72BF9  EFA3              mov.l   r10, r3
  FFF72BFB  EFB2              mov.l   r11, r2
  FFF72BFD  3910F6            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF72C00  6240              add     #4, sp
  FFF72C02  711600            add     #0, r1, r6
  FFF72C05  3BAD00            bne.w   loc_FFF72CB2  ; XREF OUT: 0xFFF72CB2:loc_FFF72CB2
  FFF72C08  EC05              mov.l   8+var_8[sp], r5
  FFF72C0A  6105              cmp     #0, r5
  FFF72C0C  201D              beq.b   loc_FFF72C29  ; XREF OUT: 0xFFF72C29:loc_FFF72C29
  FFF72C0E  F48A              push.l  [r8]
  FFF72C10  7EAB              push.l  r11
  FFF72C12  7EAC              push.l  r12
  FFF72C14  FB527DF6F9FF      mov.l   #aFatNotFreeFatD, r5; "FAT: not free FAT%d 0x%x(dev 0x%x)\n"  ; XREF OUT: 0xFFF9F67D:aFatNotFreeFatD
  FFF72C1A  7EA5              push.l  r5
  FFF72C1C  05AE7900          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72C20  710010            add     #10h, sp, sp
  FFF72C23  FB6AFDB9          mov.l   #-4603h, r6
  FFF72C27  2E66              bra.b   loc_FFF72C8D  ; XREF OUT: 0xFFF72C8D:loc_FFF72C8D
loc_FFF72C29:
  ; XREF IN: 0xFFF72C0C(Code_Near_Jump)
  FFF72C29  6109              cmp     #0, r9
  FFF72C2B  3A8C00            beq.w   loc_FFF72CB7  ; XREF OUT: 0xFFF72CB7:loc_FFF72CB7
  FFF72C2E  E70B01            mov.l   r11, 8+var_4[sp]
  FFF72C31  7EAC              push.l  r12
  FFF72C33  710408            add     #0Ch+var_4, sp, r4
  FFF72C36  EF81              mov.l   r8, r1
  FFF72C38  EFA3              mov.l   r10, r3
  FFF72C3A  EF92              mov.l   r9, r2
  FFF72C3C  39D1F5            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF72C3F  6240              add     #4, sp
  FFF72C41  711600            add     #0, r1, r6
  FFF72C44  2149              bne.b   loc_FFF72C8D  ; XREF OUT: 0xFFF72C8D:loc_FFF72C8D
  FFF72C46  A80C              mov.l   8+var_4[sp], r4
  FFF72C48  06857416          cmp     58h[r7].l, r4
  FFF72C4C  206B              beq.b   loc_FFF72CB7  ; XREF OUT: 0xFFF72CB7:loc_FFF72CB7
  FFF72C4E  F48A              push.l  [r8]
  FFF72C50  7EA9              push.l  r9
  FFF72C52  7EAC              push.l  r12
  FFF72C54  FB52A1F6F9FF      mov.l   #aFatNotEocFatD0, r5; "FAT: not EOC FAT%d 0x%x(dev 0x%x)\n"  ; XREF OUT: 0xFFF9F6A1:aFatNotEocFatD0
  FFF72C5A  7EA5              push.l  r5
  FFF72C5C  056E7900          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72C60  710010            add     #10h, sp, sp
  FFF72C63  710404            add     #8+var_4, sp, r4
  FFF72C66  EF81              mov.l   r8, r1
  FFF72C68  EFA3              mov.l   r10, r3
  FFF72C6A  EF92              mov.l   r9, r2
  FFF72C6C  3904F7            bsr.w   sub_FFF72370  ; XREF OUT: 0xFFF72370:sub_FFF72370
  FFF72C6F  FB6AFDB9          mov.l   #-4603h, r6
  FFF72C73  6101              cmp     #0, r1
  FFF72C75  2018              beq.b   loc_FFF72C8D  ; XREF OUT: 0xFFF72C8D:loc_FFF72C8D
  FFF72C77  F48A              push.l  [r8]
  FFF72C79  F50A02            push.l  0Ch+var_4[sp]
  FFF72C7C  7EA9              push.l  r9
  FFF72C7E  FB52C4F6F9FF      mov.l   #aFatRestoreFat0, r5; "FAT: restore FAT 0x%x failed(value 0x%x"...  ; XREF OUT: 0xFFF9F6C4:aFatRestoreFat0
  FFF72C84  7EA5              push.l  r5
  FFF72C86  05447900          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72C8A  710010            add     #10h, sp, sp
loc_FFF72C8D:
  ; XREF IN: 0xFFF72C27(Code_Near_Jump), 0xFFF72C44(Code_Near_Jump), 0xFFF72C75(Code_Near_Jump)
  FFF72C8D  EF04              mov.l   sp, r4
  FFF72C8F  EF81              mov.l   r8, r1
  FFF72C91  EFA3              mov.l   r10, r3
  FFF72C93  EFB2              mov.l   r11, r2
  FFF72C95  39DBF6            bsr.w   sub_FFF72370  ; XREF OUT: 0xFFF72370:sub_FFF72370
  FFF72C98  6101              cmp     #0, r1
  FFF72C9A  2018              beq.b   loc_FFF72CB2  ; XREF OUT: 0xFFF72CB2:loc_FFF72CB2
  FFF72C9C  F48A              push.l  [r8]
  FFF72C9E  F50A01            push.l  0Ch+var_8[sp]
  FFF72CA1  7EAB              push.l  r11
  FFF72CA3  FB52C4F6F9FF      mov.l   #aFatRestoreFat0, r5; "FAT: restore FAT 0x%x failed(value 0x%x"...  ; XREF OUT: 0xFFF9F6C4:aFatRestoreFat0
  FFF72CA9  7EA5              push.l  r5
  FFF72CAB  051F7900          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72CAF  710010            add     #10h, sp, sp
loc_FFF72CB2:
  ; XREF IN: 0xFFF72C05(Code_Near_Jump), 0xFFF72C9A(Code_Near_Jump)
  FFF72CB2  EF61              mov.l   r6, r1
  FFF72CB4  3F6C09            rtsd    #24h, r6-r12 ; '$'
loc_FFF72CB7:
  ; XREF IN: 0xFFF72C2B(Code_Near_Jump), 0xFFF72C4C(Code_Near_Jump)
  FFF72CB7  6601              mov.l   #0, r1
  FFF72CB9  3F6C09            rtsd    #24h, r6-r12
