; ============================================================================
; Function: sub_FFF4C198
; Address:  0xFFF4C198 - 0xFFF4C291 (size=249 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA4F (sub_FFF3BA4F) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF4EEB5 (sub_FFF4EEB5) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF4C198:
  ; XREF IN: 0xFFF3BA4F(Code_Near_Jump)
  FFF4C198  6080              sub     #8, sp
  FFF4C19A  059A27FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C19E  057428FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C1A2  FBF2FA390000      mov.l   #byte_39FA, r15  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C1A8  59F597            movu.b  97h[r15], r5
  FFF4C1AB  6105              cmp     #0, r5
  FFF4C1AD  2012              beq.b   loc_FFF4C1BF  ; XREF OUT: 0xFFF4C1BF:loc_FFF4C1BF
  FFF4C1AF  6115              cmp     #1, r5
  FFF4C1B1  2042              beq.b   loc_FFF4C1F3  ; XREF OUT: 0xFFF4C1F3:loc_FFF4C1F3
  FFF4C1B3  6125              cmp     #2, r5
  FFF4C1B5  2072              beq.b   loc_FFF4C227  ; XREF OUT: 0xFFF4C227:loc_FFF4C227
  FFF4C1B7  6155              cmp     #5, r5
  FFF4C1B9  3AA200            beq.w   loc_FFF4C25B  ; XREF OUT: 0xFFF4C25B:loc_FFF4C25B
  FFF4C1BC  38D300            bra.w   loc_FFF4C28F  ; XREF OUT: 0xFFF4C28F:loc_FFF4C28F
loc_FFF4C1BF:
  ; XREF IN: 0xFFF4C1AD(Code_Near_Jump)
  FFF4C1BF  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C1C5  EF01              mov.l   sp, r1
  FFF4C1C7  05A6B900          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C1CB  FB12923A0000      mov.l   #byte_3A92, r1  ; XREF OUT: 0x00003A92:byte_3A92
  FFF4C1D1  EF02              mov.l   sp, r2
  FFF4C1D3  6683              mov.l   #8, r3
  FFF4C1D5  7F8F              smovf
  FFF4C1D7  FB5291C2F4FF      mov.l   #sub_FFF4C291, r5  ; XREF OUT: 0xFFF4C291:sub_FFF4C291
  FFF4C1DD  7EA5              push.l  r5
  FFF4C1DF  6040              sub     #4, sp
  FFF4C1E1  F80403            mov.b   #3, 10h+var_10[sp]
  FFF4C1E4  FB32923A0000      mov.l   #byte_3A92, r3  ; XREF OUT: 0x00003A92:byte_3A92
  FFF4C1EA  6684              mov.l   #8, r4
  FFF4C1EC  6602              mov.l   #0, r2
  FFF4C1EE  66F1              mov.l   #0Fh, r1
  FFF4C1F0  389900            bra.w   loc_FFF4C289  ; XREF OUT: 0xFFF4C289:loc_FFF4C289
loc_FFF4C1F3:
  ; XREF IN: 0xFFF4C1B1(Code_Near_Jump)
  FFF4C1F3  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4C1F9  EF01              mov.l   sp, r1
  FFF4C1FB  0572B900          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C1FF  FB129A3A0000      mov.l   #byte_3A9A, r1  ; XREF OUT: 0x00003A9A:byte_3A9A
  FFF4C205  EF02              mov.l   sp, r2
  FFF4C207  6683              mov.l   #8, r3
  FFF4C209  7F8F              smovf
  FFF4C20B  FB5291C2F4FF      mov.l   #sub_FFF4C291, r5  ; XREF OUT: 0xFFF4C291:sub_FFF4C291
  FFF4C211  7EA5              push.l  r5
  FFF4C213  6040              sub     #4, sp
  FFF4C215  F80403            mov.b   #3, 10h+var_10[sp]
  FFF4C218  FB329A3A0000      mov.l   #byte_3A9A, r3  ; XREF OUT: 0x00003A9A:byte_3A9A
  FFF4C21E  6684              mov.l   #8, r4
  FFF4C220  6602              mov.l   #0, r2
  FFF4C222  754110            mov.l   #10h, r1
  FFF4C225  2E64              bra.b   loc_FFF4C289  ; XREF OUT: 0xFFF4C289:loc_FFF4C289
loc_FFF4C227:
  ; XREF IN: 0xFFF4C1B5(Code_Near_Jump)
  FFF4C227  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4C22D  EF01              mov.l   sp, r1
  FFF4C22F  053EB900          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C233  FB12A23A0000      mov.l   #byte_3AA2, r1  ; XREF OUT: 0x00003AA2:byte_3AA2
  FFF4C239  EF02              mov.l   sp, r2
  FFF4C23B  6683              mov.l   #8, r3
  FFF4C23D  7F8F              smovf
  FFF4C23F  FB5291C2F4FF      mov.l   #sub_FFF4C291, r5  ; XREF OUT: 0xFFF4C291:sub_FFF4C291
  FFF4C245  7EA5              push.l  r5
  FFF4C247  6040              sub     #4, sp
  FFF4C249  F80403            mov.b   #3, 10h+var_10[sp]
  FFF4C24C  FB32A23A0000      mov.l   #byte_3AA2, r3  ; XREF OUT: 0x00003AA2:byte_3AA2
  FFF4C252  6684              mov.l   #8, r4
  FFF4C254  6602              mov.l   #0, r2
  FFF4C256  754111            mov.l   #11h, r1
  FFF4C259  2E30              bra.b   loc_FFF4C289  ; XREF OUT: 0xFFF4C289:loc_FFF4C289
loc_FFF4C25B:
  ; XREF IN: 0xFFF4C1B9(Code_Near_Jump)
  FFF4C25B  59F2B0            movu.b  0B0h[r15], r2
  FFF4C25E  FB12AB3A0000      mov.l   #byte_3AAB, r1  ; XREF OUT: 0x00003AAB:byte_3AAB
  FFF4C264  05512C00          bsr.a   sub_FFF4EEB5  ; XREF OUT: 0xFFF4EEB5:sub_FFF4EEB5
  FFF4C268  FB5291C2F4FF      mov.l   #sub_FFF4C291, r5  ; XREF OUT: 0xFFF4C291:sub_FFF4C291
  FFF4C26E  7EA5              push.l  r5
  FFF4C270  6040              sub     #4, sp
  FFF4C272  FBF2FA390000      mov.l   #byte_39FA, r15  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C278  59F2B0            movu.b  0B0h[r15], r2
  FFF4C27B  754112            mov.l   #12h, r1
  FFF4C27E  F80403            mov.b   #3, 10h+var_10[sp]
  FFF4C281  FB32AB3A0000      mov.l   #byte_3AAB, r3  ; XREF OUT: 0x00003AAB:byte_3AAB
  FFF4C287  66C4              mov.l   #0Ch, r4
loc_FFF4C289:
  ; XREF IN: 0xFFF4C1F0(Code_Near_Jump), 0xFFF4C225(Code_Near_Jump), 0xFFF4C259(Code_Near_Jump)
  FFF4C289  058E93FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF4C28D  6280              add     #8, sp
loc_FFF4C28F:
  ; XREF IN: 0xFFF4C1BC(Code_Near_Jump)
  FFF4C28F  6702              rtsd    #2
