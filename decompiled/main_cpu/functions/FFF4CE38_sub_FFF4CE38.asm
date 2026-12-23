; ============================================================================
; Function: sub_FFF4CE38
; Address:  0xFFF4CE38 - 0xFFF4CEA3 (size=107 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CE0A (sub_FFF4CDCD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4CC77 (sub_FFF4CC77) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF4D5B8 (sub_FFF4D5B8) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF4CE38:
  ; XREF IN: 0xFFF4CE0A(Code_Near_Call)
  FFF4CE38  6E67              pushm   r6-r7
  FFF4CE3A  6080              sub     #8, sp
  FFF4CE3C  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4CE42  6683              mov.l   #8, r3
  FFF4CE44  EF16              mov.l   r1, r6
  FFF4CE46  05B5E702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4CE4A  6607              mov.l   #0, r7
  FFF4CE4C  6101              cmp     #0, r1
  FFF4CE4E  1E                bne.s   loc_FFF4CE54  ; XREF OUT: 0xFFF4CE54:loc_FFF4CE54
  FFF4CE4F  3928FE            bsr.w   sub_FFF4CC77  ; XREF OUT: 0xFFF4CC77:sub_FFF4CC77
  FFF4CE52  2E4C              bra.b   loc_FFF4CE9E  ; XREF OUT: 0xFFF4CE9E:loc_FFF4CE9E
loc_FFF4CE54:
  ; XREF IN: 0xFFF4CE4E(Code_Near_Jump)
  FFF4CE54  39FB02            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4CE57  6101              cmp     #0, r1
  FFF4CE59  1D                bne.s   loc_FFF4CE5E  ; XREF OUT: 0xFFF4CE5E:loc_FFF4CE5E
  FFF4CE5A  6617              mov.l   #1, r7
  FFF4CE5C  2E42              bra.b   loc_FFF4CE9E  ; XREF OUT: 0xFFF4CE9E:loc_FFF4CE9E
loc_FFF4CE5E:
  ; XREF IN: 0xFFF4CE59(Code_Near_Jump)
  FFF4CE5E  EF01              mov.l   sp, r1
  FFF4CE60  6683              mov.l   #8, r3
  FFF4CE62  EF62              mov.l   r6, r2
  FFF4CE64  7F8F              smovf
  FFF4CE66  5805              movu.b  8+var_8[sp], r5
  FFF4CE68  75552F            cmp     #2Fh, r5 ; '/'
  FFF4CE6B  2022              beq.b   loc_FFF4CE8D  ; XREF OUT: 0xFFF4CE8D:loc_FFF4CE8D
  FFF4CE6D  710401            add     #8+var_7, sp, r4
  FFF4CE70  6663              mov.l   #6, r3
  FFF4CE72  4704              cmp     sp, r4
  FFF4CE74  2A0A              bgt.b   loc_FFF4CE7E  ; XREF OUT: 0xFFF4CE7E:loc_FFF4CE7E
  FFF4CE76  EF41              mov.l   r4, r1
  FFF4CE78  EF02              mov.l   sp, r2
  FFF4CE7A  7F8F              smovf
  FFF4CE7C  2E0E              bra.b   loc_FFF4CE8A  ; XREF OUT: 0xFFF4CE8A:loc_FFF4CE8A
loc_FFF4CE7E:
  ; XREF IN: 0xFFF4CE74(Code_Near_Jump)
  FFF4CE7E  FF2143            add     r4, r3, r1
  FFF4CE81  FF2203            add     sp, r3, r2
  FFF4CE84  6011              sub     #1, r1
  FFF4CE86  6012              sub     #1, r2
  FFF4CE88  7F8B              smovb
loc_FFF4CE8A:
  ; XREF IN: 0xFFF4CE7C(Code_Near_Jump)
  FFF4CE8A  F8042F            mov.b   #2Fh, 8+var_8[sp] ; '/'
loc_FFF4CE8D:
  ; XREF IN: 0xFFF4CE6B(Code_Near_Jump)
  FFF4CE8D  EF01              mov.l   sp, r1
  FFF4CE8F  392907            bsr.w   sub_FFF4D5B8  ; XREF OUT: 0xFFF4D5B8:sub_FFF4D5B8
  FFF4CE92  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4CE98  F15702            bset    #7, 2[r5].b
  FFF4CE9B  F15602            bset    #6, 2[r5].b
loc_FFF4CE9E:
  ; XREF IN: 0xFFF4CE52(Code_Near_Jump), 0xFFF4CE5C(Code_Near_Jump)
  FFF4CE9E  EF71              mov.l   r7, r1
  FFF4CEA0  3F6704            rtsd    #10h, r6-r7
