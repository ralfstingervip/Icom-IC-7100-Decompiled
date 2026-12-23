; ============================================================================
; Function: sub_FFF4EBC0
; Address:  0xFFF4EBC0 - 0xFFF4ECED (size=301 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DAD (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F2A (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2908F (sub_FFF28FBC) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF4E6B0 (sub_FFF4E6B0) [Code_Near_Call]
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF4ECED (sub_FFF4ECED) [Code_Near_Call]
;   -> 0xFFF4E93D (sub_FFF4E93D) [Code_Near_Call]
;   -> 0xFFF4EDBF (sub_FFF4EDBF) [Code_Near_Call]
;   -> 0xFFF4ED2A (sub_FFF4ED2A) [Code_Near_Call]
;   -> 0xFFF4ED9B (sub_FFF4ED9B) [Code_Near_Call]
;   -> 0xFFF4EAF2 (sub_FFF4EAF2) [Code_Near_Call]
;   -> 0xFFF4F2FF (sub_FFF4F2FF) [Code_Near_Call]
;   -> 0xFFF4EDE1 (sub_FFF4EDE1) [Code_Near_Call]
;   -> 0xFFF4EE03 (sub_FFF4EE03) [Code_Near_Call]
;   -> 0xFFF4EB2B (sub_FFF4EB2B) [Code_Near_Call]
;   -> 0xFFF4EE0F (sub_FFF4EE0F) [Code_Near_Call]
;   -> 0xFFF4E774 (sub_FFF4E774) [Code_Near_Call]
;   -> 0xFFF4E85D (sub_FFF4E85D) [Code_Near_Call]
;   -> 0xFFF4877B (sub_FFF4877B) [Code_Near_Jump]
; ============================================================================

sub_FFF4EBC0:
  ; XREF IN: 0xFFF28DAD(Code_Near_Call), 0xFFF28F2A(Code_Near_Call), 0xFFF2908F(Code_Near_Call)
  FFF4EBC0  6E67              pushm   r6-r7
  FFF4EBC2  39EEFA            bsr.w   sub_FFF4E6B0  ; XREF OUT: 0xFFF4E6B0:sub_FFF4E6B0
  FFF4EBC5  6607              mov.l   #0, r7
  FFF4EBC7  05DAF0FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4EBCB  EF76              mov.l   r7, r6
  FFF4EBCD  6181              cmp     #8, r1
  FFF4EBCF  217D              bne.b   loc_FFF4EC4C  ; XREF OUT: 0xFFF4EC4C:loc_FFF4EC4C
  FFF4EBD1  05ACD5FB          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF4EBD5  6101              cmp     #0, r1
  FFF4EBD7  2175              bne.b   loc_FFF4EC4C  ; XREF OUT: 0xFFF4EC4C:loc_FFF4EC4C
  FFF4EBD9  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4EBDF  59458B            movu.b  8Bh[r4], r5
  FFF4EBE2  6125              cmp     #2, r5
  FFF4EBE4  1A                bne.s   loc_FFF4EBEE  ; XREF OUT: 0xFFF4EBEE:loc_FFF4EBEE
  FFF4EBE5  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4EBEB  F456              btst    #6, [r5].b
  FFF4EBED  1B                bne.s   loc_FFF4EBF0  ; XREF OUT: 0xFFF4EBF0:loc_FFF4EBF0
loc_FFF4EBEE:
  ; XREF IN: 0xFFF4EBE4(Code_Near_Jump)
  FFF4EBEE  6617              mov.l   #1, r7
loc_FFF4EBF0:
  ; XREF IN: 0xFFF4EBED(Code_Near_Jump)
  FFF4EBF0  FB42F5AA0000      mov.l   #byte_AAF5, r4  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF4EBF6  5845              movu.b  [r4], r5
  FFF4EBF8  6105              cmp     #0, r5
  FFF4EBFA  2016              beq.b   loc_FFF4EC10  ; XREF OUT: 0xFFF4EC10:loc_FFF4EC10
  FFF4EBFC  FB3200E70000      mov.l   #byte_E700, r3  ; XREF OUT: 0x0000E700:byte_E700
  FFF4EC02  F036              bset    #6, [r3].b
  FFF4EC04  5834              movu.b  [r3], r4
  FFF4EC06  6616              mov.l   #1, r6
  FFF4EC08  7624F000          and     #0F0h, r4
  FFF4EC0C  7824              bset    #2, r4
  FFF4EC0E  C334              mov.b   r4, [r3]
loc_FFF4EC10:
  ; XREF IN: 0xFFF4EBFA(Code_Near_Jump)
  FFF4EC10  FB5200E70000      mov.l   #byte_E700, r5  ; XREF OUT: 0x0000E700:byte_E700
  FFF4EC16  F456              btst    #6, [r5].b
  FFF4EC18  FCDB42            scgeu.l r4
  FFF4EC1B  4746              cmp     r4, r6
  FFF4EC1D  2011              beq.b   loc_FFF4EC2E  ; XREF OUT: 0xFFF4EC2E:loc_FFF4EC2E
  FFF4EC1F  7C06              btst    #0, r6
  FFF4EC21  FCF852            bmgeu   #6, [r5].b
  FFF4EC24  5854              movu.b  [r5], r4
  FFF4EC26  7624F000          and     #0F0h, r4
  FFF4EC2A  C354              mov.b   r4, [r5]
  FFF4EC2C  2E20              bra.b   loc_FFF4EC4C  ; XREF OUT: 0xFFF4EC4C:loc_FFF4EC4C
loc_FFF4EC2E:
  ; XREF IN: 0xFFF4EC1D(Code_Near_Jump)
  FFF4EC2E  5852              movu.b  [r5], r2
  FFF4EC30  EF23              mov.l   r2, r3
  FFF4EC32  64F3              and     #0Fh, r3
  FFF4EC34  6143              cmp     #4, r3
  FFF4EC36  2816              bge.b   loc_FFF4EC4C  ; XREF OUT: 0xFFF4EC4C:loc_FFF4EC4C
  FFF4EC38  713401            add     #1, r3, r4
  FFF4EC3B  7622F000          and     #0F0h, r2
  FFF4EC3F  64F4              and     #0Fh, r4
  FFF4EC41  5742              or      r4, r2
  FFF4EC43  C352              mov.b   r2, [r5]
  FFF4EC45  F457              btst    #7, [r5].b
  FFF4EC47  FCDB52            scgeu.l r5
  FFF4EC4A  EF56              mov.l   r5, r6
loc_FFF4EC4C:
  ; XREF IN: 0xFFF4EBCF(Code_Near_Jump), 0xFFF4EBD7(Code_Near_Jump), 0xFFF4EC2C(Code_Near_Jump), 0xFFF4EC36(Code_Near_Jump)
  FFF4EC4C  FB3200E70000      mov.l   #byte_E700, r3  ; XREF OUT: 0x0000E700:byte_E700
  FFF4EC52  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF4EC58  7C06              btst    #0, r6
  FFF4EC5A  FCFC32            bmgeu   #7, [r3].b
  FFF4EC5D  F457              btst    #7, [r5].b
  FFF4EC5F  FCDB42            scgeu.l r4
  FFF4EC62  6107              cmp     #0, r7
  FFF4EC64  17                beq.s   loc_FFF4EC6B  ; XREF OUT: 0xFFF4EC6B:loc_FFF4EC6B
  FFF4EC65  6104              cmp     #0, r4
  FFF4EC67  19                bne.s   loc_FFF4EC70  ; XREF OUT: 0xFFF4EC70:loc_FFF4EC70
  FFF4EC68  F057              bset    #7, [r5].b
  FFF4EC6A  0E                bra.s   loc_FFF4EC70  ; XREF OUT: 0xFFF4EC70:loc_FFF4EC70
loc_FFF4EC6B:
  ; XREF IN: 0xFFF4EC64(Code_Near_Jump)
  FFF4EC6B  6104              cmp     #0, r4
  FFF4EC6D  13                beq.s   loc_FFF4EC70  ; XREF OUT: 0xFFF4EC70:loc_FFF4EC70
  FFF4EC6E  F05F              bclr    #7, [r5].b
loc_FFF4EC70:
  ; XREF IN: 0xFFF4EC67(Code_Near_Jump), 0xFFF4EC6A(Code_Near_Jump), 0xFFF4EC6D(Code_Near_Jump)
  FFF4EC70  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4EC76  F447              btst    #7, [r4].b
  FFF4EC78  211D              bne.b   loc_FFF4EC95  ; XREF OUT: 0xFFF4EC95:loc_FFF4EC95
  FFF4EC7A  F437              btst    #7, [r3].b
  FFF4EC7C  FCDB42            scgeu.l r4
  FFF4EC7F  F454              btst    #4, [r5].b
  FFF4EC81  FCDB22            scgeu.l r2
  FFF4EC84  4742              cmp     r4, r2
  FFF4EC86  200F              beq.b   loc_FFF4EC95  ; XREF OUT: 0xFFF4EC95:loc_FFF4EC95
  FFF4EC88  7C04              btst    #0, r4
  FFF4EC8A  FCF052            bmgeu   #4, [r5].b
  FFF4EC8D  FB42E5E60000      mov.l   #byte_E6E5, r4  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EC93  F047              bset    #7, [r4].b
loc_FFF4EC95:
  ; XREF IN: 0xFFF4EC78(Code_Near_Jump), 0xFFF4EC86(Code_Near_Jump)
  FFF4EC95  6602              mov.l   #0, r2
  FFF4EC97  F454              btst    #4, [r5].b
  FFF4EC99  210D              bne.b   loc_FFF4ECA6  ; XREF OUT: 0xFFF4ECA6:loc_FFF4ECA6
  FFF4EC9B  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF4ECA1  5845              movu.b  [r4], r5
  FFF4ECA3  6115              cmp     #1, r5
  FFF4ECA5  1B                bne.s   loc_FFF4ECA8  ; XREF OUT: 0xFFF4ECA8:loc_FFF4ECA8
loc_FFF4ECA6:
  ; XREF IN: 0xFFF4EC99(Code_Near_Jump)
  FFF4ECA6  6612              mov.l   #1, r2
loc_FFF4ECA8:
  ; XREF IN: 0xFFF4ECA5(Code_Near_Jump)
  FFF4ECA8  F435              btst    #5, [r3].b
  FFF4ECAA  FCDB52            scgeu.l r5
  FFF4ECAD  4752              cmp     r5, r2
  FFF4ECAF  2010              beq.b   loc_FFF4ECBF  ; XREF OUT: 0xFFF4ECBF:loc_FFF4ECBF
  FFF4ECB1  FB42E6E60000      mov.l   #byte_E6E6, r4  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF4ECB7  F84401            mov.b   #1, [r4]
  FFF4ECBA  7C02              btst    #0, r2
  FFF4ECBC  FCF432            bmgeu   #5, [r3].b
loc_FFF4ECBF:
  ; XREF IN: 0xFFF4ECAF(Code_Near_Jump)
  FFF4ECBF  392E00            bsr.w   sub_FFF4ECED  ; XREF OUT: 0xFFF4ECED:sub_FFF4ECED
  FFF4ECC2  397BFC            bsr.w   sub_FFF4E93D  ; XREF OUT: 0xFFF4E93D:sub_FFF4E93D
  FFF4ECC5  39FA00            bsr.w   sub_FFF4EDBF  ; XREF OUT: 0xFFF4EDBF:sub_FFF4EDBF
  FFF4ECC8  396200            bsr.w   sub_FFF4ED2A  ; XREF OUT: 0xFFF4ED2A:sub_FFF4ED2A
  FFF4ECCB  39D000            bsr.w   sub_FFF4ED9B  ; XREF OUT: 0xFFF4ED9B:sub_FFF4ED9B
  FFF4ECCE  3924FE            bsr.w   sub_FFF4EAF2  ; XREF OUT: 0xFFF4EAF2:sub_FFF4EAF2
  FFF4ECD1  052E0600          bsr.a   sub_FFF4F2FF  ; XREF OUT: 0xFFF4F2FF:sub_FFF4F2FF
  FFF4ECD5  390C01            bsr.w   sub_FFF4EDE1  ; XREF OUT: 0xFFF4EDE1:sub_FFF4EDE1
  FFF4ECD8  392B01            bsr.w   sub_FFF4EE03  ; XREF OUT: 0xFFF4EE03:sub_FFF4EE03
  FFF4ECDB  3950FE            bsr.w   sub_FFF4EB2B  ; XREF OUT: 0xFFF4EB2B:sub_FFF4EB2B
  FFF4ECDE  393101            bsr.w   sub_FFF4EE0F  ; XREF OUT: 0xFFF4EE0F:sub_FFF4EE0F
  FFF4ECE1  3993FA            bsr.w   sub_FFF4E774  ; XREF OUT: 0xFFF4E774:sub_FFF4E774
  FFF4ECE4  3979FB            bsr.w   sub_FFF4E85D  ; XREF OUT: 0xFFF4E85D:sub_FFF4E85D
  FFF4ECE7  6F67              popm    r6-r7
  FFF4ECE9  04929AFF          bra.a   sub_FFF4877B  ; XREF OUT: 0xFFF4877B:sub_FFF4877B
