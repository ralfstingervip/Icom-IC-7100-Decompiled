; ============================================================================
; Function: sub_FFF0A1FA
; Address:  0xFFF0A1FA - 0xFFF0A281 (size=135 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF3C536 (sub_FFF3C536) [Code_Near_Call]
;   -> 0xFFF4E555 (sub_FFF4E555) [Code_Near_Call]
;   -> 0xFFF4EECD (sub_FFF4EECD) [Code_Near_Call]
; ============================================================================

sub_FFF0A1FA:
  ; XREF IN: 0xFFF7DCD4(Data_Offset)
  FFF0A1FA  6E68              pushm   r6-r8
  FFF0A1FC  60C0              sub     #0Ch, sp
  FFF0A1FE  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A204  5845              movu.b  [r4], r5
  FFF0A206  5B16              movu.b  r1, r6
  FFF0A208  6627              mov.l   #2, r7
  FFF0A20A  FB82C6890000      mov.l   #byte_89C6, r8  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A210  6105              cmp     #0, r5
  FFF0A212  206A              beq.b   loc_FFF0A27C  ; XREF OUT: 0xFFF0A27C:loc_FFF0A27C
  FFF0A214  EF63              mov.l   r6, r3
  FFF0A216  FB12B180F9FF      mov.l   #unk_FFF980B1, r1  ; XREF OUT: 0xFFF980B1:unk_FFF980B1
  FFF0A21C  EF82              mov.l   r8, r2
  FFF0A21E  05CF0801          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF0A222  6101              cmp     #0, r1
  FFF0A224  2058              beq.b   loc_FFF0A27C  ; XREF OUT: 0xFFF0A27C:loc_FFF0A27C
  FFF0A226  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0A22C  F457              btst    #7, [r5].b
  FFF0A22E  201C              beq.b   loc_FFF0A24A  ; XREF OUT: 0xFFF0A24A:loc_FFF0A24A
  FFF0A230  05AD3401          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF0A234  6151              cmp     #5, r1
  FFF0A236  2114              bne.b   loc_FFF0A24A  ; XREF OUT: 0xFFF0A24A:loc_FFF0A24A
  FFF0A238  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF0A23E  EF82              mov.l   r8, r2
  FFF0A240  EF63              mov.l   r6, r3
  FFF0A242  05B91307          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0A246  6101              cmp     #0, r1
  FFF0A248  2134              bne.b   loc_FFF0A27C  ; XREF OUT: 0xFFF0A27C:loc_FFF0A27C
loc_FFF0A24A:
  ; XREF IN: 0xFFF0A22E(Code_Near_Jump), 0xFFF0A236(Code_Near_Jump)
  FFF0A24A  05EC2203          bsr.a   sub_FFF3C536  ; XREF OUT: 0xFFF3C536:sub_FFF3C536
  FFF0A24E  EF01              mov.l   sp, r1
  FFF0A250  EF82              mov.l   r8, r2
  FFF0A252  EF63              mov.l   r6, r3
  FFF0A254  7F8F              smovf
  FFF0A256  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF0A25C  B059              movu.b  1[r5], r1
  FFF0A25E  EF02              mov.l   sp, r2
  FFF0A260  05F54204          bsr.a   sub_FFF4E555  ; XREF OUT: 0xFFF4E555:sub_FFF4E555
  FFF0A264  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF0A26A  B05A              movu.b  1[r5], r2
  FFF0A26C  EF01              mov.l   sp, r1
  FFF0A26E  055F4C04          bsr.a   sub_FFF4EECD  ; XREF OUT: 0xFFF4EECD:sub_FFF4EECD
  FFF0A272  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A278  F054              bset    #4, [r5].b
  FFF0A27A  6607              mov.l   #0, r7
loc_FFF0A27C:
  ; XREF IN: 0xFFF0A212(Code_Near_Jump), 0xFFF0A224(Code_Near_Jump), 0xFFF0A248(Code_Near_Jump)
  FFF0A27C  EF71              mov.l   r7, r1
  FFF0A27E  3F6806            rtsd    #18h, r6-r8
